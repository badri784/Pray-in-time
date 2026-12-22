import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theming/app_palette.dart';

class DeveloperProfileCard extends StatelessWidget {
  const DeveloperProfileCard({
    super.key,
    this.name,
    this.role,
    this.bio,
    this.initials = 'AS',
  });

  final String? name;
  final String? role;
  final String? bio;
  final String initials;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18.r),
      decoration: p.cardDecoration(
        radius: 16.r,
        borderColor: p.isDark ? p.gold.withValues(alpha: 0.2) : p.cardBorder,
      ),
      child: Row(
        children: [
          Container(
            width: 54.w,
            height: 54.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  p.emerald,
                  p.gold,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: Text(
                initials,
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 18.sp,
                ),
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name ?? l10n.developerName,
                  style: context.adaptiveFont(
                    color: p.textPrimary,
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Gap(4),
                Text(
                  role ?? l10n.developerRole,
                  style: context.adaptiveFont(
                    color: p.gold,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Gap(6),
                Text(
                  bio ?? l10n.developerBio,
                  style: context.adaptiveFont(
                    color: p.textSecondary,
                    fontSize: 12.sp,
                    height: 1.35,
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
