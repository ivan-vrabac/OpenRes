import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../constants.dart';
import '../models/player_provider.dart';
import '../services/kept.dart';
import '../services/game_api.dart';
import '../widgets/async_view.dart';
import '../l10n/l10n_ext.dart';
import '../widgets/glass.dart' show tabPadding;
import '../widgets/top_banner.dart';

import '../app_colors.dart';
import '../widgets/popups.dart';
import '../widgets/price_chart.dart';
import '../v3/company.dart';
import '../v3/sell_sheet.dart';
import '../widgets/tutorial.dart';
import '../models/tab_config.dart' show GameTabId;
import '../l10n/app_global.dart';
import '../l10n/server_text.dart';
/// Market (0.2.3 redo, owner 2026-10-31): one page, no tabs. A short tax note, your open buy orders
/// as a strip of cards, then every tradable item as a card with what you'd get selling it now (the
/// best buy order or the system) and its sales tax, which is lowest on items few companies make.
/// Sort by name, tax, price or what you own. Tap an item for its page.
class MarketScreen extends StatefulWidget {
  const MarketScreen({super.key});
  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

enum _Sort { name, tax, price, owned }

class _MarketScreenState extends State<MarketScreen> {
  // the last data is kept for the session: the list and its pictures show at once
  static List<Map<String, dynamic>> _cItems = [], _cOrders = [];
  List<Map<String, dynamic>> _items = _cItems;
  List<Map<String, dynamic>> _orders = _cOrders;
  bool _loading = _cItems.isEmpty;
  String? _error;
  String _filter = '';
  _Sort _sort = _Sort.name;
  double _taxMin = 0.05, _taxMax = 0.25;

  String get _sid => context.read<PlayerProvider>().sid;

  String get _keptKey => Kept.key(context.read<PlayerProvider>().player?.hid ?? '', 'market');

  @override
  void initState() {
    super.initState();
    if (_items.isEmpty) _fromDisk();
    _load();
  }

  /// The list from the app's last run (owner 2026-11-06): shown at once while the fresh one comes.
  Future<void> _fromDisk() async {
    final d = await Kept.fromDisk(_keptKey);
    if (d == null || !mounted || _items.isNotEmpty) return;
    setState(() { _show(d); _loading = false; });
  }

  void _show(Map<String, dynamic> d) {
    _items = (d['items'] as List? ?? const []).cast<Map<String, dynamic>>();
    _orders = (d['orders'] as List? ?? const []).cast<Map<String, dynamic>>();
    _taxMin = (d['taxMin'] as num? ?? 0.05).toDouble();
    _taxMax = (d['taxMax'] as num? ?? 0.25).toDouble();
    _cItems = _items; _cOrders = _orders;
  }

  /// Refreshes values in place: the spinner only shows on the very first load.
  Future<void> _load() async {
    setState(() { _loading = _items.isEmpty; _error = null; });
    final res = await Future.wait([
      GameApi.call('/api/v1/market/overview', _sid),
      GameApi.call('/api/v1/market/mine', _sid),
    ]);
    if (!mounted) return;
    setState(() {
      _loading = false;
      if (!res[0].ok) { if (_items.isEmpty) _error = res[0].message; return; }
      final d = {'items': res[0].list('items'), 'orders': res[1].list('orders'),
                 'taxMin': res[0].data['taxMin'], 'taxMax': res[0].data['taxMax']};
      _show(d);
      Kept.save(_keptKey, d);
    });
  }

  /// The item page slides up from the bottom like a hex (owner 2026-11-03), not a full screen page.
  Future<void> _open(String item) async {
    await showMarketItemSheet(context, item);
    if (mounted) _load();
  }

  /// What selling one unit brings now: the best buy order, or the system's price.
  static double _sellPrice(Map<String, dynamic> e) {
    final bid = (e['bestBid'] as num?)?.toDouble() ?? 0;
    final sys = (e['systemSell'] as num?)?.toDouble() ?? 0;
    return bid > sys ? bid : sys;
  }

  /// Green for the lowest tax, red for the highest.
  Color _taxColor(double r) {
    final t = _taxMax <= _taxMin ? 0.5 : ((r - _taxMin) / (_taxMax - _taxMin)).clamp(0.0, 1.0);
    return Color.lerp(Colors.greenAccent, Colors.redAccent, t)!;
  }

