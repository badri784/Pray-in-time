import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationHelper {
  static final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static bool _isInitialized = false;

  static NotificationDetails _buildAndroidDetails({
    required String channelId,
    required String channelName,
    required String channelDescription,
    required Importance importance,
    required Priority priority,
    required AndroidNotificationCategory category,
    String? soundName,
    AudioAttributesUsage? audioUsage,
  }) {
    final AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          channelId,
          channelName,
          channelDescription: channelDescription,
          importance: importance,
          priority: priority,
          playSound: true,
          sound: soundName != null
              ? RawResourceAndroidNotificationSound(soundName)
              : null,
          audioAttributesUsage: audioUsage ?? AudioAttributesUsage.notification,
          category: category,
          fullScreenIntent: false,
          visibility: NotificationVisibility.public,
          enableVibration: true,
          icon: '@drawable/ic_app_notification',
          color: const Color(0xFFFFAB00),
          autoCancel: true,
        );
    return NotificationDetails(android: androidDetails);
  }

  static NotificationDetails _buildAdhanDetails(bool isArabic) {
    return _buildAndroidDetails(
      channelId: 'adhan_alarm_channel_v2',
      channelName: isArabic ? 'إشعارات الأذان' : 'Adhan Notifications',
      channelDescription: isArabic
          ? 'قناة الأذان والتنبيهات لأوقات الصلاة'
          : 'Adhan and prayer time alerts channel',
      importance: Importance.max,
      priority: Priority.max,
      category: AndroidNotificationCategory.alarm,
      soundName: 'alarm',
      audioUsage: AudioAttributesUsage.alarm,
    );
  }

  static NotificationDetails _buildReminderDetails(bool isArabic) {
    return _buildAndroidDetails(
      channelId: 'prayer_reminder_channel_v2',
      channelName: isArabic ? 'تذكير قبل الصلاة' : 'Prayer Reminders',
      channelDescription: isArabic
          ? 'إشعارات التذكير قبل دخول وقت الصلاة'
          : 'Pre-prayer reminder notifications',
      importance: Importance.high,
      priority: Priority.high,
      category: AndroidNotificationCategory.reminder,
      soundName: 'prayer_reminder',
    );
  }

  static Future<bool> _isArabicSelected() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return (prefs.getString('app_locale') ?? 'en') == 'ar';
  }

  static Future<void> init() async {
    if (_isInitialized) return;
    tz.initializeTimeZones();

    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/launcher_icon');

    const InitializationSettings initializationSettings =
        InitializationSettings(android: initializationSettingsAndroid);

    await flutterLocalNotificationsPlugin.initialize(
      settings: initializationSettings,
    );
    _isInitialized = true;
  }

  static Future<void> requestPermission() async {
    final AndroidFlutterLocalNotificationsPlugin? androidPlugin =
        flutterLocalNotificationsPlugin
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();
    if (androidPlugin != null) {
      await androidPlugin.requestNotificationsPermission();
    }
  }

  static Future<void> _scheduleZoned({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledTime,
    required NotificationDetails details,
    required AndroidScheduleMode scheduleMode,
  }) async {
    await init();
    await flutterLocalNotificationsPlugin.cancel(id: id);

    final tz.TZDateTime tzScheduledDate = tz.TZDateTime.from(
      scheduledTime,
      tz.UTC,
    );

    await flutterLocalNotificationsPlugin.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: tzScheduledDate,
      notificationDetails: details,
      androidScheduleMode: scheduleMode,
    );
  }

  static Future<void> scheduleAdhanNotification({
    required int id,
    required String prayerName,
    required DateTime scheduledTime,
  }) async {
    final bool isArabic = await _isArabicSelected();
    await _scheduleZoned(
      id: id,
      title: isArabic
          ? 'حان وقت صلاة $prayerName'
          : "It's time for $prayerName prayer",
      body: isArabic ? 'حيّ على الصلاة 🕌' : 'Come to Prayer 🕌',
      scheduledTime: scheduledTime,
      details: _buildAdhanDetails(isArabic),
      scheduleMode: AndroidScheduleMode.alarmClock,
    );
  }

  static Future<void> scheduleReminderNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledTime,
    bool? isArabic,
  }) async {
    final bool resolvedArabic = isArabic ?? await _isArabicSelected();
    await _scheduleZoned(
      id: id,
      title: title,
      body: body,
      scheduledTime: scheduledTime,
      details: _buildReminderDetails(resolvedArabic),
      scheduleMode: AndroidScheduleMode.alarmClock,
    );
  }

  static Future<void> cancelNotification(int id) async {
    await flutterLocalNotificationsPlugin.cancel(id: id);
  }

  static Future<void> showAlarmNotification({String? prayerName}) async {
    await init();
    final bool isArabic = await _isArabicSelected();
    final String resolvedPrayer =
        prayerName ?? (isArabic ? 'الصلاة' : 'Prayer');

    await flutterLocalNotificationsPlugin.show(
      id: 0,
      title: isArabic
          ? 'حان وقت صلاة $resolvedPrayer'
          : "It's time for $resolvedPrayer prayer",
      body: isArabic ? 'حيّ على الصلاة 🕌' : 'Come to Prayer 🕌',
      notificationDetails: _buildAdhanDetails(isArabic),
    );
  }
}
