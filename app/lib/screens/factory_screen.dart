import '../widgets/glass.dart' show tabPadding;
import 'dart:async';
import '../widgets/async_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:provider/provider.dart';
import '../models/player_provider.dart';
import '../models/tab_config.dart';
import '../services/kept.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/top_banner.dart';
import '../constants.dart';
import '../v3/company.dart';
import '../widgets/popups.dart';
import '../widgets/slide_confirm.dart';

import '../app_colors.dart';
import '../l10n/l10n_ext.dart';
import '../l10n/app_global.dart';
import '../l10n/server_text.dart';

/// Production & Assembly (was Factories in 1.2.3): the plants inside the Campus. A plant runs its
/// recipe all the time while it's switched on, each level once more in parallel, from what is in
/// Central Storage (inputs and electricity) into Central Storage (/api/v3/plants).
/// 0.2.3 redo (owner 2026-10-31): electricity balance on top, plants as picture cards with their
/// status (ACTIVE / STANDBY / IDLE) and recipe as pictures; a plant opens a sheet with its recipe
/// choice and slide to upgrade; plants to build open a sheet with slide to build.
class FactoryScreen extends StatefulWidget {
  const FactoryScreen({super.key});
  @override
  State<FactoryScreen> createState() => _FactoryScreenState();
}

class _FactoryScreenState extends State<FactoryScreen> {
  List<Map<String, dynamic>>? _plants;
  double? _kwhUse;                         // the server's target kWh per hour of the running plants (owner 2026-11-15)
  bool _loading = true;
  bool _busy = false;
  Timer? _refreshTimer;
  Timer? _liveTimer;
  bool _liveBusy = false;
  VoidCallback? _sheetRedraw;              // redraws the open plant sheet when fresh figures arrive
  // The recipes just tapped, per plant, until the server has them (owner 2026-11-11: two quick taps lost one,
  // and the on/off switch flickered). Taps change this at once; one request goes out when the tapping stops.
  final Map<String, List<int>> _mixDraft = {};
  final Map<String, Timer> _mixTimers = {};
  // player's own order of plants (keys), kept on this device
  static const _kOrder = 'plant_order';
  List<String> _order = [];

  Company get _co => context.read<Company>();

  String get _keptKey => Kept.key(context.read<PlayerProvider>().player?.hid ?? '', 'plants');