  @override
  Widget build(BuildContext context) {
    final co = context.watch<Company>();
    final raw = (co.catalog['raw'] as Map?) ?? const {};
    // match and sort on the name shown in the list (translated), English kept as a fallback for search
    String shownName(Map<String, dynamic> e) {
      final en = e['name'] as String? ?? '';
      return ServerText.term('items', (e['id'] ?? e['item'] ?? '').toString(), en);
    }
    final shown = _items.where((e) =>
        _filter.isEmpty ||
        shownName(e).toLowerCase().contains(_filter) ||
        (e['name'] as String? ?? '').toLowerCase().contains(_filter)).toList();
    switch (_sort) {
      case _Sort.name:
        shown.sort((a, b) => shownName(a).toLowerCase().compareTo(shownName(b).toLowerCase()));
      case _Sort.tax:
        shown.sort((a, b) => (a['taxRate'] as num).compareTo(b['taxRate'] as num));
      case _Sort.price:
        shown.sort((a, b) => _sellPrice(b).compareTo(_sellPrice(a)));
      case _Sort.owned:
        shown.sort((a, b) => ((b['owned'] as num?) ?? 0).compareTo((a['owned'] as num?) ?? 0));
    }
    return AsyncView(
      loading: _loading,
      error: _error,
      onRetry: _load,
      builder: () => RefreshIndicator(
        onRefresh: _load,
        // the tutorial's books card: the list stays still
        child: ValueListenableBuilder<GlobalKey?>(valueListenable: tutorialFocus, builder: (_, focus, __) => ListView(scrollCacheExtent: const ScrollCacheExtent.pixels(2000),
            key: const PageStorageKey('market_items'), padding: tabPadding(context, 12),
            physics: focus == tutorialBooksKey ? const NeverScrollableScrollPhysics() : const AlwaysScrollableScrollPhysics(),
            children: [
          Row(children: [
            Icon(Icons.receipt_long_outlined, size: 14, color: AppColors.t54),
            const SizedBox(width: 6),
            Expanded(child: Text(context.l10n.marketTaxNote('${(_taxMax * 100).round()}', '${(_taxMin * 100).round()}'),
                style: TextStyle(fontSize: 11, color: AppColors.t54))),
          ]),
          if (_orders.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(context.l10n.marketYourBuyOrders, style: TextStyle(fontSize: 12, color: AppColors.t54)),
            const SizedBox(height: 6),
            SizedBox(
              height: 64,
              child: ListView(scrollDirection: Axis.horizontal, children: [
                for (final o in _orders)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Material(
                      color: AppColors.accent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () => _open(o['item'] as String),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                          child: Row(children: [
                            GameItemIcon(o['item'] as String, size: 36, hex: raw.containsKey(o['item'])),
                            const SizedBox(width: 8),
                            Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                              Text('${fmtQty(o['qtyOpen'] as num)} left', style: const TextStyle(fontWeight: FontWeight.bold)),
                              Text('at ${fmtCredits(o['price'] as num)}', style: TextStyle(fontSize: 11, color: AppColors.t54)),
                            ]),
                          ]),
                        ),
                      ),
                    ),
                  ),
              ]),
            ),
          ],
          const SizedBox(height: 12),
          TextField(
            decoration: InputDecoration(isDense: true, prefixIcon: const Icon(Icons.search), hintText: context.l10n.findAnItem,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14))),
            onChanged: (v) => setState(() => _filter = v.trim().toLowerCase()),
          ),
          const SizedBox(height: 8),
          // three sorts, each chip as wide as its label, packed together with a small gap (owner 2026-11-13:
          // "Best price" dropped; it read as "best" rather than "highest")
          // one bar across the full screen width, equal segments (owner 2026-11-13)
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<_Sort>(
              showSelectedIcon: false,
              style: const ButtonStyle(visualDensity: VisualDensity.compact,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap),
              segments: [
                ButtonSegment(value: _Sort.name, label: FittedBox(fit: BoxFit.scaleDown, child: Text(context.l10n.marketSortAtoZ, maxLines: 1, softWrap: false))),
                ButtonSegment(value: _Sort.tax, label: FittedBox(fit: BoxFit.scaleDown, child: Text(context.l10n.marketSortLowestTax, maxLines: 1, softWrap: false))),
                ButtonSegment(value: _Sort.owned, label: FittedBox(fit: BoxFit.scaleDown, child: Text(context.l10n.marketSortYouOwn, maxLines: 1, softWrap: false))),
              ],
              selected: {_sort},
              onSelectionChanged: (set) => setState(() => _sort = set.first),
            ),
          ),
          const SizedBox(height: 8),
          for (final e in shown) _itemCard(e, raw.containsKey(e['item'])),
        ])),
      ),
    );
  }

  Widget _itemCard(Map<String, dynamic> e, bool hex) {
    final id = e['item'] as String;
    final owned = (e['owned'] as num? ?? 0);
    final tax = (e['taxRate'] as num? ?? 0).toDouble();
    final orders = (e['bestBid'] as num? ?? 0) > (e['systemSell'] as num? ?? 0);
    return Padding(
      key: id == 'books' ? tutorialBooksKey : null,
      padding: const EdgeInsets.only(bottom: 8),
      // plain box + tap (no Material/InkWell layers per row: they cost raster time while scrolling)
      child: GestureDetector(
        onTap: () => _open(id),
        child: Container(
          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: SizedBox(height: 44, child: Row(children: [
              GameItemIcon(id, size: 44, hex: hex),
              const SizedBox(width: 12),
              // owner 2026-11-16: name and price sit in the middle of the row's height, like the Tax box
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                Text(ServerText.term('items', id, e['name'] as String? ?? id), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Text(owned >= 1 ? context.l10n.marketYouHave('${fmtNum(owned.floor())}${id == 'electricity' ? tr.unitKwhSpaced : ''}') : context.l10n.marketNoneInStorage,
                    style: TextStyle(fontSize: 11, color: AppColors.t54)),
              ])),
              Column(crossAxisAlignment: CrossAxisAlignment.end, mainAxisAlignment: MainAxisAlignment.center, children: [
                // a player's buy order beats the system's price: say so, in yellow (owner 2026-11-10)
                Text(fmtCredits(_sellPrice(e)), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15,
                    color: orders ? Colors.amberAccent : Colors.greenAccent)),
                Text(orders ? context.l10n.marketPlayerPays : context.l10n.marketSystemPays, style: TextStyle(fontSize: 10, color: AppColors.t54)),
              ]),
              const SizedBox(width: 10),
              Container(
                width: 46,
                padding: const EdgeInsets.symmetric(vertical: 4),
                decoration: BoxDecoration(color: _taxColor(tax).withValues(alpha: 0.15), borderRadius: BorderRadius.circular(8)),
                child: Column(children: [
                  Text('${(tax * 100).round()}%', style: TextStyle(fontWeight: FontWeight.bold, color: _taxColor(tax))),
                  Text(context.l10n.marketTaxShort, style: TextStyle(fontSize: 9, color: _taxColor(tax))),
                ]),
              ),
            ])),
          ),
        ),
      ),
    );
  }
}

