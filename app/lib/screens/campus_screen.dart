import '../widgets/glass.dart' show tabPadding;
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:provider/provider.dart';

import '../app_colors.dart';
import '../constants.dart';
import '../services/chat_bridge.dart';
import '../services/location_service.dart';
import '../v3/company.dart';
import '../widgets/async_view.dart' show GamePicture, fmtCredits;
import '../widgets/cards.dart';
import '../widgets/full_game_sheet.dart';
import '../widgets/picture_cache.dart' show kCampusPicturePx;
import '../widgets/popups.dart';
import '../widgets/slide_confirm.dart';
import '../widgets/top_banner.dart';
import '../widgets/tutorial.dart';
import '../l10n/l10n_ext.dart';
import '../l10n/server_text.dart';
import '../l10n/app_global.dart';

/// The Campus: its picture, level and stage, the weekly visit, the upgrade to the next level, the
/// supervisors with their education, and moving it. Placing it happens on the map ("Place Campus here").
class CampusScreen extends StatefulWidget {
  const CampusScreen({super.key});
  @override
  State<CampusScreen> createState() => _CampusScreenState();
}

/// The server sends UTC times without a zone.
DateTime parseUtc(String s) => DateTime.parse(s.endsWith('Z') || s.contains('+') ? s : '${s}Z');

/// Days left as days:hours:minutes (owner 2026-11-13), e.g. 3:04:20.
/// Time left: dd:hh:mm while a day or more is left, then hh:mm:ss (owner 2026-11-13). tr.empty at 0.
String _countdown(num seconds) {
  if (seconds <= 0) return tr.empty;
  final s = seconds.floor();
  final d = s ~/ 86400, h = (s % 86400) ~/ 3600, m = (s % 3600) ~/ 60, sec = s % 60;
  String two(int v) => v.toString().padLeft(2, '0');
  return d >= 1 ? '${two(d)}:${two(h)}:${two(m)}' : '${two(h)}:${two(m)}:${two(sec)}';
}

/// A live countdown: ticks every second on the phone; it takes the server's number again whenever the
/// server sends a new one, so the server is not asked every second.
class _SupplyTimer extends StatefulWidget {
  final num days;
  final String? emptyAt;          // the moment the bar is empty (UTC, from the server): every screen agrees
  final TextAlign? textAlign;
  final TextStyle? style;
  const _SupplyTimer({required this.days, this.emptyAt, this.textAlign, this.style});
  @override
  State<_SupplyTimer> createState() => _SupplyTimerState();
}

class _SupplyTimerState extends State<_SupplyTimer> {
  late DateTime _got = DateTime.now();
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    _tick = Timer.periodic(const Duration(seconds: 1), (_) { if (mounted) setState(() {}); });
  }

  @override
  void didUpdateWidget(covariant _SupplyTimer old) {
    super.didUpdateWidget(old);
    if (old.days != widget.days) _got = DateTime.now();
  }

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final end = widget.emptyAt == null ? null : DateTime.tryParse(widget.emptyAt!);
    final left = end != null
        ? end.difference(DateTime.now().toUtc()).inSeconds
        : widget.days * 86400 - DateTime.now().difference(_got).inSeconds;
    return Text(_countdown(left), textAlign: widget.textAlign, style: widget.style);
  }
}

class _CampusScreenState extends State<CampusScreen> {
  Map<String, dynamic>? _sups;          // /api/v3/supervisors
  Map<String, dynamic>? _dm;            // /api/v3/darkmatter, once every supervisor is fully educated
  bool _busy = false;
  String? _acting;                         // the action running now: only its own slider shows it
  bool _locating = false;
  int? _pick;
  Duration _skew = Duration.zero;          // server time minus the phone's time
  DateTime get _serverNow => DateTime.now().toUtc().add(_skew);

  /// Time left as text: never "expired", a finished one is "done".
  static String _left(Duration d) => d.inSeconds <= 0 ? '' : fmtDuration(d.inSeconds / 86400);                              // the education step the player chose to train for                  // only the Visit button waits for this
  Timer? _tick;

  Company get _co => context.read<Company>();

