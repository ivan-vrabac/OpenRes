import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart' show MethodChannel;
import 'package:shared_preferences/shared_preferences.dart';

import '../branding.dart';
import 'api_service.dart';
import 'game_api.dart';
import 'notification_service.dart';
import 'storage_service.dart';

/// iPhone push (owner 2026-11-12). The server sends Firebase a "something new" for the iPhone, which shows a
/// generic alert. The app then fetches the notification from the inbox and shows it itself, so the game's
/// text never passes through Apple or Google. Android has its own service (PushService).
class IosPush {
  static bool get enabled => !kIsWeb && (Platform.isIOS || Platform.isAndroid) && Branding.firebaseApiKey.isNotEmpty;   // Android too (owner 2026-11-14)

  static bool _listening = false;
  static String? _sid;
  static const _apns = MethodChannel('openres/apns');   // iPhone: Apple's push token, kept by AppDelegate

  /// Diagnostic (build 0.7.4 test, 2026-11-15): each step of the push start shows a short phone
  /// notification, so the failing step can be read without a Mac. Remove when the push works.
  /// The step is also sent to the server (as a marked row next to the push tokens, platform 'ios-diag'),
  /// because the phone did not show the notifications of the first diagnostic build.
  static Future<void> _diag(String text) async {
    final sid = _sid;
    if (sid != null) {
      final line = 'diag|${DateTime.now().toUtc().toIso8601String()}|$text';
      await ApiService.registerFcmToken(sid, line.length > 500 ? line.substring(0, 500) : line, platform: 'ios-diag');
    }
    await NotificationService.showNow(9100 + text.hashCode.abs() % 50, 'OpenRes push check', text);
  }

  static Future<void> start(String sid) async {
    if (!enabled) return;
    _sid = sid;
    await _diag('0 push start');
    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp(
          options: const FirebaseOptions(
            apiKey: Branding.firebaseApiKey,
            appId: Branding.firebaseAppId,
            messagingSenderId: Branding.firebaseSenderId,
            projectId: Branding.firebaseProjectId,
            iosBundleId: Branding.appId,
          ),
        );
      }
      await _diag('0b Firebase ready');
      final fm = FirebaseMessaging.instance;
      final perm = await fm.requestPermission(alert: true, badge: true, sound: true);
      await _diag('1 permission: ${perm.authorizationStatus.name}');
      await fm.setForegroundNotificationPresentationOptions(alert: true, badge: true, sound: true)
          .timeout(const Duration(seconds: 5), onTimeout: () {});
      if (!_listening) {
        _listening = true;
        fm.onTokenRefresh.listen(_register);
        FirebaseMessaging.onMessage.listen((_) => fetch());
        FirebaseMessaging.onMessageOpenedApp.listen((_) => fetch());
      }
      await _diag('1b listening');
      // The Apple push token comes first; Firebase needs it before it can make the FCM token. The app's
      // native side keeps Apple's token and hands it to Firebase here (2026-11-15): the plugin does not
      // receive it by itself with this app's start-up.
      Map? native;
      String? apns;
      for (var i = 0; i < 15; i++) {
        if (Platform.isIOS) {
          try {
            native = await _apns.invokeMethod<Map>('sync').timeout(const Duration(seconds: 3));
          } catch (e) {
            native = {'channelError': '$e'};
          }
        }
        apns = await fm.getAPNSToken().timeout(const Duration(seconds: 3), onTimeout: () => null);
        if (apns != null) break;
        await Future.delayed(const Duration(seconds: 1));
      }
      await _diag('2 Apple token: ${apns == null ? "none" : "yes"}; native: $native');
      final token = await fm.getToken().timeout(const Duration(seconds: 30));
      await _diag('3 Firebase token: ${token == null ? "none" : "yes"}');
      if (token != null) await _register(token);
      await _diag('4 registered with the server');
      await fetch();
    } catch (e) {
      // push is never a reason for the game not to work
      await _diag('failed: $e');
    }
  }

  static Future<void> _register(String token) async {
    final sid = _sid;
    if (sid == null) return;
    // The server sends a visible alert to 'ios' tokens and a high-priority wake-up to 'android' ones.
    await ApiService.registerFcmToken(sid, token, platform: Platform.isIOS ? 'ios' : 'android');
  }

  /// The inbox since the last time: each new notification is shown on the phone. The first fetch only
  /// remembers where the inbox is, so an old backlog is not shown all at once (as on Android).
  static Future<void> fetch() => fetchWith(_sid);

  /// The same, for a given session (also used when a push arrives with the app closed).
  static Future<void> fetchWith(String? sid) async {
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
      // a failed fetch is tried again at the next start
}
  }
}

/// A push that arrives while the app is closed (Android): the phone fetches the inbox and shows the new notifications.
/// Runs without the game screen, so it starts what it needs itself (owner 2026-11-14).
@pragma('vm:entry-point')
Future<void> openResBackgroundMessage(RemoteMessage message) async {
  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: const FirebaseOptions(
          apiKey: Branding.firebaseApiKey,
          appId: Branding.firebaseAppId,
          messagingSenderId: Branding.firebaseSenderId,
          projectId: Branding.firebaseProjectId,
        ),
      );
    }
    await NotificationService.init();
    final sid = await StorageService.getSid();
    await IosPush.fetchWith(sid);
  } catch (_) {
    // quiet: the next start fetches the inbox
  }
}
