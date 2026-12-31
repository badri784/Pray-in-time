import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theming/app_palette.dart';

class NotificationAccessTexts extends StatelessWidget {
  const NotificationAccessTexts({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.onboardingNotificationTitle,
          textAlign: TextAlign.center,
          style: context.adaptiveFont(
            fontSize: 22.sp,
            fontWeight: FontWeight.w700,
            color: p.textPrimary,
          ),
        ),
        Gap(8.h),
        Text(
          l10n.onboardingNotificationSubtitle,
          textAlign: TextAlign.center,
          style: context.adaptiveFont(
            fontSize: 15.sp,
            fontWeight: FontWeight.w400,
            color: p.textSecondary,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
