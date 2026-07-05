import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notification =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Asia/Karachi'));
    const andriodSettings = AndroidInitializationSettings(
      "@mipmap/ic_launcher",
    );
    const settings = InitializationSettings(android: andriodSettings);
    await _notification.initialize(settings);
  }

  static Future<void> showTestNotification() async {
    const andriodDetails = AndroidNotificationDetails(
      "Test_Channel",
      "Test Channel",
      importance: Importance.max,
      priority: Priority.high,
    );
    const details = NotificationDetails(android: andriodDetails);
    await _notification.show(0, 'Test Title', "Test Body", details);
  }

  static Future<void> requestPermission() async {
    final andriodPlugin = _notification
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await andriodPlugin?.requestNotificationsPermission();
  }

  static Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledTime,
  }) async {
    final tzScheduledTime = tz.TZDateTime.from(scheduledTime, tz.local);

    print("Now: ${tz.TZDateTime.now(tz.local)}");
    print("Scheduled for: $tzScheduledTime");

    const andriodDetails = AndroidNotificationDetails(
      'prayer_channel',
      'Prayer Notifications',
      channelDescription: "Test reminders",
      importance: Importance.high,
      priority: Priority.high,
    );
    const details = NotificationDetails(android: andriodDetails);
    await _notification.zonedSchedule(
      id,
      title,
      body,
      tzScheduledTime,
      details,
      androidScheduleMode: AndroidScheduleMode.alarmClock,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  static Future<void> requestExactAlarmPermission() async {
    final andriodPlugin = _notification
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await andriodPlugin?.requestExactAlarmsPermission();
  }

  static Future<List<PendingNotificationRequest>>
  getPendingNotifications() async {
    return await _notification.pendingNotificationRequests();
  }
}
