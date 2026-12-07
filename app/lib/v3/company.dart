import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/full_game.dart';
import '../services/game_api.dart';
import '../l10n/server_text.dart';
import '../l10n/app_global.dart';

/// OpenRes 0.3: the company as the server sees it (/api/v3/state) plus the catalog of names.
/// Screens read it through Provider and call [refresh] after anything that changes it.
class Company extends ChangeNotifier {
  Company(this.sid, {this.onCredits});

  /// The balance of every refresh, for the top bar.
  final void Function(int credits)? onCredits;

  /// The signed-in company, provided at the app root (main.dart) so pages pushed from any tab can
  /// read it too (owner 2026-10-31: the Luxury screen stayed empty, it could not reach the company).
  static final ValueNotifier<Company?> active = ValueNotifier(null);

  final String sid;
  Map<String, dynamic> state = const {};
  Map<String, dynamic> catalog = const {};
  bool loading = false;
  String? error;

  Future<ApiResult> call(String path, [Map<String, Object?> params = const {}]) => GameApi.call(path, sid, params);

  static const _catalogKey = 'catalog_copy';

  /// The catalog (names, items, rules) is kept on the phone: the server sends its version `v` in the catalog and
  /// `catalogV` in every state, and the app asks for the catalog again only when they differ (load test 2026-11-17:
  /// the catalog was 12 % of all requests and never changes between server updates).
  Future<void> start() async {
    // purchases of the full game that the server has not seen yet come back here (owner 2026-12-07)
    FullGame.instance.onUnlocked = refresh;
    unawaited(FullGame.instance.start());
    Map<String, dynamic>? copy;
    try {
      final saved = (await SharedPreferences.getInstance()).getString(_catalogKey);
      if (saved != null) copy = Map<String, dynamic>.from(jsonDecode(saved) as Map);
    } catch (_) {}
    if (copy == null) {
      await _loadCatalog();                               // first start: the names before the first screen
    } else {
      catalog = copy;
    }
    await refresh();
    final want = state['catalogV'];
    if (copy != null && (want is! String || catalog['v'] != want)) {
      await _loadCatalog();                               // the server has a newer catalog (or an older server: as before)
      notifyListeners();
    }
  }

  Future<void> _loadCatalog() async {
    final c = await call('/api/v3/catalog');
    if (!c.ok) return;
    catalog = c.data;
    try {
      (await SharedPreferences.getInstance()).setString(_catalogKey, jsonEncode(c.data));
    } catch (_) {}
  }

  Future<void> refresh() async {
    loading = true;
    final r = await call('/api/v3/state');
    loading = false;
    if (r.ok) {
      state = r.data;
      error = null;
      if (state['credits'] is num) onCredits?.call((state['credits'] as num).floor());
    } else {
      error = r.message;
    }
    notifyListeners();
  }

  // ── shortcuts ──
  num get credits => (state['credits'] as num?) ?? 0;
  Map<String, dynamic>? get campus => state['campus'] as Map<String, dynamic>?;
  int get campusLevel => (campus?['level'] as num?)?.toInt() ?? 0;
  bool get hasCampus => campusLevel > 0;
  double get efficiency => (campus?['efficiency'] as num?)?.toDouble() ?? 1.0;
  /// Dark matter research: +1 % output per level (0.3 = +30 %).
  double get research => (campus?['research'] as num?)?.toDouble() ?? 0.0;
  /// What hexes and plants really make compared with their base rate: the weekly visit times research
  /// (owner 2026-11-07: the rates shown left the research boost out).
  double get outputFactor => efficiency * (1 + research) * (1 + suppliesBonus);
  /// Staff supplies (owner 2026-11-10): five needs, each up to +2 % output while its bar is kept up. Empty
  /// from a server that does not have them yet.
  Map<String, dynamic> get supplies => (campus?['supplies'] as Map?)?.cast<String, dynamic>() ?? const {};
  double get suppliesBonus => (supplies['bonus'] as num?)?.toDouble() ?? 0.0;
  Map<String, dynamic> get stock => (state['stock'] as Map?)?.cast<String, dynamic>() ?? const {};
  Map<String, dynamic>? get survey => state['survey'] as Map<String, dynamic>?;
  int get surveyMaxRadius => (state['surveyMaxRadius'] as num?)?.toInt() ?? 100;

  String itemName(String key) => ServerText.term('items', key, (catalog['items']?[key]?['name'] as String?) ?? key);
  String opName(String key) => ServerText.term('operations', key, (catalog['operations']?[key]?['name'] as String?) ?? key);
  String plantName(String key) => ServerText.term('plants', key, (catalog['plants']?[key]?['name'] as String?) ?? key);

  /// What a survey of this radius costs (same formula as the server).
  int surveyTax(double radius) {
    final b = catalog['surveyBase'] as Map? ?? const {'radius': 100, 'tax': 5000, 'exponent': 0.9};
    final area = (radius / (b['radius'] as num)) * (radius / (b['radius'] as num));
    return ((b['tax'] as num) * math.pow(area, (b['exponent'] as num).toDouble()) / 100).round() * 100;
  }
}

/// A place someone asked to see on the map: GameScreen switches to the map tab, MapTab centres on it.
final ValueNotifier<LatLng?> mapFocus = ValueNotifier<LatLng?>(null);
void showOnMap(LatLng p) => mapFocus.value = p;

/// The Campus screen asks the map to pick the Campus's new place.
final ValueNotifier<bool> campusMoveAsked = ValueNotifier<bool>(false);

/// "45 days 3 h", "5 h 12 min", "3 min 20 s" (seconds only near the end).
String fmtDuration(double days) {
  if (days <= 0) return tr.durExpired;
  final totalMin = (days * 24 * 60).floor();
  final d = totalMin ~/ (24 * 60), h = (totalMin % (24 * 60)) ~/ 60, m = totalMin % 60;
  if (d > 0) return h > 0 ? tr.durDaysHours('$d', '$h') : tr.durDays('$d');
  if (h > 0) return tr.hMin('$h', '$m');
  final s = ((days * 86400) % 60).floor();
  return m > 0 ? tr.durMinSec('$m', '$s') : tr.durSec('$s');
}

/// Picture of an item or operation in app/assets/game.
String itemPicture(String item) => 'assets/game/items/$item.png';
String operationPicture(String op) => 'assets/game/operations/$op.png';
String plantPicture(String key) => 'assets/game/plants/$key.png';
/// The picture for a hex: its item, or for solar/wind farms the operation.
String itemPictureOrEnergy(String op, String item) => item == 'electricity' ? operationPicture(op) : itemPicture(item);
/// The Campus seen from above: exactly its 7-hex compound (75 m x 77.9 m), for the map.
String campusPicture(int level) => 'assets/game/campus/campus_${level.clamp(1, 50).toString().padLeft(2, '0')}.webp';   // owner 2026-11-13: WebP, about a tenth of the PNG size
