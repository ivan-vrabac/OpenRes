import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';

/// Game Center (owner 2026-11-12): the iPhone signs the player in to Game Center so OpenRes shows there.
/// Achievements come later. Android has no Game Center; there this does nothing.
class GameCenter {
  static const _ch = MethodChannel('openres/gamecenter');

  static bool get enabled => !kIsWeb && Platform.isIOS;

  /// The Game Center display name, or null when not signed in / not available.
  static Future<String?> signIn() async {
    if (!enabled) return null;
    try {
      final name = await _ch.invokeMethod<String>('authenticate').timeout(const Duration(seconds: 30));
      return (name == null || name.isEmpty) ? null : name;
    } catch (_) {
      return null;
    }
  }
}
