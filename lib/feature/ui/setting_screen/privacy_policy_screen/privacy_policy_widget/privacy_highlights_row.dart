import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theming/app_palette.dart';
import '../../../../../core/utils/responsive_helper.dart';

class PrivacyHighlightsRow extends StatelessWidget {
  const PrivacyHighlightsRow({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;

    return Row(
      children: [
        Expanded(
          child: _buildBadge(
            context: context,
            p: p,
            icon: Icons.cloud_off_rounded,
            label: l10n.privacyBadgeOffline,
            color: p.isDark ? p.gold : p.textPrimary,
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: _buildBadge(
            context: context,
            p: p,
            icon: Icons.no_accounts_rounded,
            label: l10n.privacyBadgeNoAccounts,
            color: p.isDark ? p.emerald : p.textPrimary,
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: _buildBadge(
            context: context,
            p: p,
            icon: Icons.block_rounded,
            label: l10n.privacyBadgeZeroAds,
            color: p.isDark ? const Color(0xFF3897F0) : p.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildBadge({
    required BuildContext context,
    required AppPalette p,
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 8.w),
      decoration: p.cardDecoration(
        radius: 12.r,
        borderColor: p.isDark ? color.withValues(alpha: 0.2) : p.cardBorder,
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20.clampSp()),
          const Gap(6),
          Text(
            label,
            style: context.adaptiveFont(
              color: p.textPrimary,
              fontSize: 11.sp,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