  @override
  void initState() {
    super.initState();
    // the plants as last seen (owner 2026-11-06: a spinner every time): at once, then refreshed
    final kept = Kept.now(_keptKey);
    if (kept != null) {
      _plants = (kept['plants'] as List).cast<Map<String, dynamic>>();
      _loading = false;
    } else {
      Kept.fromDisk(_keptKey).then((d) {
        if (d == null || !mounted || _plants != null) return;
        setState(() { _plants = (d['plants'] as List).cast<Map<String, dynamic>>(); _loading = false; });
      });
    }
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() => _order = p.getStringList(_kOrder) ?? []);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
    _refreshTimer = Timer.periodic(const Duration(seconds: 60), (_) => _load(silent: true));
    // owner 2026-11-16: the status and the percentages follow by themselves while Production is looked at
    _liveTimer = Timer.periodic(const Duration(seconds: 5), (_) => _tickLive());
  }

  /// Fetches the plants again, but only while this page is really on screen and the app is open.
  void _tickLive() {
    if (!mounted || _busy || _liveBusy) return;
    final life = WidgetsBinding.instance.lifecycleState;
    if (life != null && life != AppLifecycleState.resumed) return;
    // on screen: Production is the tab shown, or it was opened as a page of its own (from More)
    final route = ModalRoute.of(context);
    if (shownGameTab != GameTabId.factories && (route == null || route.isFirst)) return;
    _liveBusy = true;
    _load(silent: true).whenComplete(() => _liveBusy = false);
  }

  @override
  void dispose() {
    for (final t in _mixTimers.values) {
      t.cancel();
    }
    _refreshTimer?.cancel();
    _liveTimer?.cancel();
    super.dispose();
  }

  Future<void> _load({bool silent = false}) async {
    if (!silent && _plants == null) setState(() => _loading = true);
    final r = await _co.call('/api/v3/plants');
    if (!mounted) return;
    setState(() {
      _loading = false;
      if (r.ok) {
        _plants = r.list('plants');
        _kwhUse = (r.data['kwhUsePerHour'] as num?)?.toDouble();
        Kept.save(_keptKey, {'plants': _plants});
      }
    });
    try {
      _sheetRedraw?.call();
    } catch (_) {}                                                // the sheet is closed
  }

  void _snack(String msg, {bool error = false}) => AppNotify.show(context, msg, isError: error);

  Future<void> _act(String path, Map<String, Object?> params, [String? done]) async {
    setState(() => _busy = true);
    final r = await _co.call(path, params);
    if (!mounted) return;
    setState(() => _busy = false);
    if (!r.ok) {
      _snack(r.message ?? context.l10n.couldNotDoThatCheckYour, error: true);
      return;
    }
    if (done != null) _snack(done);
    await Future.wait([_load(silent: true), _co.refresh()]);
  }

  /// Tapped recipe [i] of plant [p]: in or out of what it makes, shown at once and sent a moment later.
  void _tapRecipe(Map<String, dynamic> p, int i, VoidCallback redraw) {
    final key = p['key'] as String;
    final next = (_mixDraft[key] ?? _mix(p)).toSet();
    if (!next.remove(i)) next.add(i);
    if (next.isEmpty) return;                                     // one always stays
    _mixDraft[key] = next.toList()..sort();
    redraw();
    _mixTimers[key]?.cancel();
    _mixTimers[key] = Timer(const Duration(milliseconds: 500), () => _sendMix(key, redraw));
  }

  Future<void> _sendMix(String key, VoidCallback redraw) async {
    final want = _mixDraft[key];
    if (want == null) return;
    final r = await _co.call('/api/v3/plants/mix', {'key': key, 'recipes': want.join(',')});
    if (!mounted) return;
    if (!r.ok) {
      _snack(r.message ?? context.l10n.couldNotDoThatCheckYour, error: true);
      _mixDraft.remove(key);
    }
    await Future.wait([_load(silent: true), _co.refresh()]);
    if (!mounted) return;
    if (_mixDraft[key] != null && _mixDraft[key]!.join(',') == want.join(',')) _mixDraft.remove(key);   // no newer taps
    try {
      redraw();
    } catch (_) {}                                                // the sheet is closed
  }

  List<Map<String, dynamic>> get _mine {
    final list = (_plants ?? const []).where((p) => (p['level'] as num) > 0).toList();
    int pos(Map<String, dynamic> p) {
      final i = _order.indexOf(p['key'] as String);
      return i < 0 ? 1 << 30 : i;
    }
    final idx = {for (var i = 0; i < list.length; i++) list[i]['key']: i};
    list.sort((a, b) { final c = pos(a).compareTo(pos(b)); return c != 0 ? c : idx[a['key']]!.compareTo(idx[b['key']]!); });
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final co = context.watch<Company>();
    final canPop = ModalRoute.of(context)?.canPop == true;
    final mine = _mine;
    if (_loading && _plants == null) {
      return Scaffold(
        appBar: canPop ? AppBar(toolbarHeight: 44, title: Text(context.l10n.production)) : null,
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    if (_plants == null) {
      return Scaffold(
        appBar: canPop ? AppBar(toolbarHeight: 44, title: Text(context.l10n.production)) : null,
        body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(context.l10n.couldNotLoadYourPlants, style: TextStyle(color: AppColors.t54)),
          const SizedBox(height: 8),
          FilledButton(onPressed: _load, child: Text(context.l10n.tryAgain)),
        ])),
      );
    }
    final open = _plants!.where((p) => (p['level'] as num) == 0 && p['unlocked'] == true).toList();
    final locked = _plants!.where((p) => p['unlocked'] != true).toList()
      ..sort((a, b) => (a['unlock'] as num).compareTo(b['unlock'] as num));
    return Scaffold(
      appBar: canPop ? AppBar(toolbarHeight: 44, title: Text(context.l10n.production)) : null,
      body: RefreshIndicator(
        onRefresh: () => Future.wait([_load(), co.refresh()]),
        child: ListView(scrollCacheExtent: const ScrollCacheExtent.pixels(2000), padding: tabPadding(context, 12, underAppBar: canPop), children: [
          if (!co.hasCampus)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(context.l10n.placeYourCampusOnTheMap,
                  style: const TextStyle(color: Colors.orangeAccent, fontSize: 13)),
            ),
          _EnergyCard(co: co, plants: mine, kwhUse: _kwhUse),
          const SizedBox(height: 14),
          if (mine.isNotEmpty) ...[
            Text(context.l10n.yourPlants),
            // owner 2026-11-13: two plants a row; hold one and drop it on another to rearrange (kept on this phone)
            _grid([for (final p in mine) _dragPlant(mine, p, co)]),
            const SizedBox(height: 16),
          ],
          if (open.isNotEmpty) ...[
            Text(context.l10n.buildAPlant),
            _grid(_newCards(open, co)),
            const SizedBox(height: 16),
          ],
          if (locked.isNotEmpty) ...[
            Text(context.l10n.laterWithABiggerCampus),
            _grid(_newCards(locked, co)),
          ],
        ]),
      ),
    );
  }

  /// Two cards per row.
  /// A plant you can hold and drop onto another one to rearrange (owner 2026-11-13).
  Widget _dragPlant(List<Map<String, dynamic>> mine, Map<String, dynamic> p, Company co) {
    final key = p['key'] as String;
    final card = _PlantCard(key: ValueKey(key), plant: p, co: co, status: _status(co, p), onTap: () => _plantSheet(p));
    return DragTarget<String>(
      onWillAcceptWithDetails: (d) => d.data != key,
      onAcceptWithDetails: (d) => _movePlant(mine, d.data, key),
      builder: (context, candidates, _) => LongPressDraggable<String>(
        data: key,
        feedback: Material(color: Colors.transparent, child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 170),
            child: _PlantCard(plant: p, co: co, status: _status(co, p), onTap: () {}))),
        childWhenDragging: Opacity(opacity: 0.35, child: card),
        child: Container(
          decoration: candidates.isNotEmpty
              ? BoxDecoration(borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.accent, width: 2))
              : null,
          child: card,
        ),
      ),
    );
  }

  Future<void> _movePlant(List<Map<String, dynamic>> mine, String fromKey, String toKey) async {
    final keys = mine.map((p) => p['key'] as String).toList();
    final from = keys.indexOf(fromKey), to = keys.indexOf(toKey);
    if (from < 0 || to < 0) return;
    keys.insert(to, keys.removeAt(from));
    setState(() => _order = keys);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_kOrder, keys);
  }

  // owner 2026-11-13: the new-plant cards are kept between rebuilds (a rebuild of the screen was rebuilding all of them)
  Object? _newCardsFor;
  final Map<String, Widget> _newCardCache = {};
  List<Widget> _newCards(List<Map<String, dynamic>> plants, Company co) {
    if (!identical(_newCardsFor, _plants)) {
      _newCardCache.clear();
      _newCardsFor = _plants;
    }
    return [
      for (final p in plants)
        _newCardCache.putIfAbsent(p['key'] as String, () => _NewPlantCard(plant: p, co: co, onTap: () => _buildSheet(p))),
    ];
  }

  // owner 2026-11-13: each card is its own repaint layer, so scrolling reuses its drawing instead of redrawing it
  Widget _grid(List<Widget> cards) => LayoutBuilder(builder: (context, c) {
        final w = (c.maxWidth - 10) / 2;
        return Wrap(spacing: 10, runSpacing: 10, children: [for (final card in cards) SizedBox(width: w, child: RepaintBoundary(child: card))]);
      });

  /// A plant: its picture and status, on or off, its recipe, and slide to upgrade.
  Future<void> _plantSheet(Map<String, dynamic> p0) => showAppSheet<void>(
        context: context,
        isScrollControlled: true,
        builder: (ctx) => StatefulBuilder(builder: (ctx, set) {
          _sheetRedraw = () => set(() {});
          final co = context.read<Company>();
          final p = (_plants ?? const []).firstWhere((x) => x['key'] == p0['key'], orElse: () => p0);
          final level = (p['level'] as num).toInt();
          final running = p['running'] == true;
          final recipes = (p['recipes'] as List).cast<Map<String, dynamic>>();
          final ri = (p['recipe'] as num).toInt();
          final rec = recipes[ri];
          final cost = (p['nextCost'] as num).toDouble();
          final st = _status(co, p);
          final mix = _mixDraft[p['key']] ?? _mix(p);                  // what was just tapped, or what the server has
          Future<void> act(String path, Map<String, Object?> params, [String? done]) async {
            await _act(path, params, done);
            set(() {});
          }
          return SafeArea(child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                ClipRRect(borderRadius: BorderRadius.circular(12), child: GamePicture(plantPicture(p['key'] as String), width: 72, height: 72, fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Icon(Icons.factory, size: 56, color: AppColors.accent))),
                const SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(ServerText.term('plants', p['key'] as String, p['name'] as String), style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Row(children: [
                    _statusBadge(st, _statusLabel(st, p)),
                    const SizedBox(width: 6),
                    Text(context.l10n.level('$level'), style: TextStyle(color: AppColors.t54, fontSize: 12)),
                  ]),
                ])),
                Switch(value: running, onChanged: _busy ? null
                    : (on) => act('/api/v3/plants/run', {'key': p['key'], 'on': on ? 1 : 0})),
              ]),
              const SizedBox(height: 6),
              // owner 2026-11-13: no "Working" line when running: the ACTIVE status above says it
              if (st != _Status.active && !(st == _Status.partial && _short(co, rec).isEmpty)) ...[
                Text(st.explain(_short(co, rec)), style: TextStyle(fontSize: 12, color: st.color)),
                const SizedBox(height: 12),
              ],
              // tap a row to add it to what the plant makes, or take it out (owner 2026-11-10): the chosen
              // recipes share the plant evenly; an older server only knows one recipe
              _RecipeList(co: co, recipes: recipes, level: level, mix: mix, live: _live(p),
                  onSelect: p['mix'] == null
                      ? (_busy ? null : (i) => act('/api/v3/plants/recipe', {'key': p['key'], 'recipe': i}))
                      : (i) => _tapRecipe(p, i, () => set(() {}))),
              const SizedBox(height: 8),
              // owner 2026-11-15: only while the plant is producing
              if (_status(co, p) == _Status.active)
                Text(context.l10n.addsOfValuePerHour(fmtNum((mix.fold<double>(0, (a, i) => a + (recipes[i]['profitPerHour'] as num)) / mix.length * level * co.outputFactor).round())),
                    style: TextStyle(fontSize: 12, color: AppColors.t54)),
              const SizedBox(height: 16),
              SlideToConfirm(
                label: context.l10n.upgradeToLevel('${level + 1}'),
                sublabel: 'ꞓ${fmtNum(cost)}',
                icon: Icons.upgrade,
                height: 60,
                radius: 14,
                enabled: !_busy && co.credits >= cost,
                onConfirm: () => act('/api/v3/plants/upgrade', {'key': p['key']}, '${ServerText.term('plants', '${p['key']}', '${p['name']}')} level ${level + 1}'),
              ),
              if (co.credits < cost)
                Padding(padding: const EdgeInsets.only(top: 6),
                    child: Text(context.l10n.notEnoughCreditsYet, textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 12, color: Colors.redAccent.withValues(alpha: 0.8)))),
              const SizedBox(height: 4),
              Center(child: TextButton(onPressed: () => popIfCurrent(ctx), child: Text(context.l10n.close))),
            ]),
          ));
        }),
      );

  /// A plant not built yet: what it can make, and slide to build (or the Campus level it needs).
  Future<void> _buildSheet(Map<String, dynamic> p) => showAppSheet<void>(
        context: context,
        isScrollControlled: true,
        builder: (ctx) {
          final co = context.read<Company>();
          final locked = p['unlocked'] != true;
          final cost = (p['nextCost'] as num).toDouble();
          final recipes = (p['recipes'] as List).cast<Map<String, dynamic>>();
          return SafeArea(child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                ClipRRect(borderRadius: BorderRadius.circular(12), child: GamePicture(plantPicture(p['key'] as String), width: 72, height: 72, fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Icon(Icons.factory, size: 56, color: AppColors.accent))),
                const SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(ServerText.term('plants', p['key'] as String, p['name'] as String), style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                  Text(locked ? context.l10n.unlocksAtCampus('${p['unlock']}')
                      : _status(co, p) == _Status.active ? context.l10n.addsOfValuePerHourAt(fmtNum((recipes.first['profitPerHour'] as num).round())) : '',
                      style: TextStyle(fontSize: 12, color: locked ? Colors.orangeAccent : AppColors.t54)),
                ])),
              ]),
              const SizedBox(height: 12),
              _RecipeList(co: co, recipes: recipes, level: 1),
              const SizedBox(height: 8),
              if (!locked)
                SlideToConfirm(
                  label: context.l10n.build,
                  sublabel: 'ꞓ${fmtNum(cost)}',
                  icon: Icons.construction,
                  height: 60,
                  radius: 14,
                  enabled: !_busy && co.credits >= cost,
                  onConfirm: () {
                    popIfCurrent(ctx);
                    _act('/api/v3/plants/build', {'key': p['key']}, '${ServerText.term('plants', '${p['key']}', '${p['name']}')} built');
                  },
                ),
              const SizedBox(height: 4),
              Center(child: TextButton(onPressed: () => popIfCurrent(ctx), child: Text(context.l10n.close))),
            ]),
          ));
        },
      );
}

