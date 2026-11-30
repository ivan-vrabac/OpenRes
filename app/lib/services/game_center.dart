import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';

/// Game Center (owner 2026-11-12): the iPhone signs the player in to Game Center so OpenRes shows there, and (owner
/// 2026-11-18) the achievements the server says are earned go to Game Center too. Android has no Game Center; there
/// this does nothing.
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

  /// Reports these achievements (ids like `campus_1`: the server's code for a star) as earned; answers how many
  /// were handed to Game Center. Game Center ignores the ones already earned. 0 when not signed in.
  static Future<int> report(List<String> ids) async {
    if (!enabled || ids.isEmpty) return 0;
    try {
      return await _ch.invokeMethod<int>('report', {'ids': ids}).timeout(const Duration(seconds: 30)) ?? 0;
    } catch (_) {
      return 0;
    }
  }
}
