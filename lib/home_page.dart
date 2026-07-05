import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:prayer_times_app/notification_service.dart';
import 'package:prayer_times_app/prayer_hero_card.dart';
import 'package:prayer_times_app/prayer_list.dart';
import 'package:prayer_times_app/prayer_times_provider.dart';
import 'dart:async';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage>
    with WidgetsBindingObserver {
  Timer? _timer;
  DateTime _lastFetchDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      setState(() {});
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      final now = DateTime.now();
      final dateChanged =
          now.day != _lastFetchDate.day ||
          now.month != _lastFetchDate.month ||
          now.year != _lastFetchDate.year;
      if (dateChanged) {
        ref.invalidate(prayerTimeProvider);
        _lastFetchDate = now;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final prayerTime = ref.watch(prayerTimeProvider);
    return Scaffold(
      body: SafeArea(
        child: prayerTime.when(
          data: (data) {
            final prayers = ['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];
            final timings = data['timings'] as Map<String, String>;
            final readableDate = data["date"] as String;
            final hijriDate = data['hijri'] as String;
            final nextPrayer = getNextPrayer(timings);
            final timeRemaining = getTimeRemaining(nextPrayer, timings);
            return Column(
              children: [
                // Hero Card
                PrayerHeroCard(
                  nextPrayer: nextPrayer,
                  timings: timings,
                  timeRemaining: timeRemaining,
                  readableDate: readableDate,
                  hijriDate: hijriDate,
                ),
                IconButton(
                  onPressed: () async {
                    await NotificationService.scheduleNotification(
                      id: 1,
                      title: "Schedule Test",
                      body: "This fired after 15 seconds",
                      scheduledTime: DateTime.now().add(Duration(seconds: 10)),
                    );

                    final pending =
                        await NotificationService.getPendingNotifications();
                    print("Pending notifications: ${pending.length}");
                    for (var n in pending) {
                      print("ID: ${n.id}, Title: ${n.title}");
                    }
                  },
                  icon: Icon(Icons.restore, color: Colors.red, size: 40),
                ),
                // Prayer List
                PrayerList(
                  prayers: prayers,
                  nextPrayer: nextPrayer,
                  timings: timings,
                ),
              ],
            );
          },
          error: ((err, stackTrace) => Center(
            child: Column(
              children: [
                Icon(Icons.error_outline, size: 48, color: Colors.grey),
                SizedBox(height: 12),
                Text(err.toString().replaceAll("Exception: ", "")),
                TextButton.icon(
                  onPressed: () {
                    ref.invalidate(prayerTimeProvider);
                  },
                  icon: Icon(Icons.restart_alt),
                  label: Text("Retry"),
                ),
              ],
            ),
          )),
          loading: () => Center(child: CircularProgressIndicator()),
        ),
      ),
    );
  }
}
