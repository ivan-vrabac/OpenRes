import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;

import 'api_service.dart';

/// Temporary field diagnostics (2026-11-15): short lines sent to the server so the picture preload and the
/// iPhone notification fetch can be seen on the owner's phones. They are stored as marked rows next to the
/// push tokens (platform '<os>-diag'). REMOVE when both work, and delete those rows on the server.
class Diag {
  static String? sid;
  static final _started = DateTime.now();
  static int memoryWarnings = 0;

  static Future<void> report(String text) async {
    final s = sid;
    if (s == null || kIsWeb) return;
    final up = DateTime.now().difference(_started).inSeconds;
    final line = 'diag|${DateTime.now().toUtc().toIso8601String()}|up ${up}s|$text';
    try {
      await ApiService.registerFcmToken(s, line.length > 600 ? line.substring(0, 600) : line,
          platform: '${Platform.isIOS ? 'ios' : 'android'}-diag');
    } catch (_) {
      // diagnostics never get in the way
    }
  }
}
