import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theming/app_palette.dart';
import '../../../../../core/utils/responsive_helper.dart';
import '../../setting_widgets/driver_widget.dart';
import 'contact_action_tile.dart';

class ContactMethodsCard extends StatelessWidget {
  const ContactMethodsCard({
    super.key,
    required this.portfolioDisplayUrl,
    required this.whatsappDisplayHandle,
    required this.emailAddress,
    required this.onOpenPortfolio,
    required this.onCopyPortfolio,
    required this.onOpenWhatsApp,
    required this.onSendEmail,
    required this.onCopyEmail,
    required this.onOpenLinkedIn,
  });

  final String portfolioDisplayUrl;
  final String whatsappDisplayHandle;
  final String emailAddress;
  final VoidCallback onOpenPortfolio;
  final VoidCallback onCopyPortfolio;
  final VoidCallback onOpenWhatsApp;
  final VoidCallback onSendEmail;
  final VoidCallback onCopyEmail;
  final VoidCallback onOpenLinkedIn;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;

    return Material(
      color: p.card,
      shape: p.cardShape(radius: 16.r),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          const Gap(6),
          // 1. Portfolio
          ContactActionTile(
            icon: Icons.language_rounded,
            title: l10n.portfolioTitle,
            subtitle: '\u200E$portfolioDisplayUrl\u200E',
            onTap: onOpenPortfolio,
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: l10n.copyPortfolioTooltip,
                  icon: Icon(
                    Icons.copy_rounded,
                    color: p.textMuted,
                    size: 18.clampSp(),
                  ),
                  onPressed: onCopyPortfolio,
                ),
                IconButton(
                  tooltip: l10n.openPortfolioTooltip,
                  icon: Icon(
                    Icons.open_in_new_rounded,
                    color: p.accent,
                    size: 20.clampSp(),
                  ),
                  onPressed: onOpenPortfolio,
                ),
              ],
            ),
          ),
          const DriverWidget(),

          // 2. WhatsApp
          ContactActionTile(
            icon: Icons.chat_rounded,
            iconColor: p.isDark ? const Color(0xFF25D366) : p.emerald,
            title: l10n.whatsappTitle,
            subtitle: l10n.whatsappSubtitle('\u200E$whatsappDisplayHandle\u200E'),
            onTap: onOpenWhatsApp,
            trailing: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: p.isDark
                    ? const Color(0xFF25D366).withValues(alpha: 0.15)
                    : p.iconContainerBg,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.chatAction,
                    style: context.adaptiveFont(
                      color: p.isDark ? const Color(0xFF25D366) : p.emerald,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: p.isDark ? const Color(0xFF25D366) : p.emerald,
                    size: 12.clampSp(),
                  ),
                ],
              ),
            ),
          ),
          const DriverWidget(),

          // 3. Email
          ContactActionTile(
            icon: Icons.alternate_email_rounded,
            title: l10n.sendEmailTitle,
            subtitle: emailAddress,
            onTap: onSendEmail,
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: l10n.copyEmailTooltip,
                  icon: Icon(
                    Icons.copy_rounded,
                    color: p.textMuted,
                    size: 18.clampSp(),
                  ),
                  onPressed: onCopyEmail,
                ),
                IconButton(
                  tooltip: l10n.composeTooltip,
                  icon: Icon(
                    Icons.send_rounded,
                    color: p.accent,
                    size: 18.clampSp(),
                  ),
                  onPressed: onSendEmail,
                ),
              ],
            ),
          ),
          const DriverWidget(),

          // 4. LinkedIn Profile
          ContactActionTile(
            icon: Icons.business_center_rounded,
            iconColor: p.isDark ? const Color(0xFF0A66C2) : p.emerald,
            title: l10n.linkedinTitle,
            subtitle: 'ahmed-salah-g63',
            onTap: onOpenLinkedIn,
            trailing: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: p.isDark
                    ? const Color(0xFF0A66C2).withValues(alpha: 0.15)
                    : p.iconContainerBg,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.connectAction,
                    style: context.adaptiveFont(
                      color: p.isDark ? const Color(0xFF3897F0) : p.emerald,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Icon(
                    Icons.open_in_new_rounded,
                    color: p.isDark ? const Color(0xFF3897F0) : p.emerald,
                    size: 14.clampSp(),
                  ),
                ],
              ),
            ),
          ),
          const Gap(6),
        ],
      ),
    );
  }
}
