import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:shared_preferences/shared_preferences.dart';

import '../branding.dart';
import 'api_service.dart';
import 'game_api.dart';
import 'notification_service.dart';

/// iPhone push (owner 2026-11-12). The server sends Firebase a "something new" for the iPhone, which shows a
/// generic alert. The app then fetches the notification from the inbox and shows it itself, so the game's
/// text never passes through Apple or Google. Android has its own service (PushService).
class IosPush {
  static bool get enabled => !kIsWeb && Platform.isIOS && Branding.firebaseApiKey.isNotEmpty;

  static bool _listening = false;
  static String? _sid;

  static Future<void> start(String sid) async {
    if (!enabled) return;
    _sid = sid;
    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp(
          options: FirebaseOptions(
            apiKey: Branding.firebaseApiKey,
            appId: Branding.firebaseAppId,
            messagingSenderId: Branding.firebaseSenderId,
            projectId: Branding.firebaseProjectId,
            iosBundleId: Branding.appId,
          ),
        );
      }
      final fm = FirebaseMessaging.instance;
      await fm.requestPermission(alert: true, badge: true, sound: true);
      await fm.setForegroundNotificationPresentationOptions(alert: true, badge: true, sound: true);
      if (!_listening) {
        _listening = true;
        fm.onTokenRefresh.listen(_register);
        FirebaseMessaging.onMessage.listen((_) => fetch());
        FirebaseMessaging.onMessageOpenedApp.listen((_) => fetch());
      }
      // the Apple push token comes first; Firebase needs it before it can make the FCM token
      for (var i = 0; i < 15 && await fm.getAPNSToken() == null; i++) {
        await Future.delayed(const Duration(seconds: 1));
      }
      final token = await fm.getToken();
      print('OpenResPush token: ${token == null ? 'none' : 'got one'}');
      await _diag('token: ${token == null ? 'none' : 'ok'}');
      if (token != null) await _register(token);
      await fetch();
    } catch (e) {
      // push is never a reason for the game not to work; the reason goes to the console
      print('OpenResPush start failed: $e');
      await _diag('start: $e');
    }
  }

  /// Temporary diagnosis (2026-11-12): the outcome is stored on the server with platform "diag".
  static Future<void> _diag(String what) async {
    final sid = _sid;
    if (sid == null) return;
    try {
      await ApiService.registerFcmToken(sid, what.length > 200 ? what.substring(0, 200) : what, platform: 'diag');
    } catch (_) {}
  }

  static Future<void> _register(String token) async {
    final sid = _sid;
    if (sid == null) return;
    await ApiService.registerFcmToken(sid, token, platform: 'ios');
  }

  /// The inbox since the last time: each new notification is shown on the phone. The first fetch only
  /// remembers where the inbox is, so an old backlog is not shown all at once (as on Android).
  static Future<void> fetch() async {
    final sid = _sid;
    if (sid == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final after = prefs.getInt('ios_notify_after') ?? -1;
      final r = await GameApi.call('/api/v1/notify/poll', sid, {'after': '$after', 'wait': '0'});
      if (!r.ok) return;
      final next = (r.data['next'] as num?)?.toInt() ?? after;
      final items = (r.data['items'] as List?) ?? const [];
      if (after >= 0) {
        for (final raw in items) {
          final it = raw as Map;
          final id = (it['id'] as num?)?.toInt() ?? 0;
          if (id <= after) continue;
          await NotificationService.showNow(id, (it['title'] ?? 'OpenRes').toString(), (it['body'] ?? '').toString());
        }
      }
      if (next > after) await prefs.setInt('ios_notify_after', next);
    } catch (e) {
      print('OpenResPush fetch failed: $e');
    }
  }
}
