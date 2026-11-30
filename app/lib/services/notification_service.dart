import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import '../branding.dart';
import '../l10n/app_global.dart';

/// The phone's notification channel (game alerts come from the server: systems/notify.py, fetched by
/// the background worker; the 1.2.3 mine and warehouse alerts the phone scheduled itself are gone).
class NotificationService {
  // A new channel id: Android keeps the importance of a channel that already exists on the phone.
  static const _channelId = 'openres_alerts';
  static final _androidChannel = AndroidNotificationChannel(
    _channelId,
    Branding.appName,
    description: tr.gameAlerts,
    importance: Importance.high,
  );

  static final _plugin = FlutterLocalNotificationsPlugin();
  static bool _initialized = false;

  static Future<void> init() async {
    if (_initialized) return;
    _initialized = true;
    tz.initializeTimeZones();
    const android = AndroidInitializationSettings('@drawable/ic_notification');
    // iOS: no permission question here (the game asks when it is time, like on Android)
    const ios = DarwinInitializationSettings(
        requestAlertPermission: false, requestBadgePermission: false, requestSoundPermission: false);
    await _plugin.initialize(settings: const InitializationSettings(android: android, iOS: ios));
    final androidImpl = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await androidImpl?.createNotificationChannel(_androidChannel);
  }

  /// Shows one game alert now (iPhone: fetched from the inbox when a push arrives; owner 2026-11-12).
  static Future<void> showNow(int id, String title, String body) async {
    try {
      await _plugin.show(id: id, title: title, body: body, notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(_channelId, 'OpenRes',
              importance: Importance.high, priority: Priority.high, icon: 'ic_notification'),
          iOS: DarwinNotificationDetails(presentAlert: true, presentBadge: true, presentSound: true)));
    } catch (_) {}
  }

  static Future<bool> requestPermission() async {
    final impl = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    return await impl?.requestNotificationsPermission() ?? false;
  }
}
