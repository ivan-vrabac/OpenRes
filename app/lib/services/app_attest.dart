import 'dart:io';

import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'game_api.dart';

/// App Attest (iPhone, owner 2026-11-14): once per phone, the app proves to the server that this is a genuine
/// copy of the app on a real iPhone. The key id is kept, so a phone attests only once. Android does nothing here
/// (Play Integrity covers it). Any failure is quiet: the sign-in never waits for it.
class AppAttest {
  static const _channel = MethodChannel('openres/app_attest');
  static const _prefKey = 'app_attest_key_id';

  /// The key this phone attested, or null (not an iPhone, or not attested yet).
  static Future<String?> keyId() async => (await SharedPreferences.getInstance()).getString(_prefKey);

  /// The device key's signature for one request's data (base64), or null when App Attest is not there.
  /// The server checks it with the key's counter, so a copied request can't be sent again (owner 2026-11-14).
  // One signature at a time: the phone's signing service refused overlapping requests, and those went out unsigned
  // (owner 2026-11-14). A failed signature is tried once more.
  static Future<void> _queue = Future<void>.value();

  static Future<String?> assertion(String keyId, String clientData) {
    final result = _queue.then((_) => _signOnce(keyId, clientData));
    _queue = result.then((_) {}, onError: (_) {});
    return result;
  }

  static Future<String?> _signOnce(String keyId, String clientData) async {
    if (!Platform.isIOS) return null;
    for (var attempt = 0; attempt < 2; attempt++) {
      try {
        final sig = await _channel.invokeMethod<String>('assert', {'keyId': keyId, 'clientData': clientData});
        if (sig != null) return sig;
      } catch (e) {
        // TEST (2026-11-14): the last error is kept on the phone for a check
        try {
          (await SharedPreferences.getInstance()).setString('attest_last_error', 'assert: $e');
        } catch (_) {}
      }
      await Future<void>.delayed(const Duration(milliseconds: 300));
    }
    return null;
  }

  static Future<void> attestOnce(String sid) async {
    if (!Platform.isIOS || sid.isEmpty) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getString(_prefKey) != null) return;                 // done on this phone already
      if (!(await _channel.invokeMethod<bool>('supported') ?? false)) return;
      final c = await GameApi.call('/api/v1/appattest/challenge', '');
      final challenge = c.data['challenge'] as String?;
      if (!c.ok || challenge == null) return;
      final r = await _channel.invokeMapMethod<String, dynamic>('attest', {'challenge': challenge});
      if (r == null) return;
      final res = await GameApi.call('/api/v1/appattest/attest', sid, {
        'challenge': challenge,
        'key_id': r['keyId'],
        'attestation': r['attestation'],
      });
      if (res.ok) await prefs.setString(_prefKey, r['keyId'] as String);
    } catch (_) {
      // quiet: the next start tries again
    }
  }
}
