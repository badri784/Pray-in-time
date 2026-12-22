import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theming/app_palette.dart';
import '../../../../core/utils/responsive_helper.dart';

class NextPrayerWidget extends StatelessWidget {
  const NextPrayerWidget({super.key, required this.nextPrayer});

  final String? nextPrayer;

  @override
  Widget build(BuildContext context) {
    final String prayerLabel = context.localizedPrayerName(nextPrayer);
    final p = context.palette;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.h),
      decoration: BoxDecoration(
        border: Border.all(
          color: p.accent.withValues(alpha: p.isDark ? 0.7 : 0.8),
          width: p.isDark ? 0.6 : 1.0,
        ),
        borderRadius: BorderRadius.circular(20.r),
        color: p.accent.withValues(alpha: 0.06),
      ),
      child: Text(
        context.l10n.nextPrayerLabel(prayerLabel),
        style: TextStyle(
          fontSize: 13.clampSp(),
          fontWeight: FontWeight.w600,
          color: p.accent,
        ),
      ),
    );
  }
}