/// ACTIVE: switched on and working; STANDBY: switched on, waiting for inputs or electricity;
/// IDLE: switched off (owner 2026-10-31: these words instead of off/waiting/running).
enum _Status {
  active(Colors.greenAccent),
  standby(Colors.redAccent),             // owner 2026-11-16: red, so it reads apart from the orange percentage
  // owner 2026-11-16: switched on and working, but below its rate because an input (or electricity, or room) is
  // short. Its badge shows how much of its rate it really runs at: 0 % to 99 %, whole numbers.
  partial(Colors.orange),
  idle(Colors.grey);

  final Color color;
  const _Status(this.color);

  String get label => switch (this) {
        _Status.active => tr.active,
        _Status.standby => tr.standby,
        _Status.partial => '',                    // its badge is the percentage (_statusLabel)
        _Status.idle => tr.idle,
      };

  String explain(List<String> short) => switch (this) {
        _Status.active => tr.workingItTakesItsInputsFrom,
        _Status.standby || _Status.partial => tr.waitingForInCentralStorage(short.join(', ')),
        _Status.idle => tr.switchedOffSwitchItOnTo,
      };
}

/// What the recipe needs that Central Storage doesn't have enough of for one batch.
List<String> _short(Company co, Map<String, dynamic> rec) {
  final stock = co.stock;
  return [
    for (final e in (rec['inputs'] as Map).entries)
      if (((stock[e.key] as num?) ?? 0) < (e.value as num)) co.itemName(e.key as String).toLowerCase(),
    if ((rec['kwh'] as num) > 0 && ((stock['electricity'] as num?) ?? 0) < (rec['kwh'] as num) * 1000) 'electricity',
  ];
}

