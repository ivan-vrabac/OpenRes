import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../l10n/server_text.dart';
import 'game_api.dart';
import '../constants.dart';
import '../models/player.dart';
import '../l10n/app_global.dart';

class SignInResult {
  final String? hid;
  final String? sid;
  final bool created;
  final bool deletionCancelled;   // signing in cancelled a scheduled account deletion
  final String? error;
  const SignInResult({this.hid, this.sid, this.created = false, this.deletionCancelled = false, this.error});
}

class ApiService {
  /// Logs in with a company name and password (the app only uses this for the Google Play review account).
  /// Returns the server-signed session; on failure [SignInResult.error] is set.
  /// [register]: only for the tests against a dev server: true = create a new account,
  /// false = log in to an existing one.
  static Future<SignInResult> signIn(String companyName, String password,
      {bool register = false}) async {
    try {
      final r = await http.post(Uri.parse('$kBaseUrl/api/v1/auth/session'), body: {
        'name': companyName, 'password': password, 'mode': register ? 'register' : 'login',
      }).timeout(const Duration(seconds: 15));
      final m = jsonDecode(r.body) as Map<String, dynamic>;
      final sid = m['sid'] as String?;
      final hid = m['hID'] as String?;
      if (sid != null && hid != null) {
        return SignInResult(hid: hid, sid: sid, created: m['created'] == true,
          deletionCancelled: m['deletionCancelled'] == true);
      }
      return SignInResult(error: m['message'] as String? ?? tr.signInFailed);
    } catch (_) {
      return SignInResult(error: tr.couldNotReachServer);
    }
  }

  /// Returns null on success, otherwise a message for the user.
  /// Who is signed in (/api/v3/me; it also counts the day as played).
  static Future<Player?> getPlayerData(String sid) async {
    try {
      final body = {'sid': sid, 'lang': ServerText.code};   // the language for notifications (owner 2026-11-14)
      await GameApi.signBody('/api/v3/me', body);
      final r = await http.post(Uri.parse('$kBaseUrl/api/v3/me'),
          body: body).timeout(const Duration(seconds: 10));
      if (r.statusCode != 200) return null;
      final m = _zlibJson(r.bodyBytes);
      if (m == null || m['err'] != 0) return null;
      return Player.fromJson(m);
    } catch (_) { return null; }
  }

  // ── Mines ────────────────────────────────────────────────────────────────

  /// All of the player's mines (Mines tab).
  static Future<List<Hex>?> getMineList(String sid) async {
    try {
      // the company's hexes with their leases (0.2.3)
      final body = {'sid': sid, 'sort': 'value', 'limit': '10000'};
      await GameApi.signBody('/api/v3/hex/list', body);
      final r = await http.post(Uri.parse('$kBaseUrl/api/v3/hex/list'),
          body: body).timeout(const Duration(seconds: 30));
      final m = _zlibJson(r.bodyBytes);
      if (m == null || m['err'] != 0) return null;
      return [for (final j in m['hexes'] as List) Hex.fromJson(j as Map<String, dynamic>)];
    } catch (_) { return null; }
  }

  /// The player's own mines within [radiusM] metres of a point (map taps, HQ placement).
  // ── Log ────────────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>?> getLog(String sid, {int offset = 0, String type = ''}) async {
    try {
      final body = {'sid': sid, 'offset': offset.toString(), 'type': type};
      await GameApi.signBody('/api/game/log', body);
      final r = await http.post(Uri.parse('$kBaseUrl/api/game/log'), body: body)
          .timeout(const Duration(seconds: 10));
      final decoded = ZLibDecoder().convert(r.bodyBytes);
      return jsonDecode(utf8.decode(decoded)) as Map<String, dynamic>;
    } catch (_) { return null; }
  }

  static Future<void> registerFcmToken(String sid, String token, {String platform = 'android'}) async {
    try {
      await http.post(Uri.parse('$kBaseUrl/api/game/push/register'),
          // text=1 (2026-11-16): the Android app leaves showing to Android when a push carries its text
          body: {'sid': sid, 'token': token, 'platform': platform, if (platform == 'android') 'text': '1'})
          .timeout(const Duration(seconds: 10));
    } catch (_) {}
  }

  // ── Helpers ──────────────────────────────────────────────────────────────

  static Map<String, dynamic>? _zlibJson(List<int> bytes) {
    try {
      final decoded = ZLibDecoder().convert(bytes);
      return jsonDecode(utf8.decode(decoded)) as Map<String, dynamic>;
    } catch (_) { return null; }
  }
}
