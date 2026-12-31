// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Pray in Time';

  @override
  String get routeNotFound => 'Page not found. Please try again.';

  @override
  String get loading => 'Loading...';

  @override
  String get okButton => 'OK';

  @override
  String get comingSoon => 'Coming Soon...';

  @override
  String get retryAgain => 'Try Again';

  @override
  String get openLocationSettings => 'Location Settings';

  @override
  String get onboardingNotificationTitle => 'Never Miss A Prayer';

  @override
  String get onboardingNotificationSubtitle =>
      'Allow notifications to wake up your screen and\nhear the beautiful Adhan at prayer times';

  @override
  String get allowNotificationsButton => 'Allow Notifications';

  @override
  String notificationPermissionError(String error) {
    return 'Notification permission error: $error';
  }

  @override
  String get onboardingLocationTitle => 'Accurate Prayer Times';

  @override
  String get onboardingLocationSubtitle =>
      'Please allow location access to calculate exact\nprayer times for your city';

  @override
  String get enableLocationButton => 'Enable Location Access';

  @override
  String get detectedLocation => 'Detected Location';

  @override
  String get loadingPrayer => 'Loading prayer...';

  @override
  String get loadingPrayerTimes => 'Loading prayer times...';

  @override
  String get noPrayerTimesFound => 'No prayer times found';

  @override
  String nextPrayerLabel(String prayer) {
    return 'Next Prayer: $prayer';
  }

  @override
  String get prayerAt => 'Prayer at ';

  @override
  String get mandatoryAlarmActive => 'Mandatory Alarm Active';

  @override
  String get dailyPrayerSchedule => 'DAILY PRAYER SCHEDULE';

  @override
  String get comingUpNext => 'COMING UP NEXT';

  @override
  String get alarmsArmed => '.. Alarms Armed';

  @override
  String get prayerFajr => 'Fajr';

  @override
  String get prayerSunrise => 'Sunrise';

  @override
  String get prayerDhuhr => 'Dhuhr';

  @override
  String get prayerAsr => 'Asr';

  @override
  String get prayerMaghrib => 'Maghrib';

  @override
  String get prayerIsha => 'Isha';

  @override
  String get prayerGeneral => 'Prayer';

  @override
  String get adhanChannelName => 'Adhan Notifications';

  @override
  String get adhanChannelDesc => 'Adhan and prayer time alerts channel';

  @override
  String adhanNotificationTitle(String prayer) {
    return 'It\'s time for $prayer prayer';
  }

  @override
  String get adhanNotificationBody => 'Come to Prayer 🕌';

  @override
  String get errorLocationDisabled =>
      'Location services are disabled. Please turn on GPS.';

  @override
  String get errorLocationDenied =>
      'Location permission denied. Please grant location access.';

  @override
  String get errorLocationPermanentlyDenied =>
      'Location permission is permanently denied. Please enable it in device settings.';

  @override
  String get errorLoadCityName => 'Failed to detect city name.';

  @override
  String get errorLoadPrayerTimes =>
      'Failed to load prayer times. Please try again.';

  @override
  String get unknownLocation => 'Unknown Location';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get alarmAndNotificationSection => 'ALARM & NOTIFICATION';

  @override
  String get adhanSounds => 'Adhan Sounds';

  @override
  String get defaultOption => 'Default';

  @override
  String get restartPrayerTimeTitle => 'Refresh Prayer Times';

  @override
  String get restartPrayerTimeSubtitle =>
      'Tap to refresh location & reschedule alarms';

  @override
  String get prayerTimesRefreshed => 'Prayer times updated successfully';

  @override
  String get refreshingPrayerTimes => 'Updating prayer times & alarms...';

  @override
  String get changingLanguage => 'Updating language...';

  @override
  String get locationSection => 'LOCATION';

  @override
  String get currentLocation => 'Current Location';

  @override
  String get cityNotFound => 'City Not Found';

  @override
  String autoDetectSubtitle(String city) {
    return '$city,\nAuto Detect';
  }

  @override
  String get languageSection => 'LANGUAGE';

  @override
  String get languageTileTitle => 'App Language (English)';

  @override
  String get languageTileSubtitle => 'Switch to change language to Arabic';

  @override
  String get supportAndInfoSection => 'SUPPORT & INFO';

  @override
  String get contactUs => 'Contact Us';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get aboutAndRateUs => 'About & Rate Us';

  @override
  String get versionNumber => 'v1.2.0';

  @override
  String get developerName => 'Ahmed Salah';

  @override
  String get developerRole => 'Software Engineer • Pray in Time';

  @override
  String get developerBio =>
      'Have questions, feedback, or need help? Feel free to reach out anytime.';

  @override
  String get getInTouchSection => 'GET IN TOUCH';

  @override
  String get portfolioTitle => 'Portfolio';

  @override
  String get copyPortfolioTooltip => 'Copy Portfolio Link';

  @override
  String get openPortfolioTooltip => 'Open Portfolio';

  @override
  String get whatsappTitle => 'WhatsApp';

  @override
  String whatsappSubtitle(String phone) {
    return 'Chat on $phone';
  }

  @override
  String get chatAction => 'Chat';

  @override
  String get sendEmailTitle => 'Send an Email';

  @override
  String get copyEmailTooltip => 'Copy Email';

  @override
  String get composeTooltip => 'Compose';

  @override
  String get linkedinTitle => 'LinkedIn Profile';

  @override
  String get connectAction => 'Connect';

  @override
  String get sendQuickMessageSection => 'SEND A QUICK MESSAGE';

  @override
  String get subjectHint => 'Subject (e.g. Suggestion, Issue, Feedback)';

  @override
  String get messageHint => 'Type your message here...';

  @override
  String sendToEmail(String email) {
    return 'Send to $email';
  }

  @override
  String get contactReplyTime => 'We usually reply within 24 hours';

  @override
  String get couldNotLaunchAction =>
      'Could not launch action. Please try again.';

  @override
  String get whatsappDefaultMessage =>
      'Hi Ahmed,\nI\'m contacting you regarding the Pray in Time app.';

  @override
  String get emailDefaultSubject => 'Pray in Time Support & Feedback';

  @override
  String get emailFeedbackSubject => 'Pray in Time Feedback';

  @override
  String get portfolioLinkLabel => 'Portfolio link';

  @override
  String get emailAddressLabel => 'Email address';

  @override
  String copiedToClipboard(String label) {
    return '$label copied to clipboard';
  }

  @override
  String get privacyEmailSubject => 'Pray in Time - Privacy Inquiry';

  @override
  String get privacyShieldTitle => 'Your Privacy is Sacred';

  @override
  String get privacyShieldDesc =>
      'Pray in Time operates completely on-device without tracking, ads, or external data collection.';

  @override
  String get privacyBadgeOffline => 'Offline Ready';

  @override
  String get privacyBadgeNoAccounts => 'No Accounts';

  @override
  String get privacyBadgeZeroAds => 'Zero Ads';

  @override
  String get privacyOverviewTitle => 'Overview';

  @override
  String get privacyOverviewContent =>
      'Welcome to Pray in Time. Your privacy is of paramount importance to us. This Privacy Policy explains how our application handles your information. In short: Pray in Time is built on a privacy-first, on-device architecture. We do not operate external servers, and we never collect, sell, or share your personal data.';

  @override
  String get privacyLocationTitle => 'Location Data & City Detection';

  @override
  String get privacyLocationContent =>
      'To calculate accurate Islamic prayer times (Fajr, Sunrise, Dhuhr, Asr, Maghrib, and Isha) for your region, the application requests foreground access to your device\'s location.\n\n• On-Device Calculation: Your GPS coordinates are processed locally using astronomical algorithms and cached on your device for instant offline access.\n• City Name Display: Your device\'s built-in OS geocoder is used to display your city/region name in the app and save it locally.\n• No Background Location Tracking: Location is never tracked in the background or sent to our own servers.';

  @override
  String get privacyAlarmsTitle => 'Alarms & Foreground Adhan Audio';

  @override
  String get privacyAlarmsContent =>
      'Pray in Time schedules prayer alarms up to 14 days ahead directly on your device so you never miss a prayer—even when the app is closed.\n\n• Native Exact Alarms: Scheduled locally through Android AlarmManager (AlarmClock) with automatic restoration after device restarts.\n• Foreground Audio Service: When prayer time enters, a temporary foreground media service runs solely to play the full Adhan audio and display a \"Stop Adhan\" notification control, then stops automatically.\n• Zero Push Servers: No cloud push services or external servers are used to trigger alerts.';

  @override
  String get privacyStorageTitle => 'Preferences & Local Storage';

  @override
  String get privacyStorageContent =>
      'Data such as your onboarding status, app language, last detected coordinates, city name, scheduled local alarm times, calculation method, and juristic preferences are stored strictly on your device via SharedPreferences.\n\n• No user account or sign-up is required.\n• All locally stored data is permanently erased whenever you clear app data or uninstall the app.';

  @override
  String get privacyThirdPartyTitle => 'Third-Party Services & Tracking';

  @override
  String get privacyThirdPartyContent =>
      'Pray in Time does NOT include third-party analytics SDKs, advertising networks, or data brokers. We do not track your behavior, device identifiers, or usage habits.';

  @override
  String get permissionsUsedHeader => 'PERMISSIONS USED';

  @override
  String get permLocationTitle => 'Location (Foreground GPS)';

  @override
  String get permLocationDesc =>
      'Used to calculate prayer schedules locally and detect your city name.';

  @override
  String get permNotificationsTitle => 'Notifications';

  @override
  String get permNotificationsDesc =>
      'Alerts you when prayer time enters and provides the \"Stop Adhan\" button.';

  @override
  String get permExactAlarmsTitle => 'Exact Alarms';

  @override
  String get permExactAlarmsDesc =>
      'Triggers Adhan alarms accurately down to the second, even in Doze mode.';

  @override
  String get permForegroundMediaTitle =>
      'Foreground Media Playback & Wake Lock';

  @override
  String get permForegroundMediaDesc =>
      'Plays the full Adhan audio reliably when the screen is locked or the app is closed.';

  @override
  String get permBootTitle => 'Boot Completed';

  @override
  String get permBootDesc =>
      'Automatically restores your scheduled local prayer alarms after a phone restart.';

  @override
  String get privacyQuestionsTitle => 'Have Questions About Privacy?';

  @override
  String get privacyQuestionsDesc =>
      'If you have any questions or suggestions regarding this privacy policy, we are glad to assist.';

  @override
  String privacyEmailButton(String email) {
    return 'Email: $email';
  }

  @override
  String get privacyFooterVersion => 'Pray in Time • Version 1.2.0';

  @override
  String get privacyLastUpdated => 'Last Updated: December 2026';

  @override
  String get aboutHeroTagline =>
      'Your faithful companion for accurate prayer times & full Adhan alerts — built with privacy and simplicity.';

  @override
  String get rateUsCardTitle => 'Enjoying Pray in Time?';

  @override
  String get rateUsCardSubtitle =>
      'Your 5-star review on APKPure helps other Muslims discover the app and motivates us to keep improving!';

  @override
  String get rateOnApkpureButton => 'Write a Review on APKPure';

  @override
  String get shareAndUpdatesHeader => 'SHARE & UPDATES';

  @override
  String get shareAppTitle => 'Share App (Sadaqah Jariyah)';

  @override
  String get shareAppSubtitle =>
      'Send download link to family & friends via WhatsApp';

  @override
  String get shareAction => 'Share';

  @override
  String get copyAppLinkTitle => 'Copy Download Link';

  @override
  String get copyAppLinkSubtitle => 'apkpure.com/pray-in-time';

  @override
  String get appLinkLabel => 'Download link';

  @override
  String get checkUpdatesTitle => 'Check for Updates';

  @override
  String get checkUpdatesSubtitle => 'Download the latest release from APKPure';

  @override
  String get openStoreAction => 'Open';

  @override
  String shareWhatsappMessage(String url) {
    return '🕌 Pray in Time (صلاتي في وقتها)\nAccurate prayer times & full Adhan alarm even when the app is closed!\n\nDownload from APKPure:\n$url';
  }

  @override
  String get aboutCalculationHeader => 'PRAYER CALCULATION & FEATURES';

  @override
  String get calcMethodTitle => 'Calculation Method';

  @override
  String get calcMethodDesc =>
      'Egyptian General Authority of Survey • Shafi\'i Madhab';

  @override
  String get alarmEngineTitle => '14-Day Native Adhan Engine';

  @override
  String get alarmEngineDesc =>
      'Works offline in the background & restores alarms after phone restart';

  @override
  String get aboutFooterText => 'Made with ❤️ for Muslims everywhere';

  @override
  String get chooseAdhanSound => 'Choose Adhan Sound';

  @override
  String get chooseAdhanSoundHint =>
      'Tap a muezzin to select, or press play to preview';

  @override
  String get adhanSoundDefault => 'Adhan by Sheikh Mishary Alafasy';

  @override
  String get adhanSoundDefaultSubtitle => 'Sheikh Mishary Alafasy';

  @override
  String get adhanSoundGazy => 'Sheikh Mohamed Gazy';

  @override
  String get adhanSoundGazySubtitle => 'Calm reverent Adhan';

  @override
  String get adhanSoundQatami => 'Sheikh Nasser Al-Qatami';

  @override
  String get adhanSoundQatamiSubtitle => 'Melodious soulful Adhan';

  @override
  String get adhanSoundNaqshbandi => 'Sheikh Sayed Al-Naqshbandi';

  @override
  String get adhanSoundNaqshbandiSubtitle => 'Classic serene Adhan';

  @override
  String adhanSoundSaved(String name) {
    return 'Adhan sound set to $name';
  }

  @override
  String get saveButton => 'Save';

  @override
  String get backButton => 'Back';

  @override
  String get updateAvailableTitle => 'New Update Available';

  @override
  String updateVersionBadge(String version) {
    return 'Version $version';
  }

  @override
  String get updateWhatsNew => 'What\'s New:';

  @override
  String get updateNowButton => 'Update Now';

  @override
  String get updateLaterButton => 'Later';

  @override
  String get appearanceSection => 'APPEARANCE';

  @override
  String get themeTileTitleLight => 'Light Mode';

  @override
  String get themeTileTitleDark => 'Dark Mode';

  @override
  String get themeTileSubtitleToDark => 'Switch to Dark Mode';

  @override
  String get themeTileSubtitleToLight => 'Switch to Light Mode';

  @override
  String get prayerRemindersTitle => 'Pre-Prayer Reminders';

  @override
  String get prayerRemindersSubtitle =>
      '15 min before prayers, 30 & 15 min before Fajr';

  @override
  String get prayerRemindersEnabled => 'Pre-prayer reminders enabled';

  @override
  String get prayerRemindersDisabled => 'Pre-prayer reminders disabled';

  @override
  String get whatsNewTitle => 'What\'s New in This Update';

  @override
  String get whatsNewSubtitle => 'New features & improvements ready for you';

  @override
  String get whatsNewGotIt => 'Got it';

  @override
  String get whatsNewLightModeTitle => 'Light & Dark Themes';

  @override
  String get whatsNewLightModeDesc =>
      'Switch anytime between Light and Dark mode from Settings.';

  @override
  String get whatsNewWidgetsTitle => 'Home Screen Widgets (4×2 & 2×2)';

  @override
  String get whatsNewWidgetsDesc =>
      'Add the prayer widget to your home screen for a live countdown.';

  @override
  String get whatsNewRemindersTitle => 'Pre-Prayer Reminders';

  @override
  String get whatsNewRemindersDesc =>
      'Gentle sound alert 15 min before prayers, and 30 & 15 min before Fajr.';

  @override
  String get whatsNewVolumeStopTitle => 'Silence Adhan with Volume Keys';

  @override
  String get whatsNewVolumeStopDesc =>
      'Press Volume Up or Down while Adhan plays to stop it immediately.';
}