/// The item page as a bottom sheet, as tall as what it shows (owner 2026-11-10: there was empty room under the
/// last line); drag it down to close. The tutorial's books purchase is full height and can't be swiped away.
Future<void> showMarketItemSheet(BuildContext context, String item) {
  final tour = tutorialFocus.value == tutorialBooksKey && item == 'books';
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    // like the Storage sell sheet (owner 2026-11-10): no handle on top and the theme's sheet colour. Drag the
    // page down to close it; not in the tutorial (owner 2026-11-03: swiped the Books step away)
    isDismissible: !tour,
    enableDrag: !tour,
    builder: (_) => ChangeNotifierProvider.value(
      value: context.read<Company>(),
      child: tour
          // the tutorial: full height and fixed, like the old page, so its highlight always finds the button
          ? DraggableScrollableSheet(
              expand: false, initialChildSize: 1, minChildSize: 1, maxChildSize: 1,
              builder: (_, scroll) => MarketItemScreen(item: item, scroll: scroll),
            )
          : ConstrainedBox(
              constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.9),
              child: MarketItemScreen(item: item, shrink: true),
            ),
    ),
  );
}

/// One item: an order book of BUY orders only. Top: buy from the system; middle: players' buy
/// orders (highest price first, oldest first at equal price) that you can sell into; bottom: sell
/// to the system. You can have one buy order per item (edit or cancel it).
class MarketItemScreen extends StatefulWidget {
  final String item;
  final ScrollController? scroll;      // the bottom sheet's
  final bool shrink;                   // only as tall as its content (the sheet outside the tutorial)
  const MarketItemScreen({super.key, required this.item, this.scroll, this.shrink = false});
  @override
  State<MarketItemScreen> createState() => _MarketItemScreenState();
}

