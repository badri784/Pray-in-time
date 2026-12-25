import 'package:adhan/adhan.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/services/native_adhan_service.dart';
import 'notification_helper.dart';

const int kDaysToSchedule = 14;
const String kPrayerRemindersPrefKey = 'prayer_reminders_enabled';

const Map<int, String> prayerNamesAr = {
  0: 'الفجر',
  2: 'الظهر',
  3: 'العصر',
  4: 'المغرب',
  5: 'العشاء',
};

const Map<int, String> prayerNamesEn = {
  0: 'Fajr',
  2: 'Dhuhr',
  3: 'Asr',
  4: 'Maghrib',
  5: 'Isha',
};

CalculationParameters buildPrayerParams() {
  final CalculationParameters params = CalculationMethod.egyptian
      .getParameters();
  params.madhab = Madhab.shafi;
  return params;
}

Future<bool> loadPrayerRemindersEnabled() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getBool(kPrayerRemindersPrefKey) ?? true;
}

Future<void> setPrayerRemindersEnabled(bool enabled) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setBool(kPrayerRemindersPrefKey, enabled);

  if (!enabled) {
    await NotificationHelper.init();
    await NotificationHelper.flutterLocalNotificationsPlugin.cancelAll();
    return;
  }

  final double? savedLat = prefs.getDouble('saved_lat');
  final double? savedLng = prefs.getDouble('saved_lng');
  if (savedLat != null && savedLng != null) {
    await schedulePrayerAlarms(Coordinates(savedLat, savedLng));
  }
}

Future<void> schedulePrayerAlarms(
  Coordinates coordinates, {
  String? languageCode,
}) async {
  await NotificationHelper.init();
  await NotificationHelper.flutterLocalNotificationsPlugin.cancelAll();

  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final String resolvedLang =
      languageCode ?? prefs.getString('app_locale') ?? 'en';
  final bool isArabic = resolvedLang == 'ar';
  final bool remindersEnabled = prefs.getBool(kPrayerRemindersPrefKey) ?? true;
  final Map<int, String> names = isArabic ? prayerNamesAr : prayerNamesEn;

  final DateTime now = DateTime.now();
  final CalculationParameters params = buildPrayerParams();

  for (int day = 0; day < kDaysToSchedule; day++) {
    final DateTime targetDate = DateTime(now.year, now.month, now.day + day);
    final DateComponents dateComponents = DateComponents.from(targetDate);
    final PrayerTimes dailyPrayers = PrayerTimes(
      coordinates,
      dateComponents,
      params,
    );

    final Map<int, DateTime> prayers = <int, DateTime>{
      0: dailyPrayers.fajr,
      2: dailyPrayers.dhuhr,
      3: dailyPrayers.asr,
      4: dailyPrayers.maghrib,
      5: dailyPrayers.isha,
    };

    for (final entry in prayers.entries) {
      final int prayerKey = entry.key;
      final DateTime time = entry.value;
      final int alarmId = day * 10 + prayerKey;
      final String prayerName = names[prayerKey]!;

      if (time.isAfter(now)) {
        await NativeAdhanService.scheduleAdhan(
          id: alarmId,
          prayerName: prayerName,
          scheduledTime: time,
        );
      } else {
        await NativeAdhanService.cancelAdhan(alarmId);
      }

      if (remindersEnabled) {
        await _schedulePrePrayerReminder(
          id: 1000 + alarmId,
          prayerName: prayerName,
          prayerTime: time,
          minutesBefore: 15,
          now: now,
          isArabic: isArabic,
        );
      }
    }

    if (remindersEnabled) {
      await _schedulePrePrayerReminder(
        id: 2000 + day,
        prayerName: names[0]!,
        prayerTime: dailyPrayers.fajr,
        minutesBefore: 30,
        now: now,
        isArabic: isArabic,
      );
    }
  }
}

Future<void> _schedulePrePrayerReminder({
  required int id,
  required String prayerName,
  required DateTime prayerTime,
  required int minutesBefore,
  required DateTime now,
  required bool isArabic,
}) async {
  final DateTime reminderTime = prayerTime.subtract(
    Duration(minutes: minutesBefore),
  );
  if (!reminderTime.isAfter(now)) return;

  await NotificationHelper.scheduleReminderNotification(
    id: id,
    title: isArabic
        ? 'اقتربت صلاة $prayerName'
        : '$prayerName Prayer Reminder',
    body: isArabic
        ? 'باقي $minutesBefore دقيقة على أذان $prayerName'
        : '$minutesBefore minutes remaining until $prayerName Adhan',
    scheduledTime: reminderTime,
    isArabic: isArabic,
  );
}
