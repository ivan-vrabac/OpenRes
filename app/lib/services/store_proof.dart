import 'dart:io';

import 'package:flutter/foundation.dart' show debugPrint, kIsWeb;
import 'package:flutter/services.dart';

import '../branding.dart';
import 'game_api.dart';

/// Proof that this copy came from Google Play or the App Store (owner 2026-11-11). The server asks for it on
/// every sign-in and account link; a sideloaded copy gets nothing and cannot connect an account.
/// Android: a Play Integrity token bound to a nonce the server gave. iOS: the App Store's signed install record.
class StoreProof {
  static const _integrity = MethodChannel('openres/integrity');
  static const _store = MethodChannel('openres/store');

  /// The form fields to send with a sign-in: proof_platform, proof and (Android) proof_nonce.
  /// Empty when no proof can be made (a sideloaded or debug build); the server then refuses, as it should.
  static Future<Map<String, String>> fields() async {
    if (kIsWeb) return {};
    if (Platform.isIOS) {
      // always says "ios" (even when the proof is missing), so the server can tell an iPhone sign-in from an old
      // Android one; a StoreKit call that fails or takes too long leaves the proof out and the server refuses it
      // owner 2026-11-16: the reason goes along as proof_error, so the server log says why a proof was missing.
      // 60 s: asking the App Store for a fresh record can show Apple's own sign-in sheet.
      try {
        final jws = await _store.invokeMethod<String>('appTransaction').timeout(const Duration(seconds: 60));
        if (jws == null || jws.isEmpty) return {'proof_platform': 'ios', 'proof_error': 'empty answer'};
        return {'proof_platform': 'ios', 'proof': jws};
      } catch (e) {
        debugPrint('store proof (ios) not available: $e');
        final why = e is PlatformException ? '${e.code}: ${e.message}' : e.toString();
        return {'proof_platform': 'ios', 'proof_error': why.length > 300 ? why.substring(0, 300) : why};
      }
    }
    try {
      if (Platform.isAndroid && Branding.isPlay && Branding.cloudProjectNumber.isNotEmpty) {
        final n = await GameApi.call('/api/v1/auth/proof_nonce', '').timeout(const Duration(seconds: 8));
        if (!n.ok) return {};
        final nonce = n.data['nonce'] as String;
        final token = await _integrity.invokeMethod<String>(
            'token', {'project': Branding.cloudProjectNumber, 'hash': nonce}).timeout(const Duration(seconds: 20));
        if (token == null || token.isEmpty) return {};
        return {'proof_platform': 'android', 'proof': token, 'proof_nonce': nonce};
      }
    } catch (_) {
      // no proof: the server says what to do
    }
    return {};
  }
}