class _MarketItemScreenState extends State<MarketItemScreen> {
  // opened from the tutorial's Market card: it goes on here, 10 books from the system (owner 2026-11-03)
  late final bool _tour = tutorialFocus.value == tutorialBooksKey && widget.item == 'books';
  Timer? _live;
  double _pull = 0;                    // how far the popup's list was pulled down at its top
  Map<String, dynamic>? _b;
  bool _loading = true;
  String? _error;

  String get _sid => context.read<PlayerProvider>().sid;
  String get _name => context.read<Company>().itemName(widget.item);
  String _rid() => '${DateTime.now().microsecondsSinceEpoch}${Random().nextInt(1 << 30)}';

  @override
  void initState() {
    super.initState();
    // room, credits, orders; it reloads after every trade anyway (owner 2026-11-07: less polling, was 10 s)
    _live = Timer.periodic(const Duration(seconds: 30), (_) => _load());
    _load();
  }

  @override
  void dispose() {
    _live?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    // values refresh in place (no spinner after the first load)
    final r = await GameApi.call('/api/v1/market/book', _sid, {'item': widget.item});
    if (!mounted) return;
    setState(() {
      _loading = false;
      _error = r.ok ? null : r.message;
      if (r.ok) _b = r.data;
    });
  }

  Future<void> _done(ApiResult r, String ok) async {
    if (!mounted) return;
    AppNotify.show(context, r.ok ? ok : (r.message ?? context.l10n.marketOrderFailed), isError: !r.ok);
    if (r.ok) {
      context.read<PlayerProvider>().refresh();
      context.read<Company>().refresh();               // Storage counts (and the tutorial's Books card) at once
    }
    _load();
  }

  /// Quantity-only trades: buy from / sell to the system, sell into a player's buy order.
  Future<void> _qtyTrade({required String title, required num price, required int maxQty,
      required bool selling, required Future<ApiResult> Function(int qty) run, double taxRate = 0,
      Future<int?> Function()? liveMax}) async {
    final fixed = _tour && !selling;
    final q = await showAppDialog<int>(
      context: context,
      builder: (_) => _QtyDialog(title: title, item: widget.item, price: price, maxQty: fixed ? min(10, maxQty) : maxQty,
          selling: selling, taxRate: taxRate, liveMax: fixed ? null : liveMax, fixed: fixed),
    );
    if (q == null || q <= 0) return;
    final r = await run(q);
    if (!mounted) return;
    await _done(r, selling ? context.l10n.soldQtyName(_name, '$q') : context.l10n.boughtQtyName(_name, fmtNum((r.data['qty'] as num?) ?? q)));
  }

  Future<void> _orderDialog({Map<String, dynamic>? mine}) async {
    final b = _b!;
    final bids = (b['bids'] as List).cast<Map<String, dynamic>>();
    final topOther = bids.where((o) => o['isMe'] != true).map((o) => o['price'] as num).fold<num?>(null,
        (a, p) => a == null || p > a ? p : a);
    final res = await showAppDialog<(int, double)>(
      context: context,
      builder: (_) => _OrderDialog(
        item: widget.item,
        name: _name,
        taxRate: 0,                     // buying is tax-free (owner 2026-10-31)
        credits: (b['credits'] as num).toDouble() + ((mine?['escrow'] as num?) ?? 0),
        freeSpace: ((b['freeSpace'] as num) + (mine != null ? (mine['qty'] as num) : 0)).toInt(),
        initialPrice: (mine?['price'] as num?)?.toDouble() ?? _suggest(topOther, b),
        initialQty: (mine?['qty'] as num?)?.toInt(),
        maxPrice: (b['systemBuy'] as num?)?.toDouble(),
        minPrice: (b['systemSell'] as num?)?.toDouble(),
        editing: mine != null,
      ),
    );
    if (res == null) return;
    final r = mine == null
        ? await GameApi.call('/api/v1/market/order', _sid,
            {'side': 'buy', 'item': widget.item, 'qty': res.$1, 'price': res.$2, 'rid': _rid()})
        : await GameApi.call('/api/v1/market/edit', _sid,
            {'orderID': mine['id'], 'qty': res.$1, 'price': res.$2, 'rid': _rid()});
    if (!mounted) return;
    await _done(r, mine == null ? context.l10n.marketBuyOrderPlaced : context.l10n.marketBuyOrderUpdated);
  }

  /// Suggested bid: 1 credit above the highest offer (or the system BID price), but never above
  /// the system ASK price (150 %) — the server refuses anything higher.
  double _suggest(num? topOther, Map<String, dynamic> b) {
    final base = (topOther ?? b['systemSell'] as num? ?? 0).toDouble();
    final ask = (b['systemBuy'] as num?)?.toDouble();
    final s = base + 1;
    return ask != null && s > ask ? ask : s;
  }

