import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theming/app_color.dart';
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
    final accentColor = Theme.of(context).colorScheme.secondary;

    return Material(
      color: const Color(0xff121829),
      borderRadius: BorderRadius.circular(16.r),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          const Gap(6),
          // 1. Share via WhatsApp (Sadaqah Jariyah)
          ContactActionTile(
            icon: Icons.volunteer_activism_rounded,
            iconColor: const Color(0xFF25D366),
            title: l10n.shareAppTitle,
            subtitle: l10n.shareAppSubtitle,
            onTap: onShareWhatsApp,
            trailing: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: const Color(0xFF25D366).withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.shareAction,
                    style: context.adaptiveFont(
                      color: const Color(0xFF25D366),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Icon(
                    Icons.share_rounded,
                    color: const Color(0xFF25D366),
                    size: 14.clampSp(),
                  ),
                ],
              ),
            ),
          ),
          const DriverWidget(),

          // 2. Copy Direct Download Link
          ContactActionTile(
            icon: Icons.link_rounded,
            iconColor: accentColor,
            title: l10n.copyAppLinkTitle,
            subtitle: l10n.copyAppLinkSubtitle,
            onTap: onCopyAppLink,
            trailing: IconButton(
              icon: Icon(
                Icons.copy_rounded,
                color: accentColor,
                size: 20.clampSp(),
              ),
              onPressed: onCopyAppLink,
            ),
          ),
          const DriverWidget(),

          // 3. Check for Updates on APKPure
          ContactActionTile(
            icon: Icons.system_update_rounded,
            iconColor: AppColors.primaryEmerald,
            title: l10n.checkUpdatesTitle,
            subtitle: l10n.checkUpdatesSubtitle,
            onTap: onOpenAppStorePage,
            trailing: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: AppColors.primaryEmerald.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.openStoreAction,
                    style: context.adaptiveFont(
                      color: AppColors.primaryEmerald,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Icon(
                    Icons.open_in_new_rounded,
                    color: AppColors.primaryEmerald,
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
