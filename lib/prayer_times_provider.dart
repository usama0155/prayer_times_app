import 'dart:convert';
import 'package:prayer_times_app/notification_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

part 'prayer_times_provider.g.dart';

@riverpod
class PrayerTime extends _$PrayerTime {
  @override
  Future<Map<String, dynamic>> build() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception("Please turn on location services");
    }
    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw Exception(
        "LOocation permission denied. Please Enable it in settings",
      );
    }
    Position position = await Geolocator.getCurrentPosition();
    final now = DateTime.now();
    final date =
        '${now.day.toString().padLeft(2, '0')}-${now.month.toString().padLeft(2, '0')}-${now.year}';
    var url = Uri.parse(
      'https://api.aladhan.com/v1/timings/$date?latitude=${position.latitude}&longitude=${position.longitude}&method=1',
    );
    var response = await http.get(url);
    final data = jsonDecode(response.body);
    final timings = data['data']['timings'] as Map<String, dynamic>;
    final hijri = data['data']['date']['hijri'];
    final readableDate = data['data']['date']['readable'];
    final hijriDate =
        "${hijri['day']} ${hijri['month']['en']} ${hijri['year']}";
    final timingsMap = timings.map(
      ((key, value) => MapEntry(key, value.toString())),
    );
    await NotificationService.scheduleAllPrayers(timingsMap);
    return {'timings': timingsMap, 'date': readableDate, 'hijri': hijriDate};
  }
}

String getNextPrayer(Map<String, String> timings) {
  final prayers = ["Fajr", "Dhuhr", "Asr", "Maghrib", "Isha"];
  final now = DateTime.now();
  for (String prayer in prayers) {
    final timeString = timings[prayer];
    final parts = timeString!.split(':');
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);

    if (hour > now.hour || (hour == now.hour && minute > now.minute)) {
      return prayer;
    }
  }
  return "Fajr";
}

String getTimeRemaining(String nextPrayer, Map<String, String> timings) {
  final time = timings[nextPrayer];
  final parts = time!.split(':');
  final hour = int.parse(parts[0]);
  final minutes = int.parse(parts[1]);
  final totalMinutes = hour * 60 + minutes;
  final now = DateTime.now();
  final nowTotalMinutes = now.hour * 60 + now.minute;

  final remaining = totalMinutes - nowTotalMinutes;
  var remainingSeconds = remaining * 60 - now.second;
  if (remainingSeconds < 0) {
    remainingSeconds += 24 * 3600;
  }

  final hourRemaining = remainingSeconds ~/ 3600;
  final minuteRemaining = (remainingSeconds % 3600) ~/ 60;
  final secondRemaining = remainingSeconds % 60;

  return "${hourRemaining}h ${minuteRemaining}m ${secondRemaining}s";
}
