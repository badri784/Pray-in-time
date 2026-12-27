import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../core/localization/l10n_extension.dart';
import '../../core/theming/app_palette.dart';
import '../../core/utils/responsive_helper.dart';

/// Displays the post-update feature guide bottom sheet for returning users.
Future<void> showWhatsNewSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _WhatsNewSheet(),
  );
}

class _WhatsNewFeatureItem {
  const _WhatsNewFeatureItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}

class _WhatsNewSheet extends StatelessWidget {
  const _WhatsNewSheet();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;

    // Add or update release highlights here for future app updates.
    final List<_WhatsNewFeatureItem> items = [
      _WhatsNewFeatureItem(
        icon: Icons.light_mode_rounded,
        title: l10n.whatsNewLightModeTitle,
        description: l10n.whatsNewLightModeDesc,
      ),
      _WhatsNewFeatureItem(
        icon: Icons.widgets_rounded,
        title: l10n.whatsNewWidgetsTitle,
        description: l10n.whatsNewWidgetsDesc,
      ),
      _WhatsNewFeatureItem(
        icon: Icons.notifications_active_rounded,
        title: l10n.whatsNewRemindersTitle,
        description: l10n.whatsNewRemindersDesc,
      ),
      _WhatsNewFeatureItem(
        icon: Icons.volume_off_rounded,
        title: l10n.whatsNewVolumeStopTitle,
        description: l10n.whatsNewVolumeStopDesc,
      ),
    ];

    return SafeArea(
      top: false,
      child: Container(
        decoration: BoxDecoration(
          color: p.sheetBg,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          border: Border(
            top: BorderSide(color: p.gold.withValues(alpha: 0.25), width: 1),
          ),
        ),
        padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 44.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: p.textMuted.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),
              Gap(18.h),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(10.r),
                    decoration: BoxDecoration(
                      color: p.iconContainerBg,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Icon(
                      Icons.auto_awesome_rounded,
                      color: p.accent,
                      size: 22.clampSp(),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.whatsNewTitle,
                          style: context.adaptiveFont(
                            color: p.textPrimary,
                            fontSize: 17.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Gap(2.h),
                        Text(
                          l10n.whatsNewSubtitle,
                          style: context.adaptiveFont(
                            color: p.textMuted,
                            fontSize: 12.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Gap(18.h),
              ...items.map((item) => _WhatsNewTile(item: item)),
              Gap(8.h),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: p.emerald,
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  l10n.whatsNewGotIt,
                  style: context.adaptiveFont(
                    color: Colors.white,
                    fontSize: 14.5.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WhatsNewTile extends StatelessWidget {
  const _WhatsNewTile({required this.item});

  final _WhatsNewFeatureItem item;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: p.cardDecoration(radius: 14.r),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38.w,
            height: 38.w,
            decoration: BoxDecoration(
              color: p.iconContainerBg,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(
              item.icon,
              color: p.accent,
              size: 20.clampSp(),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: context.adaptiveFont(
                    color: p.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Gap(3.h),
                Text(
                  item.description,
                  style: context.adaptiveFont(
                    color: p.textMuted,
                    fontSize: 12.sp,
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
