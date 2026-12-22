import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:intl/intl.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theming/app_palette.dart';
import '../../../../core/utils/responsive_helper.dart';
import 'prayer_info.dart';

class PrayerRow extends StatelessWidget {
  const PrayerRow({
    super.key,
    required this.prayer,
    required this.isNext,
    required this.isPassed,
  });

  final PrayerInfo prayer;
  final bool isNext;
  final bool isPassed;

  Color _resolveColor({
    required Color active,
    required Color passed,
    required Color normal,
  }) {
    if (isNext) return active;
    if (isPassed) return passed;
    return normal;
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final formattedTime = DateFormat(
      'hh:mm a',
      context.localeCode,
    ).format(prayer.time);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: isNext ? p.nextPrayerRowBg : Colors.transparent,
        borderRadius: isNext ? BorderRadius.circular(14.r) : null,
        border: isNext && !p.isDark
            ? Border.all(color: p.nextPrayerRowBorder, width: 1)
            : null,
      ),
      child: Row(
        children: [
          _buildIcon(p),
          SizedBox(width: 14.w),
          _buildName(context, p),
          _buildTime(formattedTime, p),
          SizedBox(width: 10.w),
          _buildBell(p),
        ],
      ),
    );
  }

  Widget _buildIcon(AppPalette p) {
    final Color bgColor = isNext
        ? (p.isDark ? p.gold.withValues(alpha: 0.2) : p.emerald)
        : p.iconContainerBg;
    final Color fgColor = isNext
        ? (p.isDark ? p.gold : Colors.white)
        : _resolveColor(
            active: p.accent,
            passed: p.textMuted.withValues(alpha: 0.7),
            normal: p.isDark ? p.gold : p.textMuted,
          );

    return Container(
      padding: EdgeInsets.all(8.clampSp()),
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
        border: isNext && p.isDark
            ? Border.all(
                color: p.gold.withValues(alpha: 0.4),
                width: 1.5,
              )
            : null,
      ),
      child: Icon(
        prayer.icon,
        color: fgColor,
        size: 18.clampSp(),
      ),
    );
  }

  Widget _buildName(BuildContext context, AppPalette p) {
    final displayName = context.localizedPrayerName(prayer.prayer.name);
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            displayName,
            style: TextStyle(
              fontSize: 15.clampSp(),
              fontWeight: isNext ? FontWeight.w700 : FontWeight.w600,
              color: _resolveColor(
                active: p.isDark ? p.gold : p.textPrimary,
                passed: p.textMuted,
                normal: p.textPrimary,
              ),
            ),
          ),
          if (isNext) ...[
            SizedBox(height: 2.h),
            Text(
              context.l10n.comingUpNext,
              style: TextStyle(
                fontSize: 9.clampSp(),
                fontWeight: FontWeight.w800,
                letterSpacing: context.isArabic ? 0 : 1.2,
                color: p.emerald,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTime(String formattedTime, AppPalette p) {
    return Text(
      formattedTime,
      style: TextStyle(
        fontSize: 13.clampSp(),
        fontWeight: isNext ? FontWeight.w700 : FontWeight.w500,
        color: _resolveColor(
          active: p.accent,
          passed: p.textMuted,
          normal: p.textSecondary,
        ),
      ),
    );
  }

  Widget _buildBell(AppPalette p) {
    return Icon(
      isNext ? Icons.notifications_active : Icons.notifications_outlined,
      color: _resolveColor(
        active: p.accent,
        passed: p.textMuted.withValues(alpha: 0.55),
        normal: p.isDark ? p.gold.withValues(alpha: 0.7) : p.textMuted,
      ),
      size: 20.clampSp(),
    );
  }
}