/// The recipes a plant runs at once (indexes); they share it evenly. An older server sends only `recipe`.
List<int> _mix(Map<String, dynamic> p) {
  final m = [for (final i in (p['mix'] as List? ?? const [])) (i as num).toInt()];
  return m.isEmpty ? [(p['recipe'] as num).toInt()] : m;
}

/// The part (0 to 1) of its rate each running recipe really made in the last stretch of time, measured by the
/// server (owner 2026-11-16: a power plant short of fuel showed its full kWh). Null from a server that does not
/// measure it yet, or before the first measurement.
Map<int, double>? _live(Map<String, dynamic> p) {
  final m = p['live'];
  if (m is! Map || m.isEmpty) return null;
  return {for (final e in m.entries) int.tryParse('${e.key}') ?? -1: (e.value as num).toDouble()};
}

/// How much of its rate the whole plant really runs at (0 to 1): its recipes share it evenly, so it is their
/// average. Null when the server has not measured it.
double? _runPart(Map<String, dynamic> p) {
  final live = _live(p);
  if (live == null) return null;
  final mix = _mix(p);
  return mix.fold<double>(0, (a, i) => a + (live[i] ?? 0)) / mix.length;
}

/// The badge text: ACTIVE, STANDBY, IDLE, or the percentage of a plant running below its rate. Never a decimal:
/// anything above nothing reads at least 0 %, anything below full at most 99 % (owner 2026-11-16).
String _statusLabel(_Status st, Map<String, dynamic> p) =>
    st == _Status.partial ? '${((_runPart(p) ?? 0) * 100).floor().clamp(0, 99)}%' : st.label;

