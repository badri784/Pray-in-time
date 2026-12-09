import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theming/app_color.dart';
import '../../../../../core/utils/responsive_helper.dart';
import '../../privacy_policy_screen/privacy_policy_widget/privacy_highlights_row.dart';

class AboutHeroCard extends StatelessWidget {
  const AboutHeroCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final accentColor = Theme.of(context).colorScheme.secondary;

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(20.r),
          decoration: BoxDecoration(
            color: const Color(0xff121829),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: accentColor.withValues(alpha: 0.25),
              width: 1,
            ),
          ),
          child: Column(
            children: [
              Container(
                width: 64.w,
                height: 64.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primaryEmerald.withValues(alpha: 0.25),
                      accentColor.withValues(alpha: 0.25),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(
                    color: accentColor.withValues(alpha: 0.4),
                    width: 1.5,
                  ),
                ),
                child: Icon(
                  Icons.mosque_rounded,
                  color: accentColor,
                  size: 32.clampSp(),
                ),
              ),
              const Gap(14),
              Text(
                l10n.appTitle,
                style: context.adaptiveFont(
                  color: Colors.white,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Gap(6),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.primaryEmerald.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: AppColors.primaryEmerald.withValues(alpha: 0.35),
                  ),
                ),
                child: Text(
                  l10n.versionNumber,
                  style: context.adaptiveFont(
                    color: AppColors.primaryEmerald,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Gap(12),
              Text(
                l10n.aboutHeroTagline,
                textAlign: TextAlign.center,
                style: context.adaptiveFont(
                  color: Colors.white.withValues(alpha: 0.7),
                  fontSize: 13.sp,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
        const Gap(16),
        const PrivacyHighlightsRow(),
      ],
    );
  }
}
