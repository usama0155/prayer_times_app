import 'package:awesome_notifications/awesome_notifications.dart';

class NotificationService {
  static const Map<String, int> _prayerIds = {
    'Fajr': 101,
    'Dhuhr': 102,
    'Asr': 103,
    'Maghrib': 104,
    'Isha': 105,
  };

  static Future<void> init() async {
    AwesomeNotifications().initialize(null, [
      NotificationChannel(
        channelKey: 'prayer_channel',
        channelName: 'Prayer Notifications',
        channelDescription: 'Reminders for prayer times',
        importance: NotificationImportance.High,
      ),
    ]);
  }

  static Future<void> requestPermission() async {
    final isAllowed = await AwesomeNotifications().isNotificationAllowed();
    print("Notification allowed: $isAllowed");
    if (!isAllowed) {
      await AwesomeNotifications().requestPermissionToSendNotifications();
    }
  }

  static Future<void> requestExactAlarmPermission() async {
    final allowed = await AwesomeNotifications()
        .requestPermissionToSendNotifications(
          permissions: [NotificationPermission.PreciseAlarms],
        );
    print("Preciese alarm permissions: $allowed");
  }

  static Future<void> scheduleAllPrayers(Map<String, String> timings) async {
    for (final id in _prayerIds.values) {
      await AwesomeNotifications().cancel(id);
    }
    final now = DateTime.now();
    final timeZone = await AwesomeNotifications().getLocalTimeZoneIdentifier();

    for (final entry in _prayerIds.entries) {
      final prayerName = entry.key;
      final id = entry.value;
      final timeString = timings[prayerName];
      if (timeString == null) continue;

      final parts = timeString.split(':');
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);

      await AwesomeNotifications().createNotification(
        content: NotificationContent(
          id: id,
          channelKey: 'prayer_channel',
          title: '$prayerName time',
          body: "It's time for $prayerName prayer",
          wakeUpScreen: true,
          category: NotificationCategory.Alarm,
        ),
        schedule: NotificationCalendar(
          year: now.year,
          month: now.month,
          day: now.day,
          hour: hour,
          minute: minute,
          second: 0,
          millisecond: 0,
          timeZone: timeZone,
          preciseAlarm: true,
          allowWhileIdle: true,
        ),
      );
    }
  }
}