_Status _status(Company co, Map<String, dynamic> p) {
  if (p['running'] != true) return _Status.idle;
  // measured: ACTIVE while one of its recipes really makes something (also on what just comes in from the hexes)
  final part = _runPart(p);
  if (part != null) return part <= 0 ? _Status.standby : part >= 0.9995 ? _Status.active : _Status.partial;
  // owner 2026-11-15: STANDBY while Central Storage is full (nothing can be stored) or when no recipe the plant
  // runs has what it needs; ACTIVE as long as one of its recipes is working
  if (_storageFull(co)) return _Status.standby;
  final recipes = (p['recipes'] as List).cast<Map<String, dynamic>>();
  return _mix(p).any((i) => !_starved(co, recipes[i])) ? _Status.active : _Status.standby;
}

/// A recipe with nothing of one of its inputs (or of the electricity) in Central Storage: it cannot run at all.
/// Owner 2026-11-15: the plant runs on whatever is left, so being short of a whole batch is not STANDBY.
bool _starved(Company co, Map<String, dynamic> rec) {
  final stock = co.stock;
  for (final e in (rec['inputs'] as Map).entries) {
    if (((stock[e.key] as num?) ?? 0) <= 0) return true;
  }
  return (rec['kwh'] as num) > 0 && ((stock['electricity'] as num?) ?? 0) <= 0;
}

/// The part (0 to 1) of a recipe's rate that storage can feed right now: the smallest of stock / need over the
/// inputs and the electricity. A plant on leftovers makes that part of its rate.
double _runShare(Company co, Map<String, dynamic> rec) {
  final stock = co.stock;
  var share = 1.0;
  for (final e in (rec['inputs'] as Map).entries) {
    final need = (e.value as num).toDouble();
    if (need <= 0) continue;
    final s = ((stock[e.key] as num?) ?? 0).toDouble() / need;
    if (s < share) share = s;
  }
  final kwh = (rec['kwh'] as num).toDouble();
  if (kwh > 0) {
    final s = ((stock['electricity'] as num?) ?? 0).toDouble() / (kwh * 1000);
    if (s < share) share = s;
  }
  return share < 0 ? 0 : share;
}

/// Central Storage has no room left (used up to its capacity, less one unit).
bool _storageFull(Company co) {
  final s = co.state['storage'] as Map?;
  if (s == null) return false;
  final cap = (s['capacity'] as num?)?.toDouble() ?? 0;
  final used = (s['used'] as num?)?.toDouble() ?? 0;
  return cap > 0 && used >= cap - 1;
}

// owner 2026-11-13: solid colour and white bold text, so ACTIVE, STANDBY and IDLE read apart at a glance
Widget _statusBadge(_Status s, String text) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),   // the same height as the Lv badge
      decoration: BoxDecoration(color: s.color.withValues(alpha: 0.85), borderRadius: BorderRadius.circular(8)),
      child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
    );

/// "12 lumber", "5 kWh", "0.4 mg tantalum-180m".
String _qty(Company co, String item, num q) {
  final name = co.itemName(item);       // owner 2026-11-13: the same capitalised names as the Market
  if (item == 'electricity') return '${fmtNum(q)} kWh';
  if (item == 'ta180m') return '${fmtMass(q)} $name';
  return '${_rate(q)} $name';
}

/// Small rates show their decimals (owner 2026-11-13: tantalum and supercomputers read 0 otherwise).
String _rate(num q) {
  final a = q.abs();
  if (a == 0) return '0';
  if (a >= 1) return fmtNum(q);
  return a < 0.001 ? '<0.001' : trimDec(q.toStringAsFixed(3));
}

