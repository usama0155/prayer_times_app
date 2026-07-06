# Prayer Times App

A Flutter app that shows accurate daily prayer times based on your live GPS location, with a real-time countdown to the next prayer and scheduled notifications for each prayer.

## Features

- 📍 Automatic location detection via GPS
- 🕌 Live prayer times fetched from the Aladhan API
- ⏱️ Real-time countdown to the next prayer (updates every second)
- 🔔 Scheduled notifications for all 5 daily prayers — heads-up alerts with lock-screen wake
- 📅 Gregorian + Hijri date display
- 🎨 Clean, minimal UI with highlighted "next prayer" indicator
- 🛡️ Graceful error handling for denied permissions, disabled GPS, and network failures — each with a clear message and retry button
- 🔄 Auto-refreshes prayer times and notification schedule when the app resumes after midnight

## Tech Stack

- **Flutter** & **Dart**
- **Riverpod** (with code generation) — state management via `AsyncNotifier`
- **Geolocator** — GPS location access
- **HTTP** — API integration with Aladhan Prayer Times API
- **awesome_notifications** — scheduled, timezone-aware prayer notifications with exact alarm support

## Screenshots

| Home Screen | Location Error | Network Error |
|---|---|---|
| ![Home](screenshots/home.jpeg) | ![Location Error](screenshots/error_location.jpeg) | ![Network Error](screenshots/error_network.jpeg) |

## Architecture

- `prayer_times_provider.dart` — handles GPS fetch, API call, and prayer time calculation logic (next prayer, countdown), and triggers notification scheduling
- `notification_service.dart` — manages notification channel setup, permissions, and scheduling all 5 daily prayer notifications via `NotificationCalendar`
- `prayer_hero_card.dart` — displays the next prayer and live countdown
- `prayer_list.dart` — displays all 5 daily prayers with highlighting
- `home_page.dart` — composes the above widgets, manages app lifecycle for midnight refresh

## Known Limitations

Notification scheduling is tied to the app being opened at least once per day — each time prayer times are fetched, that day's 5 notifications are scheduled fresh. If the app isn't opened for multiple consecutive days, notifications will go stale since there's no background process currently re-fetching times independently. A server-driven push notification system (Firebase Cloud Messaging) is planned for a future version to remove this dependency entirely.

Initially built with `flutter_local_notifications`, which hit an unresolved `AlarmManager` scheduling issue reproducible on both emulator and physical device (Pixel 7), matching several open reports in that package's repo. Migrated to `awesome_notifications`, which resolved scheduling reliability.

## Roadmap

- [ ] Firebase Cloud Messaging for server-driven notifications (removes daily app-open dependency)
- [ ] Qibla direction compass
- [ ] Manual city search (in addition to GPS)
- [ ] Hive-based caching for instant load + background refresh

## Getting Started

```bash
git clone https://github.com/usama0155/prayer_times_app.git
cd prayer_times_app
flutter pub get
dart run build_runner build
flutter run
```