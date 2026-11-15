import 'dart:convert';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart' show MethodChannel;
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../branding.dart';
import '../constants.dart';
import 'api_service.dart';
import 'diag.dart';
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

  static Future<void> start(String sid) async {
    Diag.sid = sid;
    Diag.report('app start, push enabled $enabled');
    if (!enabled) return;
    _sid = sid;
    if (Platform.isIOS) {
      // a push arrived (AppDelegate tells us): fetch the notification itself from the inbox and show it
      _apns.setMethodCallHandler((call) async {
        if (call.method == 'push') {
          await Diag.report('push from native, app state ${call.arguments}');
          await fetch();
        }
        return null;
      });
    }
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
      final fm = FirebaseMessaging.instance;
      await fm.requestPermission(alert: true, badge: true, sound: true);
      await fm.setForegroundNotificationPresentationOptions(alert: true, badge: true, sound: true)
          .timeout(const Duration(seconds: 5), onTimeout: () {});
      if (!_listening) {
        _listening = true;
        fm.onTokenRefresh.listen(_register);
        FirebaseMessaging.onMessage.listen((_) => fetch());
        FirebaseMessaging.onMessageOpenedApp.listen((_) => fetch());
      }
      // The Apple push token comes first; Firebase needs it before it can make the FCM token. The app's
      // native side keeps Apple's token and hands it to Firebase here (2026-11-15): the plugin does not
      // receive it by itself with this app's start-up.
      if (Platform.isIOS) {
        for (var i = 0; i < 15; i++) {
          try {
            await _apns.invokeMethod<Map>('sync').timeout(const Duration(seconds: 3));
          } catch (_) {
            // an older native side without the channel: Firebase may still get the token by itself
          }
          final apns = await fm.getAPNSToken().timeout(const Duration(seconds: 3), onTimeout: () => null);
          if (apns != null) break;
          await Future.delayed(const Duration(seconds: 1));
        }
      }
      final token = await fm.getToken().timeout(const Duration(seconds: 30));
      if (token != null) await _register(token);
      await fetch();
    } catch (e) {
      // push is never a reason for the game not to work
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

  /// Back in the app (2026-11-15): the iPhone fetches what came while it was away. The push alert only says
  /// "You have a new notification"; before, the notification itself was fetched only at the next start.
  static Future<void> resumed() async {
    if (!kIsWeb && Platform.isIOS && _sid != null) {
      await Diag.report('resumed: fetching the inbox');
      await fetch();
    }
  }

  /// The same, for a given session (also used when a push arrives with the app closed).
  static Future<void> fetchWith(String? sid) async {
    // iPhone only: Android shows its notifications from its own native service (this fetch never worked there,
    // and working now it would show every notification twice)
    if (sid == null || !Platform.isIOS) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final after = prefs.getInt('ios_notify_after') ?? -1;
      // The inbox answers in plain JSON (2026-11-15). It was read with the game's own call, which expects the
      // packed answers of the other endpoints, so every fetch failed and the iPhone showed only the generic alert.
      final resp = await http.post(Uri.parse('$kBaseUrl/api/v1/notify/poll'),
          body: {'sid': sid, 'after': '$after', 'wait': '0'}).timeout(const Duration(seconds: 20));
      if (resp.statusCode != 200) {
        await Diag.report('fetch failed: http ${resp.statusCode}');
        return;
      }
      final data = jsonDecode(utf8.decode(resp.bodyBytes)) as Map<String, dynamic>;
      if ((data['err'] ?? 0) != 0) {
        await Diag.report('fetch failed: ${data['code']}');
        return;
      }
      final next = (data['next'] as num?)?.toInt() ?? after;
      final items = (data['items'] as List?) ?? const [];
      // the server put the notification's own words into the push (owner 2026-11-15): the iPhone has shown them
      // already, so they are not shown a second time and the push alerts stay
      final byPush = data['iosText'] == true;
      if (after >= 0 && !byPush) {
        for (final raw in items) {
          final it = raw as Map;
          final id = (it['id'] as num?)?.toInt() ?? 0;
          if (id <= after) continue;
          await NotificationService.showNow(id, (it['title'] ?? 'OpenRes').toString(), (it['body'] ?? '').toString());
        }
      }
      await Diag.report('fetch: after $after next $next items ${items.length} byPush $byPush');
      if (next > after) await prefs.setInt('ios_notify_after', next);
      if (Platform.isIOS && after >= 0 && !byPush) {
        // the generic push alerts have done their job: the notifications themselves are shown now
        try {
          await _apns.invokeMethod('clearPushAlerts');
        } catch (_) {
          // an older native side without it: the generic alert stays
        }
      }
    } catch (e) {
      // a failed fetch is tried again at the next start
      await Diag.report('fetch failed: $e');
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
