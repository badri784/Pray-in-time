import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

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
      height: min(250.h, 300),
      width: double.infinity,
      decoration: context.palette.heroDecoration(radius: 16.r),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Spacer(),
          NextPrayerWidget(nextPrayer: nextPrayer),
          const Spacer(),
          TimerForNextPrayer(nextPrayerTime: nextPrayerTime),
          const Spacer(),
          PrayerAtTime(
            nextPrayerTimes: nextPrayerTime!,
            nextPrayer: nextPrayer,
          ),
          const Spacer(),
          const AlarmActive(),
          const Spacer(),
        ],
      ),
    );
  }
}