  @override
  void initState() {
    super.initState();
    // owner 2026-11-03: the upgrade needs must follow storage without a manual reload: fresh on open,
    // then every 10 s while the Campus is on screen (not under another page)
    WidgetsBinding.instance.addPostFrameCallback((_) { _loadSups(); _co.refresh(); _scheduleMoveRefresh(); });
    var n = 0;
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_queue.isNotEmpty || _co.campus?['moving'] != null) setState(() {});
      if (++n % 10 == 0 && (ModalRoute.of(context)?.isCurrent ?? true) && !_busy) _co.refresh();
    });
  }

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  List<Map<String, dynamic>> get _queue => ((_sups?['queue'] as List?) ?? const []).cast<Map<String, dynamic>>();

  Future<void> _loadSups() async {
    if (!_co.hasCampus) return;
    final r = await _co.call('/api/v3/supervisors');
    if (!mounted || !r.ok) return;
    // the phone's clock can be a few seconds off: count from the server's time
    final sv = r.data['now'] as String?;
    if (sv != null) _skew = parseUtc(sv).difference(DateTime.now().toUtc());
    setState(() => _sups = r.data);
    final by = (r.data['byStep'] as List? ?? const []).cast<num>();
    campusEducated.value = _queue.length + by.skip(1).fold<num>(0, (a, b) => a + b).toInt();
    if (r.data['allEducated'] == true) {
      final dm = await _co.call('/api/v3/darkmatter');
      if (mounted && dm.ok) setState(() => _dm = dm.data);
    }
    // the phone fetches "Supervisor trained" / "Campus moved" at those moments even while it sleeps
    final moving = _co.campus?['moving'] as Map?;
    ChatBridge.wakeAt([
      for (final q in _queue) parseUtc(q['finish'] as String).subtract(_skew),
      if (moving != null) parseUtc(moving['finish'] as String).subtract(_skew),
    ]);
    // a finished education changes the counts: reload once it's done
    final next = _queue.map((q) => parseUtc(q['finish'] as String)).fold<DateTime?>(null,
        (a, b) => a == null || b.isBefore(a) ? b : a);
    if (next != null) {
      final wait = next.difference(_serverNow) + const Duration(seconds: 2);
      Future.delayed(wait.isNegative ? const Duration(seconds: 2) : wait, () {
        if (mounted) _loadSups();
      });
    }
  }

  void _scheduleMoveRefresh() {
    final mv = _co.campus?['moving'] as Map?;
    if (mv == null) return;
    final finish = parseUtc(mv['finish'] as String);
    final wait = finish.difference(_serverNow) + const Duration(seconds: 2);
    Future.delayed(wait.isNegative ? const Duration(seconds: 2) : wait, () {
      if (mounted) _co.refresh();
    });
  }

  void _snack(String msg, {bool error = false}) => AppNotify.show(context, msg, isError: error);

  Future<void> _act(String path, [Map<String, Object?> params = const {}, String? done]) async {
    setState(() { _busy = true; _acting = path; });
    final r = await _co.call(path, params);
    if (!mounted) return;
    setState(() { _busy = false; _acting = null; });
    if (!r.ok) {
      _snack(r.message ?? context.l10n.couldNotDoThatCheckYour, error: true);
      if (r.code == 'free_campus_limit') showFullGameSheet(context);
      return;
    }
    if (done != null) _snack(done);
    await _co.refresh();
    await _loadSups();
  }

  Future<void> _upgrade() async {
    final lv = _co.campusLevel;
    // the free game stops at Campus level 5 (owner 2026-12-07): the unlock sheet instead of the upgrade
    if (_co.state['unlocked'] == false && lv >= 5) {
      showFullGameSheet(context);
      return;
    }
    await _act('/api/v3/campus/upgrade', const {}, tr.campusLevelReached('${lv + 1}'));
  }

  /// A good GPS position (up to 10 s), or null with a message.
  Future<({double lat, double lng})?> _here() async {
    final loc = LocationService.instance;
    if (!await loc.start()) {
      if (!mounted) return null;
      _snack(context.l10n.thisNeedsPreciseLocation, error: true);
      return null;
    }
    setState(() => _locating = true);
    // the GPS may be off away from the Map tab: read it for this one position, a fresh one
    final wasAway = loc.away;
    loc.setAway(false);
    final asked = DateTime.now().subtract(const Duration(seconds: 5));
    bool good(LiveFix? f) => f != null && f.accuracy <= 30 && f.at.isAfter(asked);
    unawaited(loc.askFix());
    final end = DateTime.now().add(const Duration(seconds: 30));      // a cold GPS needs a while
    while (DateTime.now().isBefore(end) && !good(loc.fix.value)) {
      await Future.delayed(const Duration(milliseconds: 250));
    }
    final f = loc.fix.value;
    final pos = f != null && f.at.isAfter(asked) ? f.pos : null;
    loc.setAway(wasAway);
    if (!mounted) return null;
    setState(() => _locating = false);
    if (pos == null) {
      _snack(context.l10n.couldNotGetYourLocation, error: true);
      return null;
    }
    return (lat: pos.latitude, lng: pos.longitude);
  }

  Future<void> _visit() async {
    final p = await _here();
    if (p == null) return;
    await _act('/api/v3/campus/visit', {'lat': p.lat, 'lng': p.lng},
        tr.visitDone);
  }

  /// Educate the next supervisor to `step` (one who has the step before, not queued, on a hex first).
  Future<void> _educate(int step) async {
    final queued = _queue.map((q) => q['sup']).toSet();
    final sups = ((_sups?['supervisors'] as List?) ?? const []).cast<Map<String, dynamic>>()
        .where((s) => (s['edu'] as num).toInt() == step - 1 && !queued.contains(s['id'])).toList()
      ..sort((a, b) => (a['hex'] == null ? 1 : 0).compareTo(b['hex'] == null ? 1 : 0));
    if (sups.isEmpty) return;
    await _act('/api/v3/education/start', {'sup': sups.first['id']});
  }

  @override
  Widget build(BuildContext context) {
    final co = context.watch<Company>();
    return Scaffold(
      appBar: ModalRoute.of(context)?.canPop == true ? AppBar(toolbarHeight: 44, title: Text(context.l10n.campus)) : null,
      body: RefreshIndicator(
        onRefresh: () async {
          await co.refresh();
          await _loadSups();
        },
        // all of it built, so the tutorial can scroll to the supervisors
        // a tutorial task here (Train, the queue): the page stays still, only the lit button works
        child: ValueListenableBuilder<GlobalKey?>(valueListenable: tutorialFocus, builder: (_, focus, __) => ListView(
            physics: focus == campusTrainKey || focus == campusQueueKey
                ? const NeverScrollableScrollPhysics() : const AlwaysScrollableScrollPhysics(),
            padding: tabPadding(context, 12, underAppBar: ModalRoute.of(context)?.canPop == true), scrollCacheExtent: const ScrollCacheExtent.pixels(5000), children: [
          if (!co.hasCampus)
            _noCampus()
          else ...[
            _hero(co),
            const SizedBox(height: 12),
            _visitCard(co),
            if (co.supplies.isNotEmpty) ...[
              const SizedBox(height: 18),
              Text(context.l10n.staffSupplies),
              _suppliesCard(co),
            ],
            const SizedBox(height: 18),
            Text(context.l10n.nextLevel),
            _upgradeCard(co),
            const SizedBox(height: 18),
            Column(key: campusSupervisorsKey, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(context.l10n.supervisors),
              _supervisorsCard(co),
            ]),
            if (_sups?['allEducated'] == true) ...[
              const SizedBox(height: 18),
              Text(context.l10n.research),
              _darkMatterCard(),
            ],
            const SizedBox(height: 18),
            Text(context.l10n.location),
            _moveCard(co),
          ],
        ])),
      ),
    );
  }

  Widget _panel(Widget child, {Color? color}) => Panel(color: color, child: child);

  Widget _noCampus() => _panel(Column(children: [
        Image.asset(campusPicture(1), height: 180, fit: BoxFit.contain, filterQuality: FilterQuality.medium, cacheWidth: kCampusPicturePx),
        const SizedBox(height: 10),
        Text(context.l10n.noCampusYet, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        const SizedBox(height: 6),
        Text(context.l10n.yourCampusIsYourCompanyS2,
            textAlign: TextAlign.center, style: TextStyle(color: AppColors.t60, fontSize: 13)),
      ]));

  // ── Top: the picture, level and stage, the company at a glance ──
  Widget _hero(Company co) {
    final c = co.campus!;
    final lv = co.campusLevel;
    final s = _sups;
    final total = (s?['total'] as num?)?.toInt() ?? (co.state['supervisors'] as num?)?.toInt() ?? 0;
    final assigned = (s?['assigned'] as num?)?.toInt() ?? (co.state['appointed'] as num?)?.toInt();
    final eff = (co.efficiency * 100).round();
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Stack(children: [
        Center(child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 290),
          child: AspectRatio(
            aspectRatio: 75 / 77.94,
            child: Image.asset(campusPicture(lv), fit: BoxFit.contain, filterQuality: FilterQuality.medium, cacheWidth: kCampusPicturePx),
          ),
        )),
        // owner 2026-12-07: the golden full game button, opposite the Info button (hidden once unlocked)
        const Positioned(top: 8, left: 0, child: FullGameButton()),
        Positioned(top: 0, right: 0, child: IconButton(
          tooltip: context.l10n.allLevels,
          icon: Icon(Icons.info_outline, color: AppColors.t70),
          onPressed: () => showCampusLevels(context),
        )),
      ]),
      const SizedBox(height: 6),
      Text(stageLabel(c['stage'] as String? ?? context.l10n.campus), textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
      Text('${context.l10n.campusLevelShort('$lv')}${lv >= 50 ? context.l10n.highestLevel : ''}', textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.accent, fontWeight: FontWeight.w600, fontSize: 13)),
      const SizedBox(height: 12),
      Row(children: [
        StatTile(context.l10n.text('$eff'), context.l10n.efficiency, color: eff >= 100 ? Colors.greenAccent : Colors.orangeAccent),
        // dark matter research: on top of everything made (owner 2026-11-07: it wasn't visible)
        if (co.research > 0) ...[
          const SizedBox(width: 8),
          StatTile('+${(co.research * 100).round()} %', context.l10n.research, color: Colors.lightBlueAccent),
        ],
        if (co.suppliesBonus > 0) ...[
          const SizedBox(width: 8),
          StatTile('+${_pct(co.suppliesBonus)} %', context.l10n.supplies, color: Colors.tealAccent),
        ],
        const SizedBox(width: 8),
        StatTile(assigned == null ? '$total' : '$assigned / $total', context.l10n.appointed),
      ]),
    ]);
  }

  // ── The weekly visit ──
  Widget _visitCard(Company co) {
    final eff = co.efficiency;
    final last = co.campus!['lastVisit'] as String?;
    final days = last == null ? null : DateTime.now().toUtc().difference(parseUtc(last)).inHours / 24;
    final dueIn = days == null ? null : 7 - days;
    final ok = eff >= 1;
    final color = ok ? Colors.greenAccent : Colors.orangeAccent;
    final nextAt = co.campus!['nextVisit'] as String?;
    final wait = nextAt == null ? 0 : parseUtc(nextAt).difference(DateTime.now().toUtc()).inSeconds;
    return _panel(
      color: color.withValues(alpha: 0.07),
      Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Icon(ok ? Icons.check_circle_outline : Icons.warning_amber_rounded, color: color),
          const SizedBox(width: 8),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(context.l10n.weeklyVisit, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(
              !ok ? context.l10n.visitToGetBackTo100
                  : dueIn != null && dueIn > 0 ? tr.nextVisitWithin(fmtDuration(dueIn)) : context.l10n.dueNow,
              style: TextStyle(fontSize: 12, color: ok ? AppColors.t60 : color),
            ),
          ])),
          OutlinedButton.icon(
            onPressed: _busy || _locating || wait > 0 ? null : _visit,
            icon: _locating
                ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.directions_walk, size: 16),
            label: Text(_locating ? context.l10n.findingYou : wait > 0 ? fmtDuration(wait / 86400) : context.l10n.visit),
          ),
        ]),
        if (dueIn != null) ...[
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(value: (dueIn / 7).clamp(0.0, 1.0), minHeight: 5,
                backgroundColor: Colors.white12, color: color),
          ),
        ],
        const SizedBox(height: 8),
        Text(context.l10n.comeWithin200MOnceA2, style: TextStyle(fontSize: 11, color: AppColors.t38)),
      ]),
    );
  }

  // ── Staff supplies (owner 2026-11-10) ──
  /// 0.064 as "6.4", 0.02 as "2".
  static String _pct(num share) {
    final v = share * 100;
    return (v - v.round()).abs() < 0.05 ? '${v.round()}' : v.toStringAsFixed(1);
  }

  static const _needIcons = <String, IconData>{
    'food': Icons.restaurant_outlined, 'drinks': Icons.local_cafe_outlined, 'furniture': Icons.chair_outlined,
    'clothing': Icons.checkroom_outlined, 'technology': Icons.devices_other_outlined,
  };

  Widget _needBar(Map<String, dynamic> n, {double height = 5}) {
    final open = n['open'] == true;
    final fill = (n['fill'] as num).toDouble();
    final strong = fill >= ((_co.supplies['fullAbove'] as num?) ?? 0.5);
    return ClipRRect(
      borderRadius: BorderRadius.circular(3),
      child: LinearProgressIndicator(value: open ? fill.clamp(0.0, 1.0) : 0, minHeight: height,
          backgroundColor: Colors.white12, color: strong ? Colors.tealAccent : Colors.orangeAccent),
    );
  }

  Widget _suppliesCard(Company co) {
    final s = co.supplies;
    final needs = (s['needs'] as List).cast<Map<String, dynamic>>();
    final anyOpen = needs.any((n) => n['open'] == true);
    final bonus = co.suppliesBonus, max = (s['max'] as num).toDouble();
    return _panel(
      color: Colors.tealAccent.withValues(alpha: 0.05),
      Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          const Icon(Icons.volunteer_activism_outlined, color: Colors.tealAccent),
          const SizedBox(width: 8),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(context.l10n.efficiency2(_pct(bonus)), style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(anyOpen ? context.l10n.upToWithEveryNeedCovered(_pct(max)) : context.l10n.opensAtCampusLevel('${s['from']}'),
                style: TextStyle(fontSize: 12, color: AppColors.t60)),
          ])),
          OutlinedButton.icon(
            onPressed: anyOpen ? () => _suppliesSheet() : null,
            icon: const Icon(Icons.local_shipping_outlined, size: 16),
            label: Text(context.l10n.supply),
          ),
        ]),
        // nothing open yet (owner 2026-11-10): just the line above, no bars for a new player
        if (anyOpen) const SizedBox(height: 10),
        if (anyOpen) for (final n in needs)
          Padding(
            padding: const EdgeInsets.only(bottom: 7),
            child: Row(children: [
              Icon(_needIcons[n['key']] ?? Icons.inventory_2_outlined, size: 16,
                  color: n['open'] == true ? AppColors.t70 : AppColors.t38),
              const SizedBox(width: 6),
              SizedBox(width: 118, child: Text(ServerText.term('needs', n['key'] as String, n['name'] as String), maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12, color: n['open'] == true ? null : AppColors.t38))),
              Expanded(child: _needBar(n)),
              SizedBox(width: 92, child: n['open'] == true
                  ? _SupplyTimer(days: n['daysLeft'] as num, emptyAt: n['emptyAt'] as String?,
                      textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: AppColors.t54))
                  // the lock and the text each in their own fixed column, so the rows line up
                  : Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                      Icon(Icons.lock_outline, size: 12, color: AppColors.t38),
                      const SizedBox(width: 4),
                      SizedBox(width: 60, child: Text(context.l10n.campus2('${n['from']}'),
                          style: TextStyle(fontSize: 11, color: AppColors.t38))),
                    ])),
            ]),
          ),
        if (anyOpen) const SizedBox(height: 2),
        if (anyOpen) Text(context.l10n.staffWhoAreLookedAfterMake(_pct(s['each'] as num), '${s['days']}'), style: TextStyle(fontSize: 11, color: AppColors.t38)),
      ]),
    );
  }

  /// What the staff need, what is in Central Storage, and a Supply button for each of the goods.
  Future<void> _suppliesSheet() async {
    String? giving;
    await showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(builder: (ctx, setSheet) {
        final co = _co;
        final s = co.supplies;
        final needs = (s['needs'] as List? ?? const []).cast<Map<String, dynamic>>();
        final stock = co.stock;
        double have(String item) => ((stock[item] as num?) ?? 0).toDouble();

        Future<void> give(Map<String, dynamic> n, Map<String, dynamic> g, int qty) async {
          setSheet(() => giving = '${n['key']}/${g['item']}');
          final r = await co.call('/api/v3/supplies/give', {'need': n['key'], 'item': g['item'], 'qty': qty});
          if (!mounted) return;
          if (!r.ok) {
            _snack(r.message ?? context.l10n.couldNotSupplyThatTryAgain, error: true);
          } else {
            _snack(context.l10n.supplied(fmtNum((r.data['used'] as num).round()), (g['name'] as String).toLowerCase()));
            await co.refresh();
          }
          if (ctx.mounted) setSheet(() => giving = null);
        }

        Widget goodsRow(Map<String, dynamic> n, Map<String, dynamic> g) {
          final item = g['item'] as String;
          final full = (g['full'] as num).toDouble();
          final missing = ((1 - (n['fill'] as num).toDouble()) * full).ceil();
          final qty = have(item).floor() < missing ? have(item).floor() : missing;
          return Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Row(children: [
              ClipRRect(borderRadius: BorderRadius.circular(8), child: GamePicture(itemPicture(item), width: 36, height: 36,
                  fit: BoxFit.cover, errorBuilder: (_, __, ___) => Icon(Icons.inventory_2_outlined, size: 20, color: AppColors.t38))),
              const SizedBox(width: 10),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(ServerText.term('items', g['item'] as String, g['name'] as String), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                // owner 2026-11-13: only the number needed (storage and the Campus per good are not shown)
                Text(tr.requiredAmount(fmtNum(full.round())), style: TextStyle(fontSize: 11, color: AppColors.t54)),
              ])),
              const SizedBox(width: 8),
              FilledButton(
                style: FilledButton.styleFrom(visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(horizontal: 12)),
                // a need that is not open yet cannot be supplied
                onPressed: giving == null && qty >= 1 && n['open'] == true ? () => give(n, g, qty) : null,
                child: giving == '${n['key']}/$item'
                    ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                    : Text(qty >= 1 ? context.l10n.supplyQty(fmtNum(qty)) : missing < 1 ? context.l10n.full : context.l10n.supply),
              ),
            ]),
          );
        }

        // like the Market item sheet: drag it up for the whole list, down to close
        return SafeArea(child: DraggableScrollableSheet(
          expand: false, initialChildSize: 0.8, minChildSize: 0.4, maxChildSize: 1,
          builder: (_, scroll) => SingleChildScrollView(
            controller: scroll,
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(context.l10n.staffSupplies, textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
              const SizedBox(height: 4),
              // owner 2026-11-13: "+x % out of +y % Efficiency", the same wording everywhere
              Text(context.l10n.outOfEfficiency(_pct(co.suppliesBonus), _pct((s['max'] as num?) ?? 0)),
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: AppColors.t60)),
              const SizedBox(height: 6),
              Text(context.l10n.goodsComeFromCentralStorageAny2, textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11, color: AppColors.t38)),
              for (final n in needs)
                Container(
                  margin: const EdgeInsets.only(top: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(14)),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Row(children: [
                      Icon(_needIcons[n['key']] ?? Icons.inventory_2_outlined, size: 18,
                          color: n['open'] == true ? Colors.tealAccent : AppColors.t38),
                      const SizedBox(width: 8),
                      Expanded(child: Text(ServerText.term('needs', n['key'] as String, n['name'] as String), style: TextStyle(fontWeight: FontWeight.bold,
                          color: n['open'] == true ? null : AppColors.t38))),
                      // owner 2026-11-13: one fixed-width column on the right, so the locks line up on every row
                      SizedBox(width: 170, child: Align(alignment: Alignment.centerRight, child: n['open'] == true
                          // owner 2026-11-13: an open need shows only its timer above the bar, no per-need bonus
                          ? const SizedBox.shrink()
                          : Row(mainAxisSize: MainAxisSize.min, children: [
                              Icon(Icons.lock_outline, size: 13, color: AppColors.t38),
                              const SizedBox(width: 4),
                              // a fixed-width text, so the locks sit in the same place on every row
                              SizedBox(width: 140, child: Text(context.l10n.opensAtCampusLevel('${n['from']}'),
                                  style: TextStyle(fontSize: 11, color: AppColors.t38))),
                            ]))),
                    ]),
                    if (n['open'] == true) ...[
                      const SizedBox(height: 8),
                      // the time the bar lasts, above the bar (days:hours:minutes)
                      Center(child: _SupplyTimer(days: n['daysLeft'] as num, emptyAt: n['emptyAt'] as String?, style: TextStyle(fontSize: 11, color: AppColors.t54))),
                      const SizedBox(height: 4),
                      _needBar(n, height: 7),
                      for (final g in (n['goods'] as List).cast<Map<String, dynamic>>()) goodsRow(n, g),
                    ] else
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(context.l10n.moreWith(_pct((s['each'] as num?) ?? 0), (n['goods'] as List).map((g) => ((g as Map)['name'] as String).toLowerCase()).join(', ')),
                            style: TextStyle(fontSize: 11, color: AppColors.t38)),
                      ),
                  ]),
                ),
            ]),
          ),
        ));
      }),
    );
    if (mounted) setState(() {});
  }

  // ── Moving the Campus ──
  Widget _moveCard(Company co) {
    final c = co.campus!;
    final moving = (c['moving'] as Map?)?.cast<String, dynamic>();
    final next = c['nextMove'] as String?;
    final now = _serverNow;
    return _panel(Row(children: [
      Icon(Icons.local_shipping_outlined, color: moving != null ? Colors.orangeAccent : AppColors.accent),
      const SizedBox(width: 10),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(context.l10n.moveYourCampus, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(
          moving != null
              ? context.l10n.movedInYourPlantsPauseUntil(fmtDuration(parseUtc(moving['finish'] as String).difference(now).inSeconds / 86400))
              : next != null
                  ? context.l10n.youCanMoveAgainOn(next.substring(0, 10))
                  : context.l10n.onceAMonthLikePlacingA,
          style: TextStyle(fontSize: 12, color: moving != null ? Colors.orangeAccent : AppColors.t54),
        ),
      ])),
      if (moving != null || next == null) const SizedBox(width: 8),
      if (moving != null)
        OutlinedButton(
          onPressed: _busy ? null : () => _act('/api/v3/campus/move/cancel', const {}, 'Campus move cancelled'),
          child: Text(context.l10n.cancelMove),
        )
      else if (next == null)
        OutlinedButton(onPressed: _busy ? null : () => campusMoveAsked.value = true, child: Text(context.l10n.choosePlace)),
    ]));
  }

  // ── Upgrade: what it takes, in rings like the quests ──
  Widget _upgradeCard(Company co) {
    final lv = co.campusLevel;
    final next = co.campus!['next'] as Map<String, dynamic>?;
    if (next == null) {
      return _panel(Row(children: [
        const Icon(Icons.star, color: Colors.amber, size: 20),
        const SizedBox(width: 8),
        Expanded(child: Text(context.l10n.yourCampusHighest,
            style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold))),
      ]));
    }
    final credits = (next['credits'] as num).toDouble();
    final mats = (next['materials'] as Map).cast<String, dynamic>();
    final needStorage = (next['storage'] as num).toInt();
    final storageLv = ((co.state['storage'] as Map?)?['level'] as num?)?.toInt() ?? 1;
    final stock = co.stock;
    double have(String item) => ((stock[item] as num?) ?? 0).toDouble();
    final ready = co.credits >= credits && storageLv >= needStorage &&
        mats.entries.every((e) => have(e.key) + 1e-9 >= (e.value as num));
    final unlocks = _unlocks(co, lv + 1);

    Widget ring(Widget icon, String name, double got, double want, String text) {
      final done = got + 1e-9 >= want;
      return Column(mainAxisSize: MainAxisSize.min, children: [
        SizedBox(width: 56, height: 56, child: Stack(alignment: Alignment.center, children: [
          SizedBox.expand(child: CircularProgressIndicator(
            value: want <= 0 ? 1 : (got / want).clamp(0.0, 1.0),
            strokeWidth: 3,
            backgroundColor: Colors.white12,
            color: done ? Colors.greenAccent : AppColors.accent,
          )),
          SizedBox(width: 40, height: 40, child: ClipOval(child: Center(child: icon))),
        ])),
        const SizedBox(height: 6),
        Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
        done
            ? const Icon(Icons.check, size: 14, color: Colors.greenAccent)
            : Text(text, maxLines: 1, overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 10, color: AppColors.t54)),
      ]);
    }

    final tiles = <Widget>[
      ring(Icon(Icons.toll, size: 28, color: AppColors.t70), context.l10n.credits, co.credits.toDouble(), credits,
          'ꞓ${_whole(co.credits)} / ꞓ${_whole(credits, up: true)}'),
      for (final e in mats.entries)
        ring(GamePicture(itemPicture(e.key), width: 40, height: 40, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Icon(Icons.inventory_2_outlined, size: 20, color: AppColors.t38)),
            co.itemName(e.key), have(e.key), (e.value as num).toDouble(),
            '${_whole(have(e.key))} / ${_whole(e.value as num, up: true)}'),
      ring(Icon(Icons.warehouse_outlined, size: 26, color: AppColors.t70), context.l10n.storage, storageLv.toDouble(),
          needStorage.toDouble(), context.l10n.levelOfTotal('$storageLv', '$needStorage')),
    ];

    return _panel(Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(context.l10n.level('${lv + 1}'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      // owner 2026-11-16: no "<stage> at level N" line here: what comes later stays a surprise
      if (unlocks.isNotEmpty) ...[
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: AppColors.accent.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(12)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(context.l10n.unlocks, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.accent)),
            const SizedBox(height: 4),
            for (final (what, list) in unlocks)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text.rich(TextSpan(children: [
                  TextSpan(text: '$what: ', style: const TextStyle(fontWeight: FontWeight.w600)),
                  TextSpan(text: list, style: TextStyle(color: AppColors.t70)),
                ]), style: const TextStyle(fontSize: 12)),
              ),
          ]),
        ),
      ],
      const SizedBox(height: 14),
      LayoutBuilder(builder: (ctx, box) {
        final w = (box.maxWidth - 2 * 8) / 3;
        return Wrap(spacing: 8, runSpacing: 12, alignment: WrapAlignment.center, children: [
          for (final t in tiles) SizedBox(width: w, child: t),
        ]);
      }),
      const SizedBox(height: 14),
      // owner 2026-12-07: the free game stops at Campus level 5: the upgrade is grayed out and leads to the full game
      if (_co.state['unlocked'] == false && _co.campusLevel >= 5)
        SizedBox(
          height: 56,
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.t54,
              backgroundColor: Colors.white.withValues(alpha: 0.04),
              side: const BorderSide(color: Colors.white24),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            onPressed: () => showFullGameSheet(context),
            icon: const Icon(Icons.lock_outline),
            label: Text(context.l10n.purchaseFullGame, style: const TextStyle(fontWeight: FontWeight.w700)),
          ),
        )
      else
        SlideToConfirm(
          label: ready ? context.l10n.slideToUpgrade : context.l10n.notEnoughYet,
          sublabel: fmtCredits(credits),
          icon: Icons.upgrade,
          enabled: ready && !_busy,
          busy: _acting == '/api/v3/campus/upgrade',
          radius: 14,
          onConfirm: _upgrade,
        ),
    ]));
  }

  /// What reaching `level` unlocks, by kind: plants, hex resources, education (from the catalog).
  static List<(String, String)> _unlocks(Company co, int level) {
    if (level <= 1) return const [];
    final plants = (co.catalog['plants'] as Map?)?.cast<String, dynamic>() ?? const {};
    final raw = (co.catalog['raw'] as Map?)?.cast<String, dynamic>() ?? const {};
    final made = [for (final e in plants.entries) if ((e.value['unlock'] as num?)?.toInt() == level) ServerText.term('plants', e.key, e.value['name'] as String)];
    final res = [for (final e in raw.entries) if ((e.value['unlock'] as num?)?.toInt() == level) co.itemName(e.key)];
    return [
      if (made.isNotEmpty) (tr.productionLabel, made.join(', ')),
      if (res.isNotEmpty) (tr.resourcesLabel, res.join(', ')),
      if (const [10, 20, 30, 40, 50].contains(level)) (tr.educationLabel, tr.onePlaceInClass),
    ];
  }

  // ── Supervisors (owner 2026-11-03, redone): the team in one bar, who is training, one action ──
  Widget _supervisorsCard(Company co) {
    final s = _sups;
    if (s == null) {
      return _panel(const Center(child: Padding(padding: EdgeInsets.all(8),
          child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)))));
    }
    final steps = (s['steps'] as List).cast<Map<String, dynamic>>();
    final byStep = (s['byStep'] as List).map((e) => (e as num).toInt()).toList();
    final total = (s['total'] as num).toInt();
    final onHexes = (s['assigned'] as num).toInt();
    final slots = (s['slots'] as num).toInt();
    final queue = _queue;
    final books = ((co.stock['books'] as num?) ?? 0).toDouble();
    final queuedFor = <int, int>{};
    for (final q in queue) {
      final to = (q['to'] as num).toInt();
      queuedFor[to] = (queuedFor[to] ?? 0) + 1;
    }
    int count(int k) => k < byStep.length ? byStep[k] : 0;
    int ready(int k) => k == 0 ? 0 : count(k - 1) - (queuedFor[k] ?? 0);
    final choices = [for (var k = 1; k < steps.length; k++) if (ready(k) > 0) k];
    final pick = choices.contains(_pick) ? _pick : (choices.isEmpty ? null : choices.first);

    // the team by education, as one bar
    final bar = Row(children: [
      for (var k = 0; k < steps.length; k++)
        if (count(k) > 0)
          Expanded(flex: count(k), child: Container(height: 12, color: _stepColor(k))),
    ]);
    final legend = Wrap(spacing: 12, runSpacing: 4, children: [
      for (var k = 0; k < steps.length; k++)
        if (count(k) > 0)
          Row(mainAxisSize: MainAxisSize.min, children: [
            Container(width: 8, height: 8, decoration: BoxDecoration(color: _stepColor(k), shape: BoxShape.circle)),
            const SizedBox(width: 5),
            Text('${count(k)} ${stepName(steps[k])}', style: TextStyle(fontSize: 12, color: AppColors.t70)),
          ]),
    ]);

    // who is in class now
    Widget? training;
    if (queue.isNotEmpty) {
      final q = queue.first;
      final to = (q['to'] as num).toInt();
      final left = parseUtc(q['finish'] as String).difference(_serverNow);
      final whole = (steps[to]['hours'] as num).toDouble() * 3600;
      training = Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: _stepColor(to).withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Icon(Icons.school, size: 18, color: _stepColor(to)),
            const SizedBox(width: 8),
            Expanded(child: Text(context.l10n.trainingFor(stepName(steps[to])), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600))),
            Text(_left(left), style: TextStyle(fontSize: 12, color: AppColors.t70)),
          ]),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: whole <= 0 ? 1 : (1 - left.inSeconds / whole).clamp(0.0, 1.0),
              minHeight: 5, backgroundColor: Colors.white12, color: _stepColor(to),
            ),
          ),
          if (queue.length > 1) ...[
            const SizedBox(height: 4),
            Text(context.l10n.moreWaiting('${queue.length - 1}'), style: TextStyle(fontSize: 11, color: AppColors.t54)),
          ],
        ]),
      );
    }

    // one action: four fixed steps; a locked one says why, a step everyone has passed goes away
    final shown = [for (var k = 1; k < steps.length; k++) if ([for (var j = 0; j < k; j++) count(j)].fold(0, (a, b) => a + b) > 0) k];
    Widget action;
    if (shown.isEmpty) {
      action = Text(context.l10n.everyoneHasTheHighestEducation, textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: AppColors.t54));
    } else {
      final st = pick == null ? null : steps[pick];
      final needBooks = st == null ? 0.0 : (st['books'] as num).toDouble();
      final cost = st == null ? 0.0 : (st['credits'] as num).toDouble();
      final why = st == null ? context.l10n.everyoneQueued
          : queue.length >= slots ? context.l10n.theQueueIsFullWaitFor
          : books < needBooks ? context.l10n.needsBooksYouHave(fmtNum(needBooks), fmtNum(books))
          : co.credits < cost ? context.l10n.needsCredits(fmtCredits(cost))
          : null;
      action = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          for (final k in shown) ...[
            if (k != shown.first) const SizedBox(width: 6),
            Expanded(child: _stepButton(stepName(steps[k]), _stepColor(k),
                selected: k == pick, locked: ready(k) <= 0,
                onTap: () => ready(k) <= 0
                    ? AppNotify.show(context, context.l10n.youHaveNoEligibleSupervisorsFor, isError: true)
                    : setState(() => _pick = k))),
          ],
        ]),
        const SizedBox(height: 10),
        FilledButton.icon(
          onPressed: why == null && !_busy ? () => _educate(pick!) : null,
          icon: const Icon(Icons.school_outlined, size: 18),
          label: Text(st == null ? context.l10n.train : tr.trainOneFor(stepName(st))),
        ),
        const SizedBox(height: 6),
        Text(why ?? context.l10n.booksOnAHex(_hours(st!['hours'] as num), fmtNum(needBooks), fmtCredits(cost), '${((st['boost'] as num) * 100).round()}'),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: why == null ? AppColors.t60 : Colors.orangeAccent)),
      ]);
    }

    return _panel(Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        Text('$total', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, height: 1)),
        const SizedBox(width: 8),
        Expanded(child: Text(context.l10n.supervisorsAppointed('$onHexes'), style: TextStyle(fontSize: 13, color: AppColors.t60))),
        // everyone at the top: nothing left to queue or explain
        if (shown.isNotEmpty || queue.isNotEmpty) ...[
        IconButton(
          key: campusQueueKey,
          icon: Badge(
            isLabelVisible: queue.isNotEmpty,
            label: Text('${queue.length}'),
            child: Icon(Icons.format_list_numbered, size: 20, color: AppColors.accent),
          ),
          tooltip: context.l10n.educationQueue,
          visualDensity: VisualDensity.compact,
          onPressed: () => _queueSheet(steps),
        ),
        IconButton(
          icon: Icon(Icons.info_outline, size: 20, color: AppColors.accent),
          tooltip: context.l10n.howSupervisorsWork,
          visualDensity: VisualDensity.compact,
          onPressed: () => _supervisorInfo(steps),
        ),
        ],
      ]),
      const SizedBox(height: 10),
      ClipRRect(borderRadius: BorderRadius.circular(6), child: bar),
      const SizedBox(height: 8),
      legend,
      // grows open instead of pushing the buttons below down at once (owner 2026-11-03: nothing jumps)
      AnimatedSize(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeInOut,
        alignment: Alignment.topCenter,
        child: training == null ? const SizedBox(width: double.infinity)
            : Padding(padding: const EdgeInsets.only(top: 12), child: training),
      ),
      const SizedBox(height: 14),
      KeyedSubtree(key: campusTrainKey, child: action),
    ]));
  }

  Widget _stepButton(String name, Color color, {required bool selected, required bool locked, required VoidCallback onTap}) {
    return Material(
      color: selected ? color.withValues(alpha: 0.22) : Colors.white.withValues(alpha: 0.05),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: selected ? color : Colors.white12, width: selected ? 1.5 : 1)),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: SizedBox(height: 44, child: Stack(alignment: Alignment.center, children: [
          Opacity(opacity: locked ? 0.35 : 1, child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: selected ? color : null))),
          if (locked) Icon(Icons.lock, size: 18, color: AppColors.t70),
        ])),
      ),
    );
  }

  /// The education queue: places still locked by the Campus level on top, the class below. The first one is
  /// in training; the others can be dragged into another order or cancelled for a full refund.
  Future<void> _queueSheet(List<Map<String, dynamic>> steps) async {
    campusQueueSeen.value = true;                 // the tutorial's queue card waits for this
    // the times count down every second; when the one in training is done the queue reloads by itself
    void Function(void Function())? redraw;
    var reloading = false;
    final tick = Timer.periodic(const Duration(seconds: 1), (_) async {
      if (redraw == null) return;
      final q = _queue;
      if (!reloading && q.isNotEmpty && !parseUtc(q.first['finish'] as String).isAfter(_serverNow)) {
        reloading = true;
        await _loadSups();
        reloading = false;
      }
      try { redraw?.call(() {}); } catch (_) {}
    });
    await showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(builder: (ctx, setSheet) {
        redraw = setSheet;
        final s = _sups ?? const {};
        final slots = (s['slots'] as num?)?.toInt() ?? 1;
        final level = (s['campusLevel'] as num?)?.toInt() ?? 1;
        final locked = [for (final l in (s['slotLevels'] as List? ?? const [])) if ((l as num).toInt() > level) l.toInt()];
        final queue = _queue;
        final waiting = queue.skip(1).toList();
        Future<void> reload() async {
          await _loadSups();
          if (ctx.mounted) setSheet(() {});
        }

        Widget row(Map<String, dynamic> q, {required bool training, Key? key, int? index}) {
          final to = (q['to'] as num).toInt();
          final left = parseUtc(q['finish'] as String).difference(_serverNow);
          return Container(
            key: key,
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.fromLTRB(12, 8, 4, 8),
            decoration: BoxDecoration(color: _stepColor(to).withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
            child: Row(children: [
              Icon(training ? Icons.school : Icons.hourglass_top, size: 18, color: _stepColor(to)),
              const SizedBox(width: 10),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(stepName(steps[to]), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                Text(training ? (left.inSeconds > 0 ? context.l10n.inTraining2(_left(left)) : context.l10n.inTraining)
                        : (left.inSeconds > 0 ? context.l10n.waitingReadyIn(_left(left)) : context.l10n.waiting),
                    style: TextStyle(fontSize: 11, color: AppColors.t54)),
              ])),
              if (!training) ...[
                IconButton(
                  tooltip: context.l10n.cancelFullRefund,
                  icon: const Icon(Icons.close, size: 20, color: Colors.redAccent),
                  onPressed: () async {
                    final l = context.l10n;
                    final r = await _co.call('/api/v3/education/cancel', {'sup': q['sup']});
                    if (!ctx.mounted) return;
                    AppNotify.show(ctx, r.ok ? l.cancelledBooksAndBack(fmtNum(r.data['books'] as num), fmtCredits(r.data['credits'] as num)) : (r.message ?? l.couldNotCancel),
                        isError: !r.ok);
                    await _co.refresh();
                    await reload();
                  },
                ),
                ReorderableDragStartListener(index: index!, child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8), child: Icon(Icons.drag_handle))),
              ],
            ]),
          );
        }

        Widget label(String text) => Padding(padding: const EdgeInsets.only(left: 4, bottom: 6),
            child: Text(text, style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.t70)));

        Widget place(String text, IconData icon) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.white12), borderRadius: BorderRadius.circular(12)),
              child: Row(children: [
                Icon(icon, size: 18, color: AppColors.t38),
                const SizedBox(width: 10),
                Text(text, style: TextStyle(fontSize: 13, color: AppColors.t54)),
              ]),
            );

        return SafeArea(child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(ctx).height * 0.85),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(context.l10n.educationQueue, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
              const SizedBox(height: 4),
              Text(context.l10n.oneTrainsInTheTrainingSlot2,
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: AppColors.t54)),
              const SizedBox(height: 14),
              label(context.l10n.trainingSlot),
              if (queue.isNotEmpty) row(queue.first, training: true) else place(context.l10n.freeStartATrainingOnThe, Icons.add_circle_outline),
              const SizedBox(height: 6),
              label(context.l10n.queue),
              if (waiting.isNotEmpty)
                ReorderableListView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  buildDefaultDragHandles: false,
                  // the row itself while it is dragged: no dark card behind it, just a soft shadow
                  proxyDecorator: (child, index, animation) => AnimatedBuilder(
                    animation: animation,
                    builder: (_, c) => Material(
                      type: MaterialType.transparency,
                      child: DecoratedBox(
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), boxShadow: [
                          BoxShadow(color: Colors.black.withValues(alpha: 0.35 * animation.value), blurRadius: 12, offset: const Offset(0, 4)),
                        ]),
                        child: c,
                      ),
                    ),
                    child: child,
                  ),
                  onReorderItem: (from, to) async {
                    final ids = [for (final q in waiting) q['sup']];
                    final moved = ids.removeAt(from);
                    ids.insert(to, moved);
                    // show the new order and its times at once, the server's answer follows
                    final list = (_sups?['queue'] as List? ?? const []).cast<Map<String, dynamic>>();
                    if (list.length > 1) {
                      final rest = [for (final id in ids) list.skip(1).firstWhere((q) => q['sup'] == id)];
                      var at = parseUtc(list.first['finish'] as String);
                      for (final q in rest) {
                        at = at.add(Duration(milliseconds: ((steps[(q['to'] as num).toInt()]['hours'] as num) * 3600000).round()));
                        q['finish'] = at.toIso8601String().replaceAll('Z', '');
                      }
                      setSheet(() => _sups!['queue'] = [list.first, ...rest]);
                    }
                    final l = context.l10n;
                    final r = await _co.call('/api/v3/education/order', {'sups': ids.join(',')});
                    if (!r.ok && ctx.mounted) AppNotify.show(ctx, r.message ?? l.couldNotMoveItTryAgain, isError: true);
                    await reload();
                  },
                  children: [
                    for (var i = 0; i < waiting.length; i++)
                      row(waiting[i], training: false, key: ValueKey(waiting[i]['sup']), index: i),
                  ],
                ),
              for (var i = waiting.length; i < slots - 1; i++) place(context.l10n.freePlace, Icons.add_circle_outline),
              for (final l in locked) place(tr.unlocksAtCampusLevel('$l'), Icons.lock_outline),
              const SizedBox(height: 4),
              Center(child: TextButton(onPressed: () => popIfCurrent(ctx), child: Text(context.l10n.close))),
            ]),
          ),
        ));
      }),
    );
    redraw = null;
    tick.cancel();
  }

  static Color _stepColor(int k) => const [
        Color(0xFF6B7280), Color(0xFF4FC3F7), Color(0xFF81C784), Color(0xFFFFB74D), Color(0xFFE57373),
      ][k.clamp(0, 4)];

  /// The whole ladder, for whoever wants to plan ahead.
  void _supervisorInfo(List<Map<String, dynamic>> steps) {
    showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(context.l10n.supervisors, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
          const SizedBox(height: 8),
          Text(context.l10n.aSupervisorOnAHexMakes2,
              style: TextStyle(fontSize: 13, color: AppColors.t60)),
          const SizedBox(height: 12),
          for (var k = 0; k < steps.length; k++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(children: [
                Expanded(child: Text('${stepName(steps[k])}  +${((steps[k]['boost'] as num) * 100).round()} %',
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600))),
                if (k > 0) Text(context.l10n.books(_hours(steps[k]['hours'] as num), fmtNum(steps[k]['books'] as num), fmtCredits((steps[k]['credits'] as num).toDouble())),
                    style: TextStyle(fontSize: 11, color: AppColors.t54)),
              ]),
            ),
          Center(child: TextButton(onPressed: () => popIfCurrent(ctx), child: Text(context.l10n.close))),
        ]),
      )),
    );
  }

  // ── Dark matter research: the endgame, once every supervisor is fully educated ──
  Widget _darkMatterCard() {
    final dm = _dm;
    if (dm == null) return const SizedBox.shrink();
    final level = (dm['level'] as num).toInt();
    final next = (dm['nextMg'] as num).toDouble();
    final held = (dm['heldMg'] as num).toDouble();
    final bonus = (dm['bonus'] as num).toDouble();
    return _panel(Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        Icon(Icons.blur_on, size: 28, color: AppColors.accent),
        const SizedBox(width: 8),
        Expanded(child: Text(context.l10n.darkMatter, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15))),
        Text(context.l10n.level('$level'), style: TextStyle(color: AppColors.accent, fontWeight: FontWeight.bold, fontSize: 13)),
      ]),
      const SizedBox(height: 6),
      Text(context.l10n.putTantalum180mIntoResearchEvery,
          style: TextStyle(fontSize: 12, color: AppColors.t60)),
      const SizedBox(height: 10),
      Text(context.l10n.nowYouHaveOf('${(bonus * 100).round()}', fmtMass(held), fmtMass(next)),
          style: TextStyle(fontSize: 12, color: AppColors.t70)),
      const SizedBox(height: 4),
      ClipRRect(
        borderRadius: BorderRadius.circular(2),
        child: LinearProgressIndicator(
          value: next <= 0 ? 1 : (held / next).clamp(0.0, 1.0),
          minHeight: 4,
          backgroundColor: Colors.white12,
          color: held >= next ? Colors.greenAccent : AppColors.accent,
        ),
      ),
      const SizedBox(height: 12),
      SlideToConfirm(
        label: held >= next ? context.l10n.slideToInvest : context.l10n.notEnoughYet,
        sublabel: fmtMass(next),
        icon: Icons.science_outlined,
        enabled: held >= next && !_busy,
        busy: _acting == '/api/v3/darkmatter/invest',
        radius: 14,
        onConfirm: () => _act('/api/v3/darkmatter/invest', const {}, 'Dark matter research level ${level + 1}'),
      ),
    ]));
  }

  /// No decimals in the upgrade rings (owner 2026-11-07): 11K / 30K. What you have rounds down and what is
  /// needed rounds up, so it never reads as enough while it isn't.
  /// owner 2026-11-16: the rings showed whole thousands only (10,100 needed read "11K"). Now the game's short
  /// form with up to 2 decimals. What it takes ([up]) reads exactly like the price everywhere else (2.67M on the
  /// button and in the ring); what you have is rounded down, so it never reads as more than you have.
  static String _whole(num v, {bool up = false}) => fmtNum(v, dir: up ? 0 : -1);

  static String _hours(num h) => h < 1 ? tr.durMin('${(h * 60).round()}') : tr.durHours('${h % 1 == 0 ? h.toInt() : h}');
}

