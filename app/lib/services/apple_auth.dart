import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import 'game_api.dart';
import 'store_proof.dart';
import '../l10n/app_global.dart';

/// Sign in with Apple (owner 2026-11-11): on iPhone and iPad only. The server checks Apple's token.
class AppleAuth {
  static bool get enabled => !kIsWeb && Platform.isIOS;

  /// Apple's sign-in sheet; null when the player cancels.
  static Future<String?> idToken() async {
    try {
      final c = await SignInWithApple.getAppleIDCredential(
        scopes: [AppleIDAuthorizationScopes.email, AppleIDAuthorizationScopes.fullName],
      );
      return c.identityToken;
    } on SignInWithAppleAuthorizationException catch (e) {
      if (e.code == AuthorizationErrorCode.canceled) return null;
      rethrow;
    }
  }

  /// The server's answer: {sid, hID, created, name}, or the code need_name for a new Apple account.
  /// A fresh store proof is sent with every call: the server uses each nonce once (a name prompt means a retry).
  static Future<ApiResult> signIn(String token, {String? name}) async {
    final proof = await StoreProof.fields();
    return GameApi.call('/api/v1/auth/apple', '', {
      'id_token': token,
      if (name != null) 'name': name,
      ...proof,
    });
  }

  static String errorText(Object e) => tr.appleSignInFailed;
}
