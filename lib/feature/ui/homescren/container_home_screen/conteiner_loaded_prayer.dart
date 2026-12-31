import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../../../core/theming/app_palette.dart';
import 'alarm_active.dart';
import 'next_prayer.dart';
import 'prayer_at.dart';
import 'timer_for_next_prayer.dart';

class ContainerLoadedPrayer extends StatelessWidget {
  const ContainerLoadedPrayer({
    super.key,
    required this.nextPrayer,
    required this.nextPrayerTime,
  });

  final String nextPrayer;
  final DateTime? nextPrayerTime;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: min(250.h, 300)),
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 12.w),
      decoration: context.palette.heroDecoration(radius: 16.r),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          NextPrayerWidget(nextPrayer: nextPrayer),
          Gap(12.h),
          TimerForNextPrayer(nextPrayerTime: nextPrayerTime),
          Gap(10.h),
          PrayerAtTime(
            nextPrayerTimes: nextPrayerTime,
            nextPrayer: nextPrayer,
          ),
          Gap(14.h),
          const AlarmActive(),
        ],
      ),
    );
  }
}
