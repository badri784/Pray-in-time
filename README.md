# 🕌 Pray in Time

A privacy-first Flutter prayer times & Adhan alarm app for Android. It calculates accurate prayer times from your location, schedules reliable 14-day native Adhan alarms that work even when the app is closed, and supports full Arabic/English localization with Light & Dark themes.

## ✨ Features

- **📍 Location-Based Prayer Times (Offline-Ready)** — Automatically detects your GPS coordinates via `geolocator` and calculates daily prayer times using [adhan](https://pub.dev/packages/adhan) (**Egyptian** calculation method, **Shafi** madhab), caching coordinates and city name locally for offline use.
- **🔊 14-Day Native Adhan Alarms** — Schedules exact Android `AlarmClock` alarms (`AlarmManager`) up to 14 days ahead with a foreground `MediaPlayer` service so the full Adhan plays reliably even when the app is closed, on the lock screen, or after device reboot.
- **🎚️ Stop Adhan with Volume Buttons** — Press **Volume Up** or **Volume Down** while the Adhan is playing to silence it immediately.
- **🎙️ Selectable Muezzin Voices** — Choose between 3 Adhan recitations (Sheikh Mishary Alafasy, Sheikh Mohamed Gazy, Sheikh Nasser Al-Qatami) with instant audio preview.
- **🔔 Pre-Prayer Reminders** — Optional local notification reminders **15 minutes before every prayer** and **30 & 15 minutes before Fajr** with a dedicated reminder voice sound, toggleable from Settings.
- **📱 Native Home Screen Widgets (`4×2` & `2×2`)** — Android `RemoteViews` home screen widgets displaying the next prayer, a live second-by-second countdown, and today's 5 prayers (`4×2`), automatically synced with the app's Light/Dark theme, Arabic/English language, and 14-day schedule.
- **🌙 Seasonal Dynamic App Icons** — Automatically switches the Android launcher icon for **Ramadan** and **Eid** (Eid al-Fitr & Eid al-Adha) based on the Hijri calendar using `dynamic_app_icon_flutter_plus`.
- **⏱️ Live Countdown & Hijri Date** — Second-by-second countdown to the next prayer alongside the current Hijri and Gregorian dates.
- **🌐 Bilingual (Arabic & English)** — Full RTL/LTR support with `intl` / `flutter_localizations`, rescheduling localized notification titles and updating widgets on language switch.
- **🌓 Light & Dark Themes** — Custom Material 3 `AppPalette` theme extension with persistent Light and Dark mode switching and circular reveal animation (`animated_theme_switcher`), plus rich toast feedback (`toastification`).
- **🔄 In-App Update Check, What's New & Store Integration** — Checks for new releases, shows a post-update `WhatsNewSheet` highlight for returning users, links to APKPure for reviews/updates, and includes built-in Contact Us (with Portfolio link) & Privacy Policy screens.

## 🛠️ Tech Stack

| Category | Technology |
|---|---|
| Framework | Flutter (Dart `^3.12.2`) |
| State Management | `flutter_bloc` (`PrayerTimeCubit`, `LocaleCubit`, `ThemeCubit`) |
| Prayer Calculations | [adhan](https://pub.dev/packages/adhan) |
| Native Android Alarms, Audio & Widgets | Kotlin (`AlarmManager`, Foreground `MediaPlayer` Service, `BroadcastReceiver`, `AppWidgetProvider` / `RemoteViews`) |
| Pre-Prayer Notifications | [flutter_local_notifications](https://pub.dev/packages/flutter_local_notifications), [timezone](https://pub.dev/packages/timezone) |
| Dynamic Launcher Icons | [dynamic_app_icon_flutter_plus](https://pub.dev/packages/dynamic_app_icon_flutter_plus) |
| Location & Geocoding | [geolocator](https://pub.dev/packages/geolocator), [geocoding](https://pub.dev/packages/geocoding) |
| Persistence | [shared_preferences](https://pub.dev/packages/shared_preferences) |
| Hijri Calendar | [hijri_date](https://pub.dev/packages/hijri_date) |
| Localization & Formatting | `intl`, `flutter_localizations` (`app_en.arb`, `app_ar.arb`) |
| Responsive UI | [flutter_screenutil_plus](https://pub.dev/packages/flutter_screenutil_plus), `gap` |
| Typography | [google_fonts](https://pub.dev/packages/google_fonts) (Space Grotesk & Cairo) |
| UI Effects, Toasts & Links | [animated_theme_switcher](https://pub.dev/packages/animated_theme_switcher), [toastification](https://pub.dev/packages/toastification), [shimmer_animation](https://pub.dev/packages/shimmer_animation), [loading_animation_widget](https://pub.dev/packages/loading_animation_widget), [url_launcher](https://pub.dev/packages/url_launcher) |

## 📁 Project Structure

```
lib/
├── main.dart                                  # App initialization, SharedPreferences & MultiBlocProvider
├── pray_in_time.dart                          # Root MaterialApp, ThemeProvider, locales & scroll behavior
├── alarm.dart                                 # 14-day Adhan & pre-prayer reminder scheduler
├── notification_helper.dart                   # Local notifications setup & custom reminder channels
├── simble_bloc_ob.dart                        # Bloc observer for debugging
│
├── core/
│   ├── helper/                                # AppToast, context extensions, font weights & URL launcher
│   ├── localization/                          # LocaleCubit & l10n BuildContext extension
│   ├── logic/                                 # PrayerTimeCubit & PrayerTimeState
│   ├── models/                                # AdhanSound catalog & persistence
│   ├── Route/                                 # AppRouter & route constants
│   ├── services/                              # NativeAdhanService, SeasonalIconService, UpdateCheckerService & WhatsNewService
│   ├── theming/                               # AppColors, AppPalette (ThemeExtension), AppTheme, ThemeCubit
│   └── utils/                                 # ResponsiveHelper & clamped scaling utilities
│
├── l10n/                                      # app_en.arb, app_ar.arb & generated localizations
│
└── feature/
    ├── ui/
    │   ├── onbording_screens/                 # Notification & location permission onboarding
    │   ├── homescren/                         # Main prayer dashboard, countdown & daily schedule
    │   └── setting_screen/                    # Settings, Adhan picker, Contact Us, Privacy Policy & About/Rate Us
    └── widget/                                # Loading, error, update dialogs & WhatsNewSheet

android/app/src/main/kotlin/com/example/pray_in_time/
├── MainActivity.kt                            # MethodChannel bridge, audio preview & volume-key stop handler
├── adhan/
│   ├── AdhanScheduler.kt                      # Exact AlarmClock scheduling & SharedPreferences persistence
│   ├── AdhanAlarmReceiver.kt                  # BroadcastReceiver waking device for Adhan playback & widget refresh
│   ├── AdhanBootReceiver.kt                   # Restores scheduled alarms & widgets after device reboot
│   └── AdhanPlaybackService.kt                # Foreground service playing selected Adhan audio
└── widget/
    ├── PrayerWidget2x2Provider.kt             # 2×2 Android home screen widget provider
    ├── PrayerWidget4x2Provider.kt             # 4×2 Android home screen widget provider
    └── PrayerWidgetRenderer.kt                # RemoteViews renderer synced with app theme, locale & schedule
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (with Dart SDK `^3.12.2`)
- Android Studio / VS Code with Flutter extension
- Android device or emulator with location & notification permissions enabled

### Installation

```bash
# Clone the repository
git clone https://github.com/badri784/Pray-in-time.git
cd Pray-in-time

# Install dependencies
flutter pub get

# (Optional) Regenerate localization files
flutter gen-l10n

# Run the app
flutter run
```

### Android Permissions

Declared in [`AndroidManifest.xml`](android/app/src/main/AndroidManifest.xml):

| Permission | Purpose |
|---|---|
| `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION` | Calculate accurate prayer times & detect city name |
| `POST_NOTIFICATIONS` | Display Adhan playback controls & pre-prayer reminders |
| `SCHEDULE_EXACT_ALARM`, `USE_EXACT_ALARM` | Trigger prayer alarms & reminders on exact times |
| `RECEIVE_BOOT_COMPLETED`, `WAKE_LOCK` | Restore alarms after reboot & wake device on prayer time |
| `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_MEDIA_PLAYBACK` | Play full Adhan audio reliably in the background |
| `INTERNET` | Reverse geocoding (city name) & in-app update check |

## 🎨 Design

The app uses a custom **Material 3** design system via `AppPalette` (`ThemeExtension`):
- **Dark Mode (Default)**: Deep navy background (`#020618`), slate cards (`#121829`), and warm gold accents (`#F5A623`).
- **Light Mode**: Warm off-white background (`#F7F5F1`), soft cream hero gradient (`#FFFDF8` → `#F3EEE3`), deep emerald (`#0E4128`), and muted gold (`#B8891F`).
- **Typography**: `Space Grotesk` for English and `Cairo` for Arabic via Google Fonts.

## 📄 License

This project is open source. Feel free to use and modify it.
