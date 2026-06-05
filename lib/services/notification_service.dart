import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;

const _kNotificationDetails = NotificationDetails(
  android: AndroidNotificationDetails(
    'flowcare_channel',
    'Rappels cycle',
    channelDescription: 'Notifications de rappel du cycle menstruel',
    importance: Importance.high,
    priority: Priority.high,
  ),
);

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();
  static bool _initialized = false;

  static Future<void> init() async {
    if (_initialized) return;
    tz.initializeTimeZones();
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android);
    await _plugin.initialize(settings);
    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
    _initialized = true;
  }

  static Future<void> schedule({
    required DateTime? nextPeriodDate,
    required int daysBefore,
    required int hour,
    required int minute,
    required bool enabled,
    required bool discretMode,
  }) async {
    await _plugin.cancelAll();
    if (!enabled || nextPeriodDate == null) return;

    final notifDay = nextPeriodDate.subtract(Duration(days: daysBefore));
    final scheduled = tz.TZDateTime(
      tz.local,
      notifDay.year,
      notifDay.month,
      notifDay.day,
      hour,
      minute,
    );

    if (scheduled.isBefore(tz.TZDateTime.now(tz.local))) return;

    final title = discretMode ? 'Rappel' : 'Tes règles arrivent bientôt 💗';
    final body = discretMode
        ? '...'
        : 'Dans $daysBefore jour${daysBefore > 1 ? 's' : ''}. Prends soin de toi.';

    await _plugin.zonedSchedule(
      0,
      title,
      body,
      scheduled,
      _kNotificationDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  static Future<void> sendTest({required bool discretMode}) async {
    await _plugin.show(
      99,
      discretMode ? 'Rappel' : 'Tes règles arrivent bientôt 💗',
      discretMode ? '...' : 'Dans 3 jours. Prends soin de toi.',
      _kNotificationDetails,
    );
  }

  static Future<void> cancel() async => _plugin.cancelAll();
}