  Future<void> _cancelMine(Map<String, dynamic> mine) async {
    final r = await GameApi.call('/api/v1/market/cancel', _sid, {'orderID': mine['id']});
    if (!mounted) return;
    await _done(r, context.l10n.marketOrderCancelled);
  }

  @override
  Widget build(BuildContext context) {
    // the tutorial's 10 books: the back button waits for them too
    final bought = ((context.watch<Company>().stock['books'] as num?) ?? 0) >= 10;
    if (widget.shrink && (_loading || _error != null)) {      // nothing to measure yet: a fixed, modest height
      return SizedBox(height: 260, child: AsyncView(loading: _loading, error: _error, onRetry: _load,
          builder: () => const SizedBox.shrink()));
    }
    return PopScope(canPop: !_tour || bought, child: Stack(children: [Material(
      color: Colors.transparent,
      child: AsyncView(
        loading: _loading,
        error: _error,
        onRetry: _load,
        builder: () {
          final b = _b!;
          final co = context.read<Company>();
          final raw = (co.catalog['raw'] as Map?)?.containsKey(widget.item) ?? false;
          final owned = (b['owned'] as num? ?? 0).toInt();
          final credits = (b['credits'] as num).toDouble();
          final space = (b['freeSpace'] as num? ?? 0).toInt();
          final tax = (b['taxRate'] as num).toDouble();
          final sysSell = b['systemSell'] as num?;
          final sysBuy = b['systemBuy'] as num?;
          final bids = (b['bids'] as List).cast<Map<String, dynamic>>();
          final mine = (b['myOrder'] as Map?)?.cast<String, dynamic>();
          final others = bids.where((o) => o['isMe'] != true).toList();
          final best = [if (others.isNotEmpty) others.first['price'] as num, if (sysSell != null) sysSell]
              .fold<num>(0, (a, v) => v > a ? v : a);
          // one page (owner 2026-10-31): the item, its price chart, Sell (the Storage sell sheet) and your
          // buy order, then the buy orders of other companies
          final list = ListView(controller: widget.scroll, shrinkWrap: widget.shrink,
                // the popup: the list always takes the drag, so a pull down at its top can close the popup (below)
                physics: widget.shrink ? const AlwaysScrollableScrollPhysics(parent: ClampingScrollPhysics()) : null,
                padding: const EdgeInsets.fromLTRB(14, 20, 14, 14), children: [
              Row(children: [
                GameItemIcon(widget.item, size: 64, hex: raw),
                const SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(_name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Text(context.l10n.marketYouHaveRoom(fmtNum(owned), fmtNum(space), widget.item == 'electricity' ? tr.unitKwhSpaced : ''),
                      style: TextStyle(color: AppColors.t54, fontSize: 12)),
                ])),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.06), borderRadius: BorderRadius.circular(10)),
                  child: Column(children: [
                    Text('${(tax * 100).round()}%', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text(context.l10n.salesTax, style: TextStyle(fontSize: 9, color: AppColors.t54)),
                  ]),
                ),
              ]),
              const SizedBox(height: 12),
              PriceHistoryChart(item: widget.item),
              const SizedBox(height: 12),
              Row(children: [
                Expanded(child: _wideButton(Icons.sell_outlined,
                    owned > 0 ? context.l10n.marketSellUpTo(fmtCredits(best)) : context.l10n.marketNothingToSell,
                    owned <= 0 ? null : () async {
                      // the sell sheet counts stored units: electricity is stored in Wh, the Market shows kWh
                      final stored = owned.toDouble() * (widget.item == 'electricity' ? 1000 : 1);
                      if (await showSellSheet(context, co, widget.item, stored) && mounted) _load();
                    }, filled: true)),
                const SizedBox(width: 10),
                Expanded(child: mine == null
                    ? _wideButton(Icons.add_shopping_cart, context.l10n.buyOrder, () => _orderDialog())
                    : _wideButton(Icons.edit, context.l10n.editMyOrder, () => _orderDialog(mine: mine))),
              ]),
              if (mine != null)
                Container(
                  margin: const EdgeInsets.only(top: 10),
                  padding: const EdgeInsets.fromLTRB(12, 8, 4, 8),
                  decoration: BoxDecoration(color: AppColors.accent.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
                  child: Row(children: [
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(context.l10n.marketYourBuyOrder(fmtCredits(mine['price'] as num), fmtNum((mine['qty'] as num).toInt())),
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(context.l10n.marketAuthorization(fmtCredits(mine['escrow'] as num)),
                          style: TextStyle(color: AppColors.t54, fontSize: 12)),
                    ])),
                    TextButton(onPressed: () => _cancelMine(mine), child: Text(context.l10n.cancel)),
                  ]),
                ),
              if (sysBuy != null) ...[
                const SizedBox(height: 10),
                KeyedSubtree(key: tutorialSystemBuyKey, child: _wideButton(Icons.storefront_outlined, tr.buyFromSystemAt(fmtCredits(sysBuy)), () => _qtyTrade(
                  title: context.l10n.marketBuyFromSystem, price: sysBuy, selling: false,
                  maxQty: max(0, min(space, (credits / sysBuy).floor())),
                  liveMax: () async {                    // hexes and plants keep filling Central Storage
                    final r = await GameApi.call('/api/v1/market/book', _sid, {'item': widget.item});
                    if (!r.ok) return null;
                    return max(0, min((r.data['freeSpace'] as num).toInt(), ((r.data['credits'] as num) / sysBuy).floor()));
                  },
                  run: (q) => GameApi.call('/api/v1/market/system', _sid,
                      {'side': 'buy', 'item': widget.item, 'qty': q, 'fit': 1, 'rid': _rid()})))),
              ],
              const SizedBox(height: 18),
              Text(context.l10n.marketBuyOrders, style: TextStyle(color: AppColors.t54, fontSize: 12)),
              const SizedBox(height: 4),
              for (final o in bids)
                _bookRow(
                  label: o['isMe'] == true ? context.l10n.you : (o['name'] as String? ?? context.l10n.player),
                  price: o['price'] as num, qtyText: fmtNum((o['qty'] as num).toInt()),
                  color: o['isMe'] == true ? AppColors.accent : AppColors.fg,
                ),
              if (sysSell != null)
                _bookRow(label: context.l10n.marketTheSystem, price: sysSell, qtyText: '', color: AppColors.t54),
              if (bids.isEmpty)
                Padding(padding: const EdgeInsets.all(8),
                    child: Text(context.l10n.marketNoBuyOrders, style: TextStyle(color: AppColors.t38, fontSize: 12))),
              const SizedBox(height: 10),
              Text(context.l10n.marketSellingFills,
                  style: TextStyle(color: AppColors.t38, fontSize: 11)),
            ]);
          // the popup: pulling down closes it, nothing else (owner 2026-11-10: it asked to refresh instead, then
          // could not be swiped away at all); it loads when opened, after every trade and every 30 s anyway
          if (!widget.shrink) return RefreshIndicator(onRefresh: _load, child: list);
          return NotificationListener<ScrollNotification>(
            onNotification: (n) {
              if (n is OverscrollNotification && n.dragDetails != null && n.overscroll < 0) {
                _pull -= n.overscroll;                       // the finger pulls down with the list at its top
                if (_pull > 48) { _pull = 0; popIfCurrent(context); }
              } else if (n is ScrollEndNotification || n is ScrollUpdateNotification) {
                _pull = 0;
              }
              return false;
            },
            child: list,
          );
        },
      ),
    ),
      if (_tour) _tutorialCard(),
    ]));
  }

  Widget _tutorialCard() => TutorialOverlay(
        guided: true,
        finish: context.l10n.marketBackToMarket,
        onDone: () => Navigator.of(context).maybePop(),
        steps: [
          TutorialStep(context.l10n.marketBuyFromSystem,
              context.l10n.marketTutBuyBody,
              target: tutorialSystemBuyKey, tab: GameTabId.market,
              done: () => ((context.read<Company>().stock['books'] as num?) ?? 0) >= 10,
              poll: () => context.read<Company>().refresh()),
        ],
      );

  Widget _wideButton(IconData icon, String text, VoidCallback? onTap, {bool filled = false}) {
    final child = FittedBox(fit: BoxFit.scaleDown, child: Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 18), const SizedBox(width: 6), Text(text, maxLines: 1),
    ]));
    return SizedBox(
      width: double.infinity,
      height: 44,
      child: filled ? FilledButton(onPressed: onTap, child: child) : OutlinedButton(onPressed: onTap, child: child),
    );
  }

  Widget _bookRow({required String label, required num price, required String qtyText, required Color color,
      String? action, VoidCallback? onTap}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 2),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.04), borderRadius: BorderRadius.circular(8)),
      child: Row(children: [
        Expanded(flex: 4, child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: color))),
        Expanded(flex: 4, child: FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerRight,
            child: Text(fmtCredits(price), style: const TextStyle(fontWeight: FontWeight.bold)))),
        const SizedBox(width: 8),
        Expanded(flex: 3, child: FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerRight,
            child: Text(qtyText, style: TextStyle(color: AppColors.t70)))),
        const SizedBox(width: 8),
        SizedBox(
          width: 64,
          child: action == null
              ? const SizedBox.shrink()
              : FilledButton.tonal(
                  style: FilledButton.styleFrom(padding: EdgeInsets.zero, visualDensity: VisualDensity.compact),
                  onPressed: onTap, child: Text(action)),
        ),
      ]),
    );
  }
}

