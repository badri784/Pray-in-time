import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';
import 'setting_widgets/alarm_and_notification_section.dart';
import 'setting_widgets/appbar_setting.dart';
import 'setting_widgets/language_section.dart';
import 'setting_widgets/location_section.dart';
import 'setting_widgets/support_and_info_section.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ThemeSwitchingArea(
      child: Scaffold(
        appBar: const AppBarSettings(),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(top: 8.h, left: 24.w, right: 24.w, bottom: 24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AlarmAndNofiticationSection(),
                Gap(18.h),
                const LocationSection(),
                Gap(18.h),
                const LanguageSection(),
                Gap(18.h),
                const SupportAndInfoSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
