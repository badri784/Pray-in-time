import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theming/app_palette.dart';
import '../../../../../core/utils/responsive_helper.dart';

class RateUsInteractiveCard extends StatefulWidget {
  const RateUsInteractiveCard({
    super.key,
    required this.onRateTap,
  });

  final VoidCallback onRateTap;

  @override
  State<RateUsInteractiveCard> createState() => _RateUsInteractiveCardState();
}

class _RateUsInteractiveCardState extends State<RateUsInteractiveCard> {
  int _selectedStars = 5;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: p.cardDecoration(
        radius: 16.r,
        borderColor: p.isDark
            ? p.gold.withValues(alpha: 0.35)
            : p.cardBorder,
      ),
      child: Column(
        children: [
          Text(
            l10n.rateUsCardTitle,
            textAlign: TextAlign.center,
            style: context.adaptiveFont(
              color: p.textPrimary,
              fontSize: 17.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Gap(8),
          Text(
            l10n.rateUsCardSubtitle,
            textAlign: TextAlign.center,
            style: context.adaptiveFont(
              color: p.textSecondary,
              fontSize: 12.5.sp,
              height: 1.4,
            ),
          ),
          const Gap(16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              final starNumber = index + 1;
              final isSelected = starNumber <= _selectedStars;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedStars = starNumber;
                  });
                  widget.onRateTap();
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: Icon(
                    isSelected
                        ? Icons.star_rounded
                        : Icons.star_outline_rounded,
                    color: isSelected
                        ? p.gold
                        : p.textMuted.withValues(alpha: 0.4),
                    size: 36.clampSp(),
                  ),
                ),
              );
            }),
          ),
          const Gap(18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: widget.onRateTap,
              icon: Icon(
                Icons.rate_review_rounded,
                color: p.isDark ? Colors.black : Colors.white,
                size: 20,
              ),
              label: Text(
                l10n.rateOnApkpureButton,
                style: context.adaptiveFont(
                  color: p.isDark ? Colors.black : Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: p.accent,
                padding: EdgeInsets.symmetric(vertical: 14.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
