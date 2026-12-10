import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/localization/l10n_extension.dart';
import '../../core/services/update_checker_service.dart';
import '../../core/theming/app_color.dart';
import '../../core/utils/responsive_helper.dart';

Future<void> showAppUpdateDialog(BuildContext context, AppUpdateInfo info) async {
  await showDialog<void>(
    context: context,
    barrierDismissible: !info.forceUpdate,
    builder: (dialogContext) {
      final l10n = dialogContext.l10n;
      final accentColor = Theme.of(dialogContext).colorScheme.secondary;
      final String notes = info.localizedNotes(dialogContext.isArabic);

      return PopScope(
        canPop: !info.forceUpdate,
        child: AlertDialog(
          backgroundColor: const Color(0xFF121829),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18.r),
            side: BorderSide(
              color: accentColor.withValues(alpha: 0.35),
              width: 1,
            ),
          ),
          titlePadding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 8.h),
          contentPadding: EdgeInsets.fromLTRB(20.w, 6.h, 20.w, 12.h),
          actionsPadding: EdgeInsets.fromLTRB(20.w, 4.h, 20.w, 16.h),
          title: Row(
            children: [
              Container(
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  Icons.system_update_rounded,
                  color: accentColor,
                  size: 24.clampSp(),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.updateAvailableTitle,
                      style: dialogContext.adaptiveFont(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Gap(4.h),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 3.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryEmerald.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: AppColors.primaryEmerald.withValues(
                            alpha: 0.4,
                          ),
                        ),
                      ),
                      child: Text(
                        l10n.updateVersionBadge(info.latestVersion),
                        style: dialogContext.adaptiveFont(
                          color: AppColors.primaryEmerald,
                          fontSize: 11.5.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          content: notes.isEmpty
              ? const SizedBox.shrink()
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Divider(color: Colors.white.withValues(alpha: 0.08)),
                    Gap(6.h),
                    Text(
                      l10n.updateWhatsNew,
                      style: dialogContext.adaptiveFont(
                        color: accentColor,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Gap(6.h),
                    Text(
                      notes,
                      style: dialogContext.adaptiveFont(
                        color: Colors.white.withValues(alpha: 0.8),
                        fontSize: 13.sp,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
          actions: [
            if (!info.forceUpdate)
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(
                  l10n.updateLaterButton,
                  style: dialogContext.adaptiveFont(
                    color: Colors.white.withValues(alpha: 0.7),
                    fontSize: 13.5.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ElevatedButton.icon(
              onPressed: () async {
                final uri = Uri.parse(info.downloadUrl);
                try {
                  final canLaunch = await canLaunchUrl(uri);
                  if (canLaunch) {
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  } else {
                    await launchUrl(uri, mode: LaunchMode.platformDefault);
                  }
                } catch (_) {}
                if (!info.forceUpdate && dialogContext.mounted) {
                  Navigator.pop(dialogContext);
                }
              },
              icon: const Icon(
                Icons.download_rounded,
                color: Colors.white,
                size: 18,
              ),
              label: Text(
                l10n.updateNowButton,
                style: dialogContext.adaptiveFont(
                  color: Colors.white,
                  fontSize: 13.5.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryEmerald,
                padding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 10.h,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                elevation: 0,
              ),
            ),
          ],
        ),
      );
    },
  );
}
