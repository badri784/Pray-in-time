import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theming/app_palette.dart';
import '../../../../../core/utils/responsive_helper.dart';

class PrivacyShieldBanner extends StatelessWidget {
  const PrivacyShieldBanner({
    super.key,
    this.title,
    this.description,
  });

  final String? title;
  final String? description;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18.r),
      decoration: p.cardDecoration(
        radius: 16.r,
        borderColor: p.isDark
            ? p.emerald.withValues(alpha: 0.3)
            : p.cardBorder,
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              color: p.isDark
                  ? p.emerald.withValues(alpha: 0.15)
                  : p.iconContainerBg,
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Icon(
              Icons.verified_user_outlined,
              color: p.emerald,
              size: 26.clampSp(),
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title ?? l10n.privacyShieldTitle,
                  style: context.adaptiveFont(
                    color: p.textPrimary,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Gap(4),
                Text(
                  description ?? l10n.privacyShieldDesc,
                  style: context.adaptiveFont(
                    color: p.textSecondary,
                    fontSize: 12.sp,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