Widget _itemIcon(String item, {double size = 16}) => item == 'electricity'
    ? Icon(Icons.bolt, size: size, color: Colors.amberAccent)
    : SizedBox(
        width: size, height: size,
        child: ClipRRect(borderRadius: BorderRadius.circular(size / 5),
            child: GamePicture(itemPicture(item), width: size, height: size, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Icon(Icons.inventory_2_outlined, size: size - 2, color: AppColors.t38))),
      );

/// Just the pictures: the inputs (and electricity), then the product (cards).
Widget _recipeIcons(Map<String, dynamic> rec, {double size = 22}) => Row(mainAxisSize: MainAxisSize.min, children: [
      for (final e in (rec['inputs'] as Map).keys) ...[_itemIcon(e as String, size: size), const SizedBox(width: 3)],
      if ((rec['kwh'] as num) > 0) ...[_itemIcon('electricity', size: size), const SizedBox(width: 3)],
      Icon(Icons.chevron_right, size: size * 0.8, color: AppColors.t38),
      _itemIcon(rec['output'] as String, size: size),
    ]);

/// What a plant makes, grouped by product (owner 2026-11-07: the old wrapped chips looked random):
/// a header per product, then one row per way to make it, inputs on the left and the amount per hour on
/// the right, all lined up. With `onSelect` a tap adds a row to what the plant makes or takes it out; the rows
/// in `mix` are lit and show their real rate (they share the plant evenly), the others what they would make.
class _RecipeList extends StatelessWidget {
  final Company co;
  final List<Map<String, dynamic>> recipes;
  final int level;
  final List<int>? mix;
  final ValueChanged<int>? onSelect;
  /// What the running recipes really make, as a part of their rate (see _live). Power plants show it.
  final Map<int, double>? live;
  const _RecipeList({required this.co, required this.recipes, required this.level, this.mix, this.onSelect, this.live});

  @override
  Widget build(BuildContext context) {
    final groups = <String, List<int>>{};
    for (var i = 0; i < recipes.length; i++) {
      groups.putIfAbsent(recipes[i]['output'] as String, () => []).add(i);
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      // owner 2026-11-13: no Makes heading any more; each row says what it makes
      const SizedBox(height: 6),
      // owner 2026-11-13: one row per recipe, each saying what it makes on the right (no repeated group headings)
      for (final i in [for (final g in groups.values) ...g]) _row(i),
    ]);
  }

  Widget _row(int i) {
    final rec = recipes[i];
    final on = mix?.contains(i) ?? false;
    // batches per hour (visit, research, supplies); a chosen row at its share of the plant, the others at what
    // they would get if added
    final share = mix == null ? 1 : on ? mix!.length : mix!.length + 1;
    final per = level / (rec['hours'] as num).toDouble() * co.outputFactor / share;
    final inputs = (rec['inputs'] as Map).cast<String, dynamic>();
    final kwh = (rec['kwh'] as num).toDouble();
    // owner 2026-11-16: a running recipe shows what it really makes (less when an input is low; a power plant its
    // real kWh), in orange when that is below its rate. The needs on the left stay the full rate: what it would take.
    final double? part0 = (on && live != null) ? live![i] : null;
    final made = part0 ?? 1.0;
    final low = part0 != null && part0 < 0.995;
    Widget part(String item, num q) => Row(mainAxisSize: MainAxisSize.min, children: [
          _itemIcon(item, size: 18),
          const SizedBox(width: 5),
          Text(_qty(co, item, q), style: TextStyle(fontSize: 12, color: AppColors.t70)),
        ]);
    final row = Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: on ? AppColors.accent.withValues(alpha: 0.12) : Colors.white.withValues(alpha: 0.04),
        border: Border.all(color: on ? AppColors.accent.withValues(alpha: 0.7) : Colors.transparent),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        // owner 2026-11-13: the needs in one column (electricity included), what it makes on the right
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          for (final e in inputs.entries) Padding(padding: const EdgeInsets.symmetric(vertical: 2),
              child: FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft,
                  child: part(e.key, (e.value as num) * per))),
          // owner 2026-11-16: the same room above and below as the other needs (its line sat too close to them)
          if (kwh > 0) Padding(padding: const EdgeInsets.symmetric(vertical: 2),
              child: FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft,
                  child: part('electricity', kwh * per))),
        ])),
        Container(width: 1, height: 40, margin: const EdgeInsets.symmetric(horizontal: 8), color: Colors.white24),
        // owner 2026-11-13: what it makes, and its name directly under it, centred in its own box
        SizedBox(width: 92, child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.center, children: [
          FittedBox(fit: BoxFit.scaleDown, child: Row(mainAxisSize: MainAxisSize.min, children: [
            _itemIcon(rec['output'] as String, size: 20),
            const SizedBox(width: 4),
            Text(rec['output'] == 'ta180m' ? '${fmtMass((rec['qty'] as num) * per * made)}/h' : '${_rate((rec['qty'] as num) * per * made)}/h', style: TextStyle(fontSize: 13,
                fontWeight: FontWeight.bold, color: low ? Colors.orangeAccent : Colors.greenAccent)),
          ])),
          const SizedBox(height: 2),
          Text(co.itemName(rec['output'] as String), textAlign: TextAlign.center, maxLines: 2,
              overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 11, color: AppColors.t54)),
        ])),
      ]),
    );
    final tap = onSelect != null && recipes.length > 1 && !(on && mix!.length == 1) ? () => onSelect!(i) : null;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: tap == null ? row : InkWell(borderRadius: BorderRadius.circular(10), onTap: tap, child: row),
    );
  }
}

