import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theming/app_palette.dart';
import '../../../../core/utils/responsive_helper.dart';

class AlarmActive extends StatelessWidget {
  const AlarmActive({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return Container(
      constraints: BoxConstraints(
        minWidth: min(200.w, 280),
        minHeight: 36.h,
      ),
      decoration: BoxDecoration(
        color: p.gold.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: p.gold.withValues(alpha: 0.5),
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications,
            size: 16.clampSp(),
            color: p.gold,
          ),
          const SizedBox(width: 8),
          Text(
            context.l10n.mandatoryAlarmActive,
            style: TextStyle(
              fontSize: 12.clampSp(),
              fontWeight: FontWeight.bold,
              color: p.isDark ? Colors.white : const Color(0xFF7A5912),
            ),
          ),
        ],
      ),
    );
  }
}
