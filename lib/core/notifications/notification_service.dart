import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// Payload der Follow-up-Notification; führt beim Antippen zur History.
const followUpNotificationPayload = 'history';

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return PluginNotificationService();
});

abstract interface class NotificationService {
  Future<void> initialize({
    required void Function(String payload) onNotificationTap,
  });

  /// Payload, falls die App über einen Notification-Tap gestartet wurde.
  Future<String?> takeLaunchPayload();

  Future<bool> requestPermission();

  Future<void> scheduleFollowUpCheckin({
    required Duration delay,
    required String title,
    required String body,
  });

  Future<void> cancelFollowUpCheckin();
}

class PluginNotificationService implements NotificationService {
  PluginNotificationService([FlutterLocalNotificationsPlugin? plugin])
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  static const _followUpNotificationId = 1001;

  final FlutterLocalNotificationsPlugin _plugin;

  @override
  Future<void> initialize({
    required void Function(String payload) onNotificationTap,
  }) async {
    tz_data.initializeTimeZones();
    await _plugin.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      ),
      onDidReceiveNotificationResponse: (response) {
        final payload = response.payload;
        if (payload != null && payload.isNotEmpty) {
          onNotificationTap(payload);
        }
      },
    );
  }

  @override
  Future<String?> takeLaunchPayload() async {
    final details = await _plugin.getNotificationAppLaunchDetails();
    if (details?.didNotificationLaunchApp ?? false) {
      return details?.notificationResponse?.payload;
    }
    return null;
  }

  @override
  Future<bool> requestPermission() async {
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android == null) {
      return true;
    }
    return await android.requestNotificationsPermission() ?? false;
  }

  @override
  Future<void> scheduleFollowUpCheckin({
    required Duration delay,
    required String title,
    required String body,
  }) async {
    await cancelFollowUpCheckin();
    // Inexakte Planung reicht für den Check-in und braucht keine
    // SCHEDULE_EXACT_ALARM-Permission.
    await _plugin.zonedSchedule(
      _followUpNotificationId,
      title,
      body,
      tz.TZDateTime.now(tz.UTC).add(delay),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'follow_up_checkin',
          'Verlaufs-Check',
          channelDescription: 'Erinnerung an einen Verlaufs-Check',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      payload: followUpNotificationPayload,
    );
  }

  @override
  Future<void> cancelFollowUpCheckin() {
    return _plugin.cancel(_followUpNotificationId);
  }
}