/// Electricity at a glance (owner 2026-10-31: don't forget energy): what solar and wind hexes and
/// power plants make, what the active plants use, what is stored and how long it lasts.
class _EnergyCard extends StatelessWidget {
  final Company co;
  final List<Map<String, dynamic>> plants;
  final double? kwhUse;                    // the server's target: every running plant at full need (owner 2026-11-15)
  const _EnergyCard({required this.co, required this.plants, this.kwhUse});

  @override
  Widget build(BuildContext context) {
    final income = (co.state['incomePerHour'] as Map?) ?? const {};
    final fromHexes = ((income['electricity'] as num?) ?? 0) / 1000;               // Wh per hour
    var fromPlants = 0.0, target = 0.0;
    for (final p in plants) {
      if (p['running'] != true) continue;
      final mix = _mix(p);
      for (final i in mix) {
        final rec = (p['recipes'] as List)[i] as Map<String, dynamic>;
        final rate = (p['level'] as num) / (rec['hours'] as num) / mix.length;
        target += (rec['kwh'] as num) * rate;                      // kWh per hour at full target, standby or not
        // STANDBY: nothing of an input is left, so the recipe makes nothing; on leftovers it makes its share
        final live = _live(p);
        if (live != null) {
          // measured by the server: what the recipe really made, as a part of its rate (owner 2026-11-16)
          if (rec['output'] == 'electricity') fromPlants += (rec['qty'] as num) * rate * co.outputFactor * (live[i] ?? 0);
          continue;
        }
        if (_starved(co, rec)) continue;
        if (rec['output'] == 'electricity') fromPlants += (rec['qty'] as num) * rate * co.outputFactor * _runShare(co, rec);
      }
    }
    final used = kwhUse ?? target;                                 // the server's figure; `target` if it is missing
    // what is made right now (live). Central Storage full: the server adds no electricity (hexes or plants),
    // so nothing is made (audit 2026-11-15)
    final made = _storageFull(co) ? 0.0 : fromHexes + fromPlants;
    // owner 2026-11-13: the Plants row: what all plants make per hour, and the kWh used and made
    // owner 2026-12-06: Value/h is the value the plants add at full rate (the leaderboard figure: outputs less inputs and
    // electricity); one number only
    final plantsValue = plants.fold<num>(0, (a, p) => a + ((p['marginPerHour'] as num?) ?? (p['valuePerHour'] as num?) ?? 0));
    // owner 2026-12-07: two equal tiles like the Hexes tab. Power supply = kWh making / kWh using as a percentage
    // (0 % no power, 100 % exactly enough, 999 %+ at the top); red up to 50 %, orange up to 75 %, green above.
    // The kWh figures and the warning text moved into the sheet behind the info icon.
    final pct = used > 0 ? made / used * 100 : (made > 0 ? 1000.0 : null);
    final pctText = pct == null ? '-' : pct >= 999.5 ? '999%+' : '${pct.round()}%';
    final pctColor = pct == null ? null : pct.round() <= 50 ? Colors.redAccent : pct.round() <= 75 ? Colors.orange : Colors.greenAccent;
    return Row(children: [
      Expanded(child: _plantStat(context.l10n.grossProfitH, 'ꞓ${fmtNum(plantsValue.round())}', Icons.trending_up)),
      const SizedBox(width: 8),
      Expanded(child: _plantStat(context.l10n.powerSupply, pctText, Icons.bolt, valueColor: pctColor,
          onTap: () => _powerInfo(context, used, made))),
    ]);
  }

  void _powerInfo(BuildContext context, double used, double made) {
    showAppSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(context.l10n.powerSupply, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: _plantStat(context.l10n.kwhUsingH, fmtNum(used), Icons.power,
                valueColor: used > made ? Colors.redAccent : null)),
            const SizedBox(width: 8),
            Expanded(child: _plantStat(context.l10n.kwhMakingH, fmtNum(made), Icons.bolt)),
          ]),
          if (used > made) ...[
            const SizedBox(height: 10),
            Text(context.l10n.youAreUsingMoreElectricityThan, textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.redAccent, fontSize: 12, fontWeight: FontWeight.w700)),
          ],
          const SizedBox(height: 10),
          Text(context.l10n.powerSupplyInfo, style: TextStyle(fontSize: 12, color: AppColors.t60)),
          Center(child: TextButton(onPressed: () => popIfCurrent(ctx), child: Text(context.l10n.close))),
        ]),
      )),
    );
  }
}