/// Whole-unit quantity with a slider (up to what you can afford / store / own) and a number field.
class _QtyDialog extends StatefulWidget {
  final String title, item;
  final int maxQty;
  final num price;
  final bool selling;
  final double taxRate;      // the sales tax, taken off what a seller receives
  final Future<int?> Function()? liveMax;   // asked every few seconds: the maximum can change while open
  final bool fixed;          // the tutorial: exactly [maxQty], nothing to change
  const _QtyDialog({required this.title, required this.item, required this.price, required this.maxQty,
      required this.selling, this.taxRate = 0, this.liveMax, this.fixed = false});
  @override
  State<_QtyDialog> createState() => _QtyDialogState();
}

class _QtyDialogState extends State<_QtyDialog> {
  late int _max = widget.maxQty;
  late int _q = widget.maxQty;
  late final _ctl = TextEditingController(text: '${widget.maxQty}');
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (widget.liveMax != null) {
      _timer = Timer.periodic(const Duration(seconds: 4), (_) async {
        final m = await widget.liveMax!();
        if (!mounted || m == null || m == _max) return;
        final atMax = _q >= _max;                // the slider at the end stays at the end
        setState(() => _max = m);
        _set(atMax ? m : _q);
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _set(int v) {
    setState(() => _q = v.clamp(0, _max));
    final t = '$_q';
    if (_ctl.text != t) _ctl.value = TextEditingValue(text: t, selection: TextSelection.collapsed(offset: t.length));
  }

  @override
  Widget build(BuildContext context) {
    final value = (_q * widget.price).round();
    final tax = widget.selling ? (value * widget.taxRate).round() : 0;
    final total = value - tax;
    return AlertDialog(
      title: Text(widget.title),
      content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          GameItemIcon(widget.item, size: 32),
          const SizedBox(width: 8),
          Expanded(child: Text(context.l10n.perUnit(fmtCredits(widget.price), widget.selling && widget.taxRate > 0 ? ' less ${(widget.taxRate * 100).round()}% sales tax' : ''))),
        ]),
        if (_max <= 0)
          Padding(padding: const EdgeInsets.only(top: 12), child: Text(widget.selling
              ? context.l10n.marketNoneToSell : context.l10n.marketNotEnoughCreditsOrRoom,
              style: const TextStyle(color: Colors.orangeAccent)))
        else ...[
          if (widget.fixed)
            Padding(padding: const EdgeInsets.only(top: 12), child: Text(context.l10n.marketQuantity(fmtNum(_q)),
                style: const TextStyle(fontWeight: FontWeight.bold)))
          else ...[
          Slider(value: _q.toDouble(), min: 0, max: _max.toDouble(),
              onChanged: (v) => _set(v.round())),
          TextField(
            controller: _ctl,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(labelText: context.l10n.quantity, helperText: context.l10n.maximumHelper(fmtNum(_max))),
            onChanged: (t) => _set(int.tryParse(t) ?? 0),
          ),
          ],
          const SizedBox(height: 10),
          if (tax > 0)
            Row(children: [
              Expanded(child: Text(context.l10n.marketSalesTax, style: TextStyle(color: AppColors.t70))),
              Text('- ${fmtCredits(tax)}'),
            ]),
          Row(children: [
            Expanded(child: Text(widget.selling ? context.l10n.youWillReceive : context.l10n.youWillPay, style: TextStyle(color: AppColors.t70))),
            Text(fmtCredits(total), style: const TextStyle(fontWeight: FontWeight.bold)),
          ]),
        ],
      ]),
      actions: [
        TextButton(onPressed: () => popIfCurrent(context), child: Text(context.l10n.cancel)),
        FilledButton(onPressed: _q <= 0 ? null : () => popIfCurrent(context, _q), child: Text(context.l10n.confirm)),
      ],
    );
  }
}

