import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';
import 'package:geolocator/geolocator.dart';

import '../../core/localization/l10n_extension.dart';
import '../../core/logic/prayer_time_cubit.dart';
import '../../core/theming/app_palette.dart';
import '../../core/utils/responsive_helper.dart';

class PrayerTimeErrorWidget extends StatelessWidget {
  const PrayerTimeErrorWidget({super.key, required this.message});
  final String message;

  static String resolveErrorMessage(BuildContext context, String code) {
    final l10n = context.l10n;
    switch (code) {
      case PrayerTimeCubit.errLocationDisabled:
      case 'Location services are disabled.':
        return l10n.errorLocationDisabled;
      case PrayerTimeCubit.errLocationDenied:
      case 'Location permissions are denied':
        return l10n.errorLocationDenied;
      case PrayerTimeCubit.errLocationPermanentlyDenied:
      case 'Location permissions are permanently denied, we cannot request permissions.':
        return l10n.errorLocationPermanentlyDenied;
      case PrayerTimeCubit.errLoadCity:
        return l10n.errorLoadCityName;
      case PrayerTimeCubit.errLoadPrayerTimes:
        return l10n.errorLoadPrayerTimes;
      default:
        return code;
    }
  }

  bool get _isSettingsError =>
      message == PrayerTimeCubit.errLocationDisabled ||
      message == 'Location services are disabled.' ||
      message == PrayerTimeCubit.errLocationPermanentlyDenied ||
      message ==
          'Location permissions are permanently denied, we cannot request permissions.';

  Future<void> _openRelevantSettings() async {
    if (message == PrayerTimeCubit.errLocationPermanentlyDenied ||
        message ==
            'Location permissions are permanently denied, we cannot request permissions.') {
      await Geolocator.openAppSettings();
    } else {
      await Geolocator.openLocationSettings();
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final String errorMessage = resolveErrorMessage(context, message);
    final Color errorColor = p.isDark
        ? const Color(0xFFFF6B6B)
        : const Color(0xFFBA1A1A);
    final Color errorBg = errorColor.withValues(alpha: p.isDark ? 0.14 : 0.08);
    final Color primaryBtnBg = p.isDark ? p.gold : p.emerald;
    final Color primaryBtnFg = p.isDark
        ? const Color(0xFF020618)
        : Colors.white;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
      decoration: p.cardDecoration(
        radius: 16.r,
        borderColor: errorColor.withValues(alpha: p.isDark ? 0.35 : 0.25),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 56.w,
            height: 56.w,
            decoration: BoxDecoration(
              color: errorBg,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.location_off_rounded,
              color: errorColor,
              size: 28.clampSp(),
            ),
          ),
          Gap(14.h),
          Text(
            errorMessage,
            textAlign: TextAlign.center,
            style: context.adaptiveFont(
              color: p.textPrimary,
              fontSize: 14.5.sp,
              fontWeight: FontWeight.w500,
              height: 1.45,
            ),
          ),
          Gap(18.h),
          Row(
            children: [
              if (_isSettingsError) ...[
                Expanded(
                  child: OutlinedButton(
                    onPressed: _openRelevantSettings,
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      side: BorderSide(
                        color: p.isDark ? p.gold.withValues(alpha: 0.45) : p.cardBorder,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: Text(
                      l10n.openLocationSettings,
                      style: context.adaptiveFont(
                        color: p.textPrimary,
                        fontSize: 13.5.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
              ],
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    context.read<PrayerTimeCubit>().getPrayerTimes();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBtnBg,
                    foregroundColor: primaryBtnFg,
                    elevation: 0,
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    l10n.retryAgain,
                    style: context.adaptiveFont(
                      color: primaryBtnFg,
                      fontSize: 13.5.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
