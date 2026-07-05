# Prayer Times App

A Flutter app that shows accurate daily prayer times based on your live GPS location, with a real-time countdown to the next prayer.

## Features

- 📍 Automatic location detection via GPS
- 🕌 Live prayer times fetched from the Aladhan API
- ⏱️ Real-time countdown to the next prayer (updates every second)
- 📅 Gregorian + Hijri date display
- 🎨 Clean, minimal UI with highlighted "next prayer" indicator
- 🛡️ Graceful error handling for denied permissions, disabled GPS, and network failures — each with a clear message and retry button
- 🔄 Auto-refreshes prayer times when the app resumes after midnight

## Tech Stack

- **Flutter** & **Dart**
- **Riverpod** (with code generation) — state management via `AsyncNotifier`
- **Geolocator** — GPS location access
- **HTTP** — API integration with Aladhan Prayer Times API
- **flutter_local_notifications** + **timezone** — notification scheduling (see Known Issues)

## Screenshots

| Home Screen | Location Error | Network Error |
|---|---|---|
| ![Home](screenshots/home.jpeg) | ![Location Error](screenshots/error_location.jpeg) | ![Network Error](screenshots/error_network.jpeg) |

## Architecture

- `prayer_times_provider.dart` — handles GPS fetch, API call, and prayer time calculation logic (next prayer, countdown)
- `prayer_hero_card.dart` — displays the next prayer and live countdown
- `prayer_list.dart` — displays all 5 daily prayers with highlighting
- `home_page.dart` — composes the above widgets, manages app lifecycle for midnight refresh

## Known Issues

Notification scheduling is fully implemented (permissions, timezone-aware scheduling, exact alarm handling) but currently blocked by a suspected platform-level `AlarmManager` issue in the `flutter_local_notifications` package — confirmed via extensive testing across both emulator and physical device (Pixel 7), and matches multiple open, unresolved reports in the package's GitHub issues. Investigating further for a future update.

## Roadmap (v1.1)

- [ ] Qibla direction compass
- [ ] Manual city search (in addition to GPS)
- [ ] Hive-based caching for instant load + background refresh
- [ ] Working notification reminders

## Getting Started

```bash
git clone https://github.com/usama0155/prayer_times_app.git
cd prayer_times_app
flutter pub get
dart run build_runner build
flutter run
```
