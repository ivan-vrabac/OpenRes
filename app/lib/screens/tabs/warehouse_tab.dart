import '../../widgets/glass.dart' show tabPadding;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants.dart';
import '../../v3/company.dart';
import '../../v3/sell_sheet.dart';
import '../../widgets/async_view.dart' show GamePicture, fmtCredits;
import '../../widgets/cards.dart';
import '../../widgets/slide_confirm.dart';
import '../../widgets/top_banner.dart';
import '../../widgets/tutorial.dart' show tutorialFocus, tutorialStorageKey;

import '../../app_colors.dart';
import '../../widgets/popups.dart';
import '../../l10n/l10n_ext.dart';
import '../../l10n/app_global.dart';

/// Central Storage (was the Warehouse in 1.2.3): everything the company has, in ONE total for all
/// items (owner 2026-10-31; electricity counts per kWh, Tantalum-180m is kept apart). Each item's bar
/// shows its share of the total. Tap an item to sell it: to the best buy orders, then the system.
class WarehouseTab extends StatefulWidget {
  const WarehouseTab({super.key});
  @override
  State<WarehouseTab> createState() => _WarehouseTabState();
}

class _WarehouseTabState extends State<WarehouseTab> {
  bool _busy = false;
  // per item: best buy order of other companies (price, qty), the system price and the sales tax
  static Map<String, Map<String, dynamic>> _mkt = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) { context.read<Company>().refresh(); _loadMarket(); });
  }

  Future<void> _loadMarket() async {
    final r = await context.read<Company>().call('/api/v1/market/overview');
    if (!mounted || !r.ok) return;
    setState(() => _mkt = {for (final e in r.list('items')) e['item'] as String: e});
  }

  /// Stored units -> what the player sees (electricity is stored in Wh, shown in kWh).
  static double _shown(String item, num q) => item == 'electricity' ? q / 1000 : q.toDouble();
  static String _unit(String item) => item == 'electricity' ? ' ${tr.unitKwh}' : '';

  double _price(Company co, String item) => ((co.catalog['items']?[item]?['price']) as num?)?.toDouble() ?? 0;
  bool _tradable(Company co, String item) => co.catalog['items']?[item]?['tradable'] == true;
  /// What selling it all now brings (owner 2026-11-03): whole units, the best buy order up to its
  /// quantity, the rest to the system, less the sales tax. Before the market loads: the system price.
  double _worth(Company co, MapEntry<String, double> e) {
    final q = _shown(e.key, e.value).floorToDouble();
    final m = _mkt[e.key];
    if (m == null) return q * _price(co, e.key);
    final sys = (m['systemSell'] as num? ?? _price(co, e.key)).toDouble();
    final bid = (m['bestBid'] as num?)?.toDouble() ?? 0;
    final bidQty = (m['bidQty'] as num?)?.toDouble() ?? 0;
    final toBid = bid > sys ? (q < bidQty ? q : bidQty) : 0.0;
    final gross = toBid * bid + (q - toBid) * sys;
    return gross * (1 - (m['taxRate'] as num? ?? 0).toDouble());
  }

  Future<void> _upgrade(Company co) async {
    final st = (co.state['storage'] as Map?)?.cast<String, dynamic>() ?? const {};
    final lv = (st['level'] as num?)?.toInt() ?? 1;
    final cost = (st['nextCost'] as num?)?.toDouble() ?? 0;
    final cap = (st['nextCapacity'] as num?)?.toDouble() ?? 0;
    final can = co.credits >= cost;
    final ok = await showAppSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(context.l10n.centralStorageLevel('${lv + 1}'), textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 6),
          Text(context.l10n.roomForUnitsInAllElectricity(fmtNum(cap)), textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: AppColors.t60)),
          const SizedBox(height: 16),
          SlideToConfirm(
            label: can ? context.l10n.slideToUpgrade : context.l10n.notEnoughCredits,
            sublabel: fmtCredits(cost),
            icon: Icons.upgrade,
            enabled: can,
            radius: 14,
            onConfirm: () => popIfCurrent(ctx, true),
          ),
          const SizedBox(height: 4),
          Center(child: TextButton(onPressed: () => popIfCurrent(ctx, false), child: Text(context.l10n.cancel))),
        ]),
      )),
    );
    if (ok != true || !mounted) return;
    setState(() => _busy = true);
    final r = await co.call('/api/v3/storage/upgrade');
    if (!mounted) return;
    setState(() => _busy = false);
    if (!r.ok) {
      AppNotify.show(context, r.message ?? context.l10n.upgradeFailed, isError: true);
      return;
    }
    AppNotify.show(context, context.l10n.centralStorageLevel('${r.data['level']}'));
    await co.refresh();
  }

  /// Sell from Central Storage (the shared sell sheet, also on the Market item page).
  Future<void> _sell(Company co, String item, double have) async {
    await showSellSheet(context, co, item, have, busy: (b) { if (mounted) setState(() => _busy = b); });
    if (mounted) _loadMarket();
  }

  @override
  Widget build(BuildContext context) {
    final co = context.watch<Company>();
    if (co.state.isEmpty) return const Center(child: CircularProgressIndicator());
    final st = (co.state['storage'] as Map?)?.cast<String, dynamic>() ?? const {};
    final lv = (st['level'] as num?)?.toInt() ?? 1;
    final cap = (st['capacity'] as num?)?.toDouble() ?? 0;
    final nextCost = (st['nextCost'] as num?)?.toDouble() ?? 0;
    final entries = co.stock.entries
        .map((e) => MapEntry(e.key, (e.value as num).toDouble()))
        .where((e) => _shown(e.key, e.value) >= 1)        // owner 2026-11-01: no leftovers below one unit
        .toList()
      ..sort((a, b) => _worth(co, b).compareTo(_worth(co, a)));
    final value = entries.fold<double>(0, (a, e) => a + _worth(co, e));
    final used = (st['used'] as num?)?.toDouble() ?? 0;
    final usedShare = cap <= 0 ? 0.0 : (used / cap).clamp(0.0, 1.0);
    final full = usedShare >= 0.999;

    const special = {'electricity', 'ta180m'};
    final raw = (co.catalog['raw'] as Map?) ?? const {};
    final groups = <String, List<MapEntry<String, double>>>{
      'Raw materials': [for (final e in entries) if (raw.containsKey(e.key) && !special.contains(e.key)) e],
      'Products': [for (final e in entries) if (!raw.containsKey(e.key) && !special.contains(e.key)) e],
      'Special': [for (final e in entries) if (special.contains(e.key)) e],
    };

    // the tutorial sells the first thing that can be sold
    final firstSale = [for (final g in groups.values) ...g].where((e) => _tradable(co, e.key)).firstOrNull;
    return RefreshIndicator(
      onRefresh: () => Future.wait([co.refresh(), _loadMarket()]),
      child: ValueListenableBuilder<GlobalKey?>(valueListenable: tutorialFocus, builder: (_, focus, list) => ListView(
        // the tutorial's selling card: the list stays still
        physics: focus == tutorialStorageKey ? const NeverScrollableScrollPhysics() : const AlwaysScrollableScrollPhysics(),
        padding: tabPadding(context, 12),
        children: [
          Panel(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(context.l10n.centralStorage, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(context.l10n.level('$lv'), style: TextStyle(fontSize: 12, color: AppColors.accent, fontWeight: FontWeight.w600)),
              ])),
              OutlinedButton.icon(
                icon: const Icon(Icons.upgrade, size: 16),
                label: Text(fmtCredits(nextCost)),
                onPressed: _busy ? null : () => _upgrade(co),
              ),
            ]),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(value: usedShare, minHeight: 8, backgroundColor: Colors.white12,
                  color: full ? Colors.orangeAccent : usedShare > 0.9 ? Colors.amber : AppColors.accent),
            ),
            const SizedBox(height: 8),
            Row(children: [
              Expanded(child: Text(context.l10n.ofUnits(fmtNum(used), fmtNum(cap), (usedShare * 100).toStringAsFixed(0)),
                  style: const TextStyle(fontSize: 12))),
              Text(context.l10n.worth(fmtCredits(value)), style: TextStyle(fontSize: 12, color: AppColors.t60)),
            ]),
            if (full)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(tr.storageIsFullHexesAndPlants,
                    style: const TextStyle(fontSize: 12, color: Colors.orangeAccent)),
              ),
          ])),
          const SizedBox(height: 16),
          if (entries.isEmpty)
            Padding(
              padding: const EdgeInsets.all(32),
              child: Text(context.l10n.centralStorageIsEmptyBuildHexes,
                  textAlign: TextAlign.center, style: TextStyle(color: AppColors.t54)),
            ),
          for (final g in groups.entries)
            if (g.value.isNotEmpty) ...[
              SectionLabel(groupLabel(g.key)),
              for (final e in g.value) _itemCard(co, e, cap, key: identical(e, firstSale) ? tutorialStorageKey : null),
              const SizedBox(height: 12),
            ],
        ],
      )),
    );
  }

  Widget _itemCard(Company co, MapEntry<String, double> e, double cap, {Key? key}) {
    final shown = _shown(e.key, e.value);
    final tradable = _tradable(co, e.key);
    final apart = e.key == 'ta180m';
    return Padding(
      key: key,
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: tradable && !_busy ? () => _sell(co, e.key, e.value) : null,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: SizedBox(height: 44, child: Row(children: [
              _ItemIcon(item: e.key, name: co.itemName(e.key)),
              const SizedBox(width: 12),
              // owner 2026-11-16: name and amount sit in the middle of the row's height (like the Market rows)
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                Text(co.itemName(e.key), maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                const SizedBox(height: 5),
                if (apart)
                  Text(context.l10n.notForSaleForDarkMatter, style: TextStyle(fontSize: 11, color: AppColors.t38))
                else
                  ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: LinearProgressIndicator(
                      value: cap <= 0 ? 0 : (shown / cap).clamp(0.0, 1.0),
                      minHeight: 3, backgroundColor: Colors.white12, color: AppColors.accent,
                    ),
                  ),
              ])),
              const SizedBox(width: 12),
              Column(crossAxisAlignment: CrossAxisAlignment.end, mainAxisAlignment: MainAxisAlignment.center, children: [
                Text(e.key == 'ta180m' ? fmtMass(shown) : '${fmtNum(shown)}${_unit(e.key)}',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.amber, fontSize: 14)),
                if (tradable)
                  Text(fmtCredits(_worth(co, e)), style: TextStyle(fontSize: 11, color: AppColors.t54)),
              ]),
            ])),
          ),
        ),
      ),
    );
  }
}

class _ItemIcon extends StatelessWidget {
  final String item;
  final String name;
  const _ItemIcon({required this.item, required this.name});

  @override
  Widget build(BuildContext context) => SizedBox(
        width: 44, height: 44,
        child: item == 'electricity'
            ? const Icon(Icons.bolt, size: 34, color: Colors.amberAccent)
            : ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: GamePicture(itemPicture(item), width: 44, height: 44, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => CircleAvatar(
                      radius: 20,
                      backgroundColor: AppColors.accent.withValues(alpha: 0.3),
                      child: Text(name.isNotEmpty ? name[0] : '?',
                          style: TextStyle(color: AppColors.accent, fontSize: 14, fontWeight: FontWeight.bold)),
                    )),
              ),
      );
}
