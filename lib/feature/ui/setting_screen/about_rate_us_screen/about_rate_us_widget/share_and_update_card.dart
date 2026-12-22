import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theming/app_palette.dart';
import '../../../../../core/utils/responsive_helper.dart';
import '../../contact_us_screen/contact_us_widget/contact_action_tile.dart';
import '../../setting_widgets/driver_widget.dart';

class ShareAndUpdateCard extends StatelessWidget {
  const ShareAndUpdateCard({
    super.key,
    required this.onShareWhatsApp,
    required this.onCopyAppLink,
    required this.onOpenAppStorePage,
  });

  final VoidCallback onShareWhatsApp;
  final VoidCallback onCopyAppLink;
  final VoidCallback onOpenAppStorePage;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;
    final Color shareColor = p.isDark ? const Color(0xFF25D366) : p.emerald;

    return Material(
      color: p.card,
      shape: p.cardShape(radius: 16.r),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          const Gap(6),
          // 1. Share via WhatsApp (Sadaqah Jariyah)
          ContactActionTile(
            icon: Icons.share_rounded,
            iconColor: shareColor,
            title: l10n.shareAppTitle,
            subtitle: l10n.shareAppSubtitle,
            onTap: onShareWhatsApp,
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
                    l10n.shareAction,
                    style: context.adaptiveFont(
                      color: shareColor,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: shareColor,
                    size: 16.clampSp(),
                  ),
                ],
              ),
            ),
          ),
          const DriverWidget(),

          // 2. Copy Direct Download Link
          ContactActionTile(
            icon: Icons.link_rounded,
            iconColor: p.accent,
            title: l10n.copyAppLinkTitle,
            subtitle: l10n.copyAppLinkSubtitle,
            onTap: onCopyAppLink,
            trailing: IconButton(
              icon: Icon(
                Icons.copy_rounded,
                color: p.accent,
                size: 20.clampSp(),
              ),
              onPressed: onCopyAppLink,
            ),
          ),
          const DriverWidget(),

          // 3. Check for Updates on APKPure
          ContactActionTile(
            icon: Icons.system_update_rounded,
            iconColor: p.emerald,
            title: l10n.checkUpdatesTitle,
            subtitle: l10n.checkUpdatesSubtitle,
            onTap: onOpenAppStorePage,
            trailing: Icon(
              Icons.chevron_right_rounded,
              color: p.textMuted,
              size: 22.clampSp(),
            ),
          ),
          const Gap(6),
        ],
      ),
    );
  }
}