/// New or edited buy order: price (prefilled with the top bid) and a quantity slider limited by
/// your credits (price + tax) and room in Central Storage. Shows the price per unit including tax.
class _OrderDialog extends StatefulWidget {
  final String item, name;
  final int freeSpace;
  final double taxRate, credits, initialPrice;
  final double? maxPrice, minPrice;
  final int? initialQty;
  final bool editing;
  const _OrderDialog({required this.item, required this.name, required this.taxRate, required this.credits, required this.freeSpace,
      required this.initialPrice, this.initialQty, this.maxPrice, this.minPrice, this.editing = false});
  @override
  State<_OrderDialog> createState() => _OrderDialogState();
}

class _OrderDialogState extends State<_OrderDialog> {
  late double _price = widget.initialPrice;
  late final _priceCtl = TextEditingController(text: _fmt(widget.initialPrice));
  late final _qtyCtl = TextEditingController();
  int _q = 0;

  static String _fmt(double v) => v == v.roundToDouble() ? v.round().toString() : trimDec(v.toStringAsFixed(2));

  int get _maxQty {
    if (_price <= 0) return 0;
    final afford = (widget.credits / (_price * (1 + widget.taxRate))).floor();
    return max(0, min(afford, widget.freeSpace));
  }

  @override
  void initState() {
    super.initState();
    _q = min(widget.initialQty ?? _maxQty, _maxQty);
    _qtyCtl.text = '$_q';
  }

