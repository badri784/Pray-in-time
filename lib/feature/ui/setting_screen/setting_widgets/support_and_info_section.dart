import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theming/app_palette.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../about_rate_us_screen/about_rate_us_screen.dart';
import '../contact_us_screen/contact_us_screen.dart';
import '../privacy_policy_screen/privacy_policy_screen.dart';
import 'ambr_container.dart';
import 'driver_widget.dart';
import 'settings_listtile.dart';

class SupportAndInfoSection extends StatelessWidget {
  const SupportAndInfoSection({
    super.key,
    this.onTapContactUs,
    this.onTapPrivacyPolicy,
    this.onTapAboutRateUs,
    this.appName,
    this.version,
  });

  final VoidCallback? onTapContactUs;
  final VoidCallback? onTapPrivacyPolicy;
  final VoidCallback? onTapAboutRateUs;
  final String? appName;
  final String? version;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.supportAndInfoSection,
          style: context.adaptiveFont(
            color: p.textMuted,
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        const Gap(8),
        Material(
          color: p.card,
          shape: p.cardShape(radius: 12.r),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              const Gap(8),
              ListTileSetting(
                ontap:
                    onTapContactUs ??
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ContactUsScreen(),
                        ),
                      );
                    },
                text: l10n.contactUs,
                textStyle: context.adaptiveFont(
                  color: p.textPrimary,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                ),
                leading: const AmberContainer(icon: Icons.comment_outlined),
                trailing: Icon(
                  Icons.chevron_right_rounded,
                  color: p.textMuted,
                  size: 22.clampSp(),
                ),
              ),
              const Gap(8),
              const DriverWidget(),
              const Gap(8),
              ListTileSetting(
                ontap:
                    onTapPrivacyPolicy ??
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PrivacyPolicyScreen(),
                        ),
                      );
                    },
                text: l10n.privacyPolicy,
                textStyle: context.adaptiveFont(
                  color: p.textPrimary,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                ),
                leading: const AmberContainer(icon: Icons.lock),
                trailing: Icon(
                  Icons.chevron_right_rounded,
                  color: p.textMuted,
                  size: 22.clampSp(),
                ),
              ),
              const Gap(8),
              const DriverWidget(),
              const Gap(8),
              ListTileSetting(
                ontap:
                    onTapAboutRateUs ??
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AboutRateUsScreen(),
                        ),
                      );
                    },
                text: l10n.aboutAndRateUs,
                textStyle: context.adaptiveFont(
                  color: p.textPrimary,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                ),
                leading: const AmberContainer(icon: Icons.star),
                trailing: Icon(
                  Icons.chevron_right_rounded,
                  color: p.textMuted,
                  size: 22.clampSp(),
                ),
              ),
              const Gap(8),
            ],
          ),
        ),
        const Gap(8),
        Gap(28.h),
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                appName ?? l10n.appTitle,
                style: context.adaptiveFont(
                  color: p.accent,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Gap(4.h),
              Text(
                version ?? l10n.versionNumber,
                style: context.adaptiveFont(
                  color: p.textMuted,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
