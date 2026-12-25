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
import 'settings_section_card.dart';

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

  void _pushScreen(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SettingsSectionCard(
          title: l10n.supportAndInfoSection,
          child: Column(
            children: [
              const Gap(8),
              _SupportNavTile(
                icon: Icons.comment_outlined,
                title: l10n.contactUs,
                onTap:
                    onTapContactUs ??
                    () => _pushScreen(context, const ContactUsScreen()),
              ),
              const Gap(8),
              const DriverWidget(),
              const Gap(8),
              _SupportNavTile(
                icon: Icons.lock,
                title: l10n.privacyPolicy,
                onTap:
                    onTapPrivacyPolicy ??
                    () => _pushScreen(context, const PrivacyPolicyScreen()),
              ),
              const Gap(8),
              const DriverWidget(),
              const Gap(8),
              _SupportNavTile(
                icon: Icons.star,
                title: l10n.aboutAndRateUs,
                onTap:
                    onTapAboutRateUs ??
                    () => _pushScreen(context, const AboutRateUsScreen()),
              ),
              const Gap(8),
            ],
          ),
        ),
        Gap(36.h),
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

class _SupportNavTile extends StatelessWidget {
  const _SupportNavTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return ListTileSetting(
      ontap: onTap,
      text: title,
      textStyle: context.adaptiveFont(
        color: p.textPrimary,
        fontSize: 15.sp,
        fontWeight: FontWeight.w500,
      ),
      leading: AmberContainer(icon: icon),
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: p.textMuted,
        size: 22.clampSp(),
      ),
    );
  }
}
