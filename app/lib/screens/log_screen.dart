import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import '../app_colors.dart';
import '../constants.dart' show fmtFull;
import '../models/player_provider.dart';
import '../services/api_service.dart';
import '../v3/company.dart';
import '../widgets/cards.dart';
import '../l10n/l10n_ext.dart';
import '../l10n/app_localizations.dart';
import '../l10n/app_global.dart';

/// Activity log (Account > Activity log): what your company did in the last 7 days, newest first,
/// one block per day. Coordinates are links: tapping one shows the place on the map.
class LogScreen extends StatefulWidget {
  const LogScreen({super.key});
  @override
  State<LogScreen> createState() => _LogScreenState();
}

class _LogScreenState extends State<LogScreen> {
  final List<Map<String, dynamic>> _entries = [];
  bool _loading = true;
  int _total = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load({bool more = false}) async {
    setState(() => _loading = true);
    final r = await ApiService.getLog(context.read<PlayerProvider>().sid, offset: more ? _entries.length : 0);
    if (!mounted) return;
    setState(() {
      if (!more) _entries.clear();
      _entries.addAll(((r?['entries'] as List?) ?? const []).cast<Map<String, dynamic>>());
      _total = (r?['total'] as num?)?.toInt() ?? _entries.length;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final canPop = ModalRoute.of(context)?.canPop == true;
    // one card per day, newest first
    final days = <String, List<(Map<String, dynamic>, DateTime?)>>{};
    for (final e in _entries) {
      final ts = DateTime.tryParse('${e['ts']}Z')?.toLocal();
      (days[ts == null ? '' : _dayName(context.l10n, ts)] ??= []).add((e, ts));
    }
    return Scaffold(
      appBar: canPop ? AppBar(toolbarHeight: 40, title: Text(context.l10n.activityLog)) : null,
      body: _loading && _entries.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(padding: const EdgeInsets.fromLTRB(12, 10, 12, 16), children: [
                Padding(
                  padding: const EdgeInsets.only(left: 4, bottom: 10),
                  child: Text(context.l10n.theLast7DaysTapA,
                      style: TextStyle(fontSize: 12, color: AppColors.t54)),
                ),
                if (_entries.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(32),
                    child: Center(child: Text(context.l10n.nothingYet, style: TextStyle(color: AppColors.t54))),
                  ),
                for (final d in days.entries) ...[
                  SectionLabel(d.key),
                  RowGroup([for (final (e, ts) in d.value) _tile(e, ts)]),
                  const SizedBox(height: 14),
                ],
                if (_entries.length < _total)
                  OutlinedButton(
                    onPressed: _loading ? null : () => _load(more: true),
                    child: Text(context.l10n.showOlder),
                  ),
              ]),
            ),
    );
  }

  static String _dayName(AppLocalizations l, DateTime t) {
    final now = DateTime.now();
    final days = DateTime(now.year, now.month, now.day).difference(DateTime(t.year, t.month, t.day)).inDays;
    return days == 0 ? l.logToday : days == 1 ? l.logYesterday : '${t.year}-${_two(t.month)}-${_two(t.day)}';
  }

  static String _two(int v) => v.toString().padLeft(2, '0');

  Widget _tile(Map<String, dynamic> e, DateTime? ts) {
    final type = e['type'] as String? ?? '';
    final data = (e['data'] as Map?)?.cast<String, dynamic>() ?? const {};
    final lat = (data['lat'] as num?)?.toDouble(), lng = (data['lng'] as num?)?.toDouble();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(width: 24, child: Icon(_icon(type), size: 20, color: _color(type))),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(_label(context.l10n, type, data), style: const TextStyle(fontSize: 13)),
          if (lat != null && lng != null)
            InkWell(
              onTap: () => showOnMap(LatLng(lat, lng)),
              child: Padding(
                padding: const EdgeInsets.only(top: 3),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.place_outlined, size: 13, color: AppColors.accent),
                  const SizedBox(width: 2),
                  Text('${lat.toStringAsFixed(5)}, ${lng.toStringAsFixed(5)}',
                      style: TextStyle(fontSize: 11, color: AppColors.accent)),
                ]),
              ),
            ),
        ])),
        const SizedBox(width: 8),
        Text(ts == null ? '' : '${_two(ts.hour)}:${_two(ts.minute)}', style: TextStyle(fontSize: 11, color: AppColors.t38)),
      ]),
    );
  }

  static String _c(dynamic v) => 'ꞓ${fmtFull((v as num?) ?? 0)}';

  // NOTE (2026-11-16): the generated text methods take their values in ALPHABETICAL order of the names in the
  // text ({cost}, {name}, {qty}), not in the order they are read. The log had every line mixed up.
  static String _label(AppLocalizations l, String t, Map<String, dynamic> d) {
    String s(Object? v) => '${v ?? ''}';
    switch (t) {
      case 'hex_built': return l.logBuiltHex(_c(d['cost']), s(d['name']), s(d['quality']));
      case 'hex_renewed':
        return d['n'] == 1 ? l.logRenewedHex(_c(d['cost']), s(d['name']))
            : l.logRenewedLeases(_c(d['cost']), s(d['n']));
      case 'hex_cancelled':
        return d['n'] == 1 ? l.logGaveUpHex(s(d['name']), _c(d['refund']))
            : l.logGaveUpHexes(s(d['n']), _c(d['refund']));
      case 'hex_switched': return l.logSwitchedHex(_c(d['cost']), s(d['name']), s(d['quality']));
      case 'survey': return l.logSurvey(_c(d['cost']), fmtFull((d['radius'] as num? ?? 0).round()));
      case 'campus_placed': return l.logCampusPlaced;
      case 'campus_visit': return l.logCampusVisit;
      case 'campus_move': return l.logCampusMove;
      case 'campus_move_cancelled': return l.logCampusMoveCancelled;
      case 'campus_moved': return l.logCampusMoved;
      case 'campus_upgrade': return l.logCampusUpgrade(_c(d['cost']), s(d['level']));
      case 'storage_upgrade': return l.logStorageUpgrade(_c(d['cost']), s(d['level']));
      case 'plant': return d['level'] == 1 ? l.logPlantFirst(_c(d['cost']), s(d['name']))
          : l.logPlantLevel(_c(d['cost']), s(d['level']), s(d['name']));
      case 'education': return l.logEducation(fmtFull(d['books'] as num? ?? 0), _c(d['cost']), s(d['step']));
      case 'sold': return l.logSold(_c(d['credits']), s(d['name']), fmtFull(d['qty'] as num? ?? 0), d['unit'] == 'kWh' ? tr.unitKwhSpaced : '');
      case 'daily_reward': return l.logDailyReward(_c(d['credits']), s(d['day']));
      case 'dark_matter': return l.logDarkMatter(s(d['level']));
      case 'marketbuy':
        return d['from'] != null
            ? l.logBoughtFrom(_c(d['cost']), s(d['name'] ?? ''), fmtFull(d['qty'] as num? ?? 0), s(d['from']))
            : l.logBought(_c(d['cost']), s(d['name'] ?? ''), fmtFull(d['qty'] as num? ?? 0));
      case 'marketsold':
        return l.logSoldTo(d['to'] != null ? s(d['to']) : l.logABuyer, _c(d['earned']),
            s(d['name'] ?? ''), fmtFull(d['qty'] as num? ?? 0));
      case 'rename': return l.logRename(s(d['name'] ?? d['company_name'] ?? ''));
      default: return t;
    }
  }

  static IconData _icon(String t) => switch (t) {
        'hex_built' => Icons.add_location_alt_outlined,
        'hex_renewed' => Icons.autorenew,
        'hex_cancelled' => Icons.remove_circle_outline,
        'hex_switched' => Icons.swap_horiz,
        'survey' => Icons.satellite_alt,
        'campus_placed' || 'campus_visit' || 'campus_moved' => Icons.location_city_outlined,
        'campus_move' || 'campus_move_cancelled' => Icons.local_shipping_outlined,
        'campus_upgrade' || 'storage_upgrade' => Icons.upgrade,
        'plant' => Icons.factory_outlined,
        'education' => Icons.school_outlined,
        'sold' || 'marketsold' => Icons.payments_outlined,
        'marketbuy' => Icons.shopping_cart_outlined,
        'daily_reward' => Icons.local_fire_department_outlined,
        'dark_matter' => Icons.blur_on,
        _ => Icons.circle_outlined,
      };

  static Color _color(String t) => switch (t) {
        'hex_cancelled' || 'campus_move_cancelled' => Colors.orangeAccent,
        'sold' || 'marketsold' || 'marketbuy' || 'daily_reward' => Colors.amber,
        'campus_upgrade' || 'storage_upgrade' || 'plant' => Colors.lightBlueAccent,
        _ => AppColors.accent,
      };
}