/// Every Campus level: stage, supervisors, queue slots, survey radius, unlocks and what it costs.
/// 10 pages of 5 levels (owner 2026-10-30), opening on the page of your level; the page after
/// yours stays locked until you reach the last level of your page, so what comes later is a surprise.
/// Only 5 pictures are decoded at a time.
Future<void> showCampusLevels(BuildContext context) async {
  final co = context.read<Company>();
  final r = await co.call('/api/v3/campus/levels');
  if (!context.mounted || !r.ok) return;
  final levels = r.list('levels');
  final cur = (r.data['level'] as num? ?? 0).toInt();
  const per = 5;
  final pages = (levels.length / per).ceil();
  var page = ((cur.clamp(1, levels.length) - 1) ~/ per);
  bool open(int p) => p == 0 || cur >= p * per;        // level 5 opens page 2 (levels 6-10), ...
  await showAppSheet(
    context: context,
    isScrollControlled: true,
    builder: (ctx) => StatefulBuilder(builder: (ctx, set) {
      final cs = Theme.of(ctx).colorScheme;
      final shown = levels.skip(page * per).take(per).toList();
      // owner 2026-11-06: a sheet, never taller than 80 % of the screen; the levels scroll inside it.
      // A locked page keeps the height of its hidden levels (owner 2026-11-07: it made the sheet shrink,
      // and a fixed 80 % left an empty band under an open page)
      return ConstrainedBox(constraints: BoxConstraints(maxHeight: MediaQuery.of(ctx).size.height * 0.8), child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              Expanded(child: Text(context.l10n.campusLevels, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
              IconButton(
                onPressed: page > 0 ? () => set(() => page--) : null,
                icon: const Icon(Icons.chevron_left),
              ),
              Text('${page + 1} / $pages', style: TextStyle(color: AppColors.t70)),
              IconButton(
                onPressed: page < pages - 1 ? () => set(() => page++) : null,
                icon: const Icon(Icons.chevron_right),
              ),
            ]),
            const SizedBox(height: 6),
            Flexible(child: SingleChildScrollView(child: open(page)
                ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    for (final l in shown) _levelCard(co, cs, l, cur),
                  ])
                : Stack(children: [
                    // the page's levels, unseen, only to give it their height
                    ExcludeSemantics(child: IgnorePointer(child: Visibility(
                      visible: false, maintainSize: true, maintainAnimation: true, maintainState: true,
                      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                        for (final l in shown) _levelCard(co, cs, l, cur),
                      ]),
                    ))),
                    Positioned.fill(child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: cs.surfaceContainerHigh, borderRadius: BorderRadius.circular(12)),
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        Icon(Icons.lock_outline, size: 48, color: AppColors.t38),
                        const SizedBox(height: 10),
                        Text(context.l10n.reachCampusLevelToSeeWhat('${page * per}'),
                            textAlign: TextAlign.center, style: TextStyle(color: AppColors.t70)),
                      ]),
                    )),
                  ]))),
          ]),
        ),
      ));
    }),
  );
}