  void _setQ(int v) {
    setState(() => _q = v.clamp(0, _maxQty));
    final t = '$_q';
    if (_qtyCtl.text != t) _qtyCtl.value = TextEditingValue(text: t, selection: TextSelection.collapsed(offset: t.length));
  }

  @override
  Widget build(BuildContext context) {
    final unitWithTax = _price * (1 + widget.taxRate);
    final value = (_q * _price).round();
    final tax = (value * widget.taxRate).round();
    final m = _maxQty;
    final tooHigh = widget.maxPrice != null && _price > widget.maxPrice! + 1e-9;
    final tooLow = widget.minPrice != null && _price < widget.minPrice! - 1e-9;
    return AlertDialog(
      title: Text(widget.editing ? context.l10n.marketEditBuyOrder : context.l10n.marketPlaceBuyOrder),
      content: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            GameItemIcon(widget.item, size: 32),
            const SizedBox(width: 8),
            Expanded(child: Text(widget.name)),
          ]),
          TextField(
            controller: _priceCtl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
            decoration: InputDecoration(
              labelText: context.l10n.marketPricePerUnit,
              helperText: widget.taxRate > 0
                  ? context.l10n.perUnitInclTax(fmtCredits(unitWithTax), '${(widget.taxRate * 100).round()}') : null,
              errorText: tooHigh ? context.l10n.marketAboveAsk : tooLow ? context.l10n.marketBelowBid : null,
            ),
            onChanged: (t) => setState(() {
              _price = double.tryParse(t) ?? 0;
              _q = min(_q, _maxQty);
              _qtyCtl.text = '$_q';
            }),
          ),
          const SizedBox(height: 8),
          if (m > 0)
            Slider(value: _q.toDouble().clamp(0, m.toDouble()), min: 0, max: m.toDouble(), onChanged: (v) => _setQ(v.round())),
          TextField(
            controller: _qtyCtl,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(labelText: context.l10n.quantity, helperText: context.l10n.maximumHelper(fmtNum(m))),
            onChanged: (t) => _setQ(int.tryParse(t) ?? 0),
          ),
          const SizedBox(height: 10),
          _line(context.l10n.marketAuthorizationLabel, fmtCredits(value + tax), bold: true),
          const SizedBox(height: 6),
          Text(context.l10n.marketEscrowNote,
              style: TextStyle(fontSize: 11, color: AppColors.t54)),
        ]),
      ),
      actions: [
        TextButton(onPressed: () => popIfCurrent(context), child: Text(context.l10n.cancel)),
        FilledButton(
          onPressed: _q <= 0 || _price <= 0 || tooHigh || tooLow ? null : () => popIfCurrent(context, (_q, _price)),
          child: Text(widget.editing ? context.l10n.update : context.l10n.placeOrder),
        ),
      ],
    );
  }

  Widget _line(String k, String v, {bool bold = false}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 1),
        child: Row(children: [
          Expanded(child: Text(k, style: TextStyle(color: AppColors.t70))),
          Text(v, style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
        ]),
      );
}