/// One of your plants: picture with its status, name, level and the recipe as pictures.
class _PlantCard extends StatelessWidget {
  final Map<String, dynamic> plant;
  final Company co;
  final _Status status;
  final VoidCallback onTap;
  const _PlantCard({super.key, required this.plant, required this.co, required this.status, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final p = plant;
    final rec = (p['recipes'] as List)[(p['recipe'] as num).toInt()] as Map<String, dynamic>;
    // owner 2026-11-13: a plain tap area and a container, without the ink layer (cheaper to draw)
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Stack(children: [
              ClipRRect(borderRadius: BorderRadius.circular(12), child: AspectRatio(aspectRatio: 1.6, child: Opacity(
                  opacity: status == _Status.idle ? 0.45 : 1,
                  child: GamePicture(plantPicture(p['key'] as String), fit: BoxFit.cover, cacheWidth: kBigPicturePx,
                      errorBuilder: (_, __, ___) => Icon(Icons.factory, size: 40, color: AppColors.accent)),
                )),
              ),
              Positioned(top: 6, left: 6, child: _statusBadge(status, _statusLabel(status, plant))),
              Positioned(
                top: 6, right: 6,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(8)),
                  child: Text(context.l10n.lv('${p['level']}'), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold,
                      color: Colors.white)),
                ),
              ),
            ]),
            const SizedBox(height: 8),
            Text(ServerText.term('plants', p['key'] as String, p['name'] as String), maxLines: 1, overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: _recipeIcons(rec, size: 20)),
          ]),
        ),
      ),
    );
  }
}

/// A plant you can build (or will, at a bigger Campus): picture, name, price or the level it needs.
class _NewPlantCard extends StatelessWidget {
  final Map<String, dynamic> plant;
  final Company co;
  final VoidCallback onTap;
  const _NewPlantCard({required this.plant, required this.co, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final p = plant;
    final locked = p['unlocked'] != true;
    final cost = (p['nextCost'] as num).toDouble();
    final rec = ((p['recipes'] as List).first as Map).cast<String, dynamic>();
    // owner 2026-11-13: the fade only for locked cards (an extra drawing pass for every card otherwise)
    // owner 2026-11-13: a plain tap area and a container, without the ink layer (cheaper to draw)
    final card = GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              ClipRRect(borderRadius: BorderRadius.circular(12), child: AspectRatio(aspectRatio: 1.6, child: GamePicture(plantPicture(p['key'] as String), fit: BoxFit.cover, cacheWidth: kBigPicturePx,
                    errorBuilder: (_, __, ___) => Icon(Icons.factory, size: 40, color: AppColors.accent))),
              ),
              const SizedBox(height: 8),
              Text(ServerText.term('plants', p['key'] as String, p['name'] as String), maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: Row(mainAxisSize: MainAxisSize.min,
                  children: [
                    _recipeIcons(rec, size: 20),
                    if ((p['recipes'] as List).length > 1)
                      Padding(padding: const EdgeInsets.only(left: 6),
                          child: Text('+${(p['recipes'] as List).length - 1}',
                              style: TextStyle(fontSize: 12, color: AppColors.t54, fontWeight: FontWeight.bold))),
                  ])),
              const SizedBox(height: 4),
              Row(children: locked
                  ? [const Icon(Icons.lock_outline, size: 13, color: Colors.orangeAccent), const SizedBox(width: 3),
                      Text(context.l10n.campus2('${p['unlock']}'), style: const TextStyle(fontSize: 12, color: Colors.orangeAccent))]
                  : [CreditsIcon(size: 14, ok: co.credits >= cost), const SizedBox(width: 3),
                      Text(fmtNum(cost), style: TextStyle(fontSize: 12,
                          color: co.credits >= cost ? AppColors.t70 : Colors.redAccent))]),
            ]),
          ),
        ),
    );
    return locked ? Opacity(opacity: 0.5, child: card) : card;
  }
}

/// One figure of the Plants row (label small above the value).
// owner 2026-11-13: the same tile as the Hexes figures: value on top, label under it
// a warning colour when the plants use more kWh than they make
/// A figure tile like the Hexes tab's (icon and value, label under). With onTap a small info icon sits top right.
Widget _plantStat(String label, String value, IconData icon, {Color? valueColor, VoidCallback? onTap}) {
  final tile = Container(
    height: 64,
    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(14)),
    child: Stack(children: [
      Positioned.fill(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 14, color: AppColors.accent),
          const SizedBox(width: 4),
          FittedBox(child: Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: valueColor))),
        ]),
        const SizedBox(height: 2),
        Text(label, style: TextStyle(fontSize: 10, color: AppColors.t54)),
      ])),
      if (onTap != null) Positioned(top: 5, right: 6, child: Icon(Icons.info_outline, size: 13, color: AppColors.t54)),
    ]),
  );
  return onTap == null ? tile : GestureDetector(behavior: HitTestBehavior.opaque, onTap: onTap, child: tile);
}
