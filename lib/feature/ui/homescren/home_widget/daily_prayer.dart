import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theming/app_palette.dart';

class DailyPrayerSchedule extends StatelessWidget {
  const DailyPrayerSchedule({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Row(
      children: [
        Icon(
          Icons.hotel_class_sharp,
          color: p.gold,
        ),
        SizedBox(width: 8.w),
        Text(
          context.l10n.dailyPrayerSchedule,
          style: TextStyle(
            color: p.textMuted,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