/// A distance for people: 100 m, 950 m, 1.5 km, 5 km.
String _dist(num m) => m < 1000 ? '${m.round()} m'
    : '${(m / 1000).toStringAsFixed(m % 1000 == 0 ? 0 : 1)} km';

/// One Campus level in the levels sheet: the picture, what it gives, what it unlocks and what it costs.
Widget _levelCard(Company co, ColorScheme cs, Map<String, dynamic> l, int cur) {
  final lvl = (l['level'] as num).toInt();
  final cost = l['cost'] as Map<String, dynamic>?;
  final here = lvl == cur, done = lvl < cur;
  final slots = (l['queueSlots'] as num).toInt();
  Widget chip(IconData icon, String text) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.06), borderRadius: BorderRadius.circular(8)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 13, color: AppColors.t54),
          const SizedBox(width: 4),
          Text(text, style: TextStyle(fontSize: 11, color: AppColors.t70)),
        ]),
      );
  final unlocks = _CampusScreenState._unlocks(co, lvl);
  // owner 2026-11-06: every card the same height, its description scrolls inside it (as before)
  return Container(
    height: 100,
    margin: const EdgeInsets.only(bottom: 6),
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: here ? cs.primary.withValues(alpha: 0.15) : cs.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: here ? cs.primary : cs.outline.withValues(alpha: 0.4)),
    ),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(campusPicture(lvl), width: 52, height: 54, fit: BoxFit.contain, cacheWidth: kCampusPicturePx, gaplessPlayback: true),
      ),
      const SizedBox(width: 10),
      Expanded(child: SingleChildScrollView(physics: const ClampingScrollPhysics(),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text(tr.level('$lvl'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(width: 6),
          Expanded(child: Text(stageLabel(l['stage'] as String? ?? ''), overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12, color: AppColors.t54))),
          if (here) Text(tr.you, style: TextStyle(fontSize: 11, color: cs.primary, fontWeight: FontWeight.bold))
          else if (done) Icon(Icons.check, size: 16, color: Colors.greenAccent.withValues(alpha: 0.8)),
        ]),
        const SizedBox(height: 4),
        Wrap(spacing: 4, runSpacing: 4, children: [
          chip(Icons.groups_outlined, tr.campusSupervisorsCount('${l['supervisors']}')),
          chip(Icons.school_outlined, tr.educationSlots(slots)),
          chip(Icons.satellite_alt, tr.surveysDist(_dist(l['surveyRadius'] as num))),
        ]),
        for (final (what, list) in unlocks)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.lock_open, size: 14, color: AppColors.accent),
              const SizedBox(width: 4),
              Expanded(child: Text('$what: $list', style: TextStyle(fontSize: 12, color: AppColors.accent))),
            ]),
          ),
        if (cost != null) ...[
          const SizedBox(height: 6),
          Text(tr.toReachItCentralStorageLevel(fmtNum(cost['credits'] as num), (cost['materials'] as Map).entries.map((e) => ', ${fmtNum(e.value as num)} ${co.itemName(e.key as String).toLowerCase()}').join(), '${cost['storage']}'),
              style: TextStyle(fontSize: 11, color: AppColors.t54)),
        ],
      ]))),
    ]),
  );
}
