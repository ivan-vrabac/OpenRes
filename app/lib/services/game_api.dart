import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;
import '../constants.dart';
import '../l10n/server_text.dart';
import '../l10n/app_global.dart';
import 'app_attest.dart';
import 'storage_service.dart';

/// Result of a call to one of the newer system endpoints (`/api/v1/...`).
class ApiResult {
  final Map<String, dynamic> data;
  final String? code;
  final String? message;
  const ApiResult(this.data, {this.code, this.message});

  bool get ok => code == null;
  T? get<T>(String key) => data[key] as T?;
  List<Map<String, dynamic>> list(String key) =>
      (data[key] as List? ?? const []).cast<Map<String, dynamic>>();
}

/// Client for the server's game systems (social, market, quests, cargo, ...).
/// Every endpoint takes the session id and form fields and answers zlib-compressed JSON
/// `{err: 0, ...}` or `{err: 1, code, msg}`.
Map<String, dynamic> _decode(List<int> bytes) =>
    jsonDecode(utf8.decode(ZLibDecoder().convert(bytes))) as Map<String, dynamic>;

const _bigAnswer = 16 * 1024;          // zipped bytes

class GameApi {
  /// iPhone: adds the device key's signature of this request (owner 2026-11-14). Android and phones without a key
  /// send nothing extra. Used by every request, also the few that do not go through [call].
  static Future<void> signBody(String path, Map<String, String> body) async {
    final keyId = await AppAttest.keyId();
    if (keyId == null) return;
    final keys = body.keys.toList()..sort();
    final data = utf8.encode('$path\n${keys.map((k) => '$k=${body[k]}').join('&')}');
    final sig = await AppAttest.assertion(keyId, base64Url.encode(data));
    if (sig != null) {
      body['assertion'] = sig;
      body['assertion_key'] = keyId;
      body['assertion_digest'] = sha256.convert(data).toString();
    }
  }

  static Future<ApiResult> call(String path, String sid,
      [Map<String, Object?> params = const {}]) async {
    try {
      final body = <String, String>{'sid': sid};
      params.forEach((k, v) {
        if (v != null) body[k] = v.toString();
      });
      await signBody(path, body);
      final r = await http
          .post(Uri.parse('$kBaseUrl$path'), body: body)
          .timeout(const Duration(seconds: 20));
      if (r.statusCode != 200) {
        return ApiResult(const {}, code: 'http_${r.statusCode}', message: tr.serverError('${r.statusCode}'));
      }
      // a big answer (the map in a built-up city) is unpacked off the screen's thread, so the app never
      // freezes while it reads one (owner 2026-11-06)
      final bytes = r.bodyBytes;
      final m = bytes.length > _bigAnswer ? await Isolate.run(() => _decode(bytes)) : _decode(bytes);
      if ((m['err'] ?? 0) != 0) {
        final code = (m['code'] ?? 'error').toString();
        // the session is refused (signed out elsewhere, or the device key is not the one on the account): sign in again
        if (code == 'auth' || code == 'assertion') sessionRefused?.call();
        return ApiResult(m, code: code,
            message: ServerText.message(m, (m['msg'] ?? tr.couldNotDoThat).toString()));
      }
      // sliding session (owner 2026-11-14): the server sends a fresh session when the old one is due
      final fresh = m['sid'];
      if (fresh is String && fresh.isNotEmpty) {
        try {
          await StorageService.renewSid(fresh);
        } catch (_) {}
      }
      return ApiResult(m);
    } catch (_) {
      return ApiResult({}, code: 'network', message: tr.couldNotReachServer);
    }
  }

}
