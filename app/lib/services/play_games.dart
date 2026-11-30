import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';

import '../branding.dart';
import 'game_api.dart';
import 'game_center.dart';

/// Play Games sign-in: without a tap for a player who is signed in to Play Games. It ends in the same
/// Google ID token as the Sign in with Google button, so the company is the same either way.
class PlayGames {
  static const _ch = MethodChannel('openres/playgames');

  static bool get enabled => Branding.playGamesClientId.isNotEmpty;

  static Timer? _timer;
  static var _sent = const <String>{};
  static var _sentCenter = const <String>{};      // Game Center ids handed over (iPhone)

  /// While the game is open: the server records stars only when asked, so a balance reached and spent
  /// again still counts, and what is earned goes on to Play Games.
  static void start(String sid) {
    stop();
    // the first look 15 to 45 seconds after the game opens, not at the same moment as everything else the game asks
    // when it opens: with many players opening the game together (server restart) that was a burst (load test 2026-11-17)
    _timer = Timer(Duration(seconds: 15 + math.Random().nextInt(30)), () {
      _sync(sid);
      _timer = Timer.periodic(const Duration(minutes: 10), (_) => _sync(sid));
    });
  }

  static void stop() {
    _timer?.cancel();
    _timer = null;
    _sent = const {};
    _sentCenter = const {};
  }

  static Future<void> _sync(String sid) async {
    try {
      final r = await GameApi.call('/api/v1/achievements', sid, {'ach': 2});
      final earned = ((r.ok ? r.data['earned'] : null) as List?)?.cast<String>().toSet() ?? const <String>{};
      if (enabled && earned.isNotEmpty && earned.difference(_sent).isNotEmpty) {
        await _ch.invokeMethod<int>('unlock', {'names': earned.toList()});
        _sent = earned;
      }
      if (GameCenter.enabled && r.ok) {
        // iPhone: the same stars by id (`<key>_<tier>`, the server's own codes), the tiers are reached in order
        final ids = <String>{
          for (final a in r.list('achievements'))
            for (var i = 1; i <= ((a['stars'] as num?)?.toInt() ?? 0); i++) '${a['key']}_$i',
        };
        if (ids.isNotEmpty && ids.difference(_sentCenter).isNotEmpty && await GameCenter.report(ids.toList()) > 0) {
          _sentCenter = ids;
        }
      }
    } catch (_) {}                     // Play Games is a bonus: the game's own stars are already saved
  }

  /// A Google ID token, or null: not signed in to Play Games, or anything failed (the player still
  /// has the Google button). [ask]: the player tapped the button, so Play Games may show its sign-in.
  static Future<String?> idToken({bool ask = false}) async {
    if (!enabled) return null;
    try {
      final code = await _ch.invokeMethod<String>('code', {'client': Branding.playGamesClientId, 'ask': ask});
      if (code == null || code.isEmpty) return null;
      final r = await GameApi.call('/api/v1/auth/play_games', '', {'code': code, 'client_id': Branding.playGamesClientId});
      return r.ok ? r.data['id_token'] as String? : null;
    } catch (_) {
      return null;
    }
  }
}
