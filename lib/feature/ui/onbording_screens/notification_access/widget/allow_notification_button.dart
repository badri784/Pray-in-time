import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theming/app_palette.dart';

class AllowButtonWidget extends StatelessWidget {
  const AllowButtonWidget({super.key, this.text, this.onpressed});
  final String? text;
  final VoidCallback? onpressed;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final Color buttonBg = p.isDark ? const Color(0xffc58505) : p.emerald;
    final Color buttonFg = p.isDark ? Colors.black : Colors.white;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [
          BoxShadow(
            color: buttonBg.withValues(alpha: p.isDark ? 0.18 : 0.28),
            blurRadius: 16,
            spreadRadius: 0,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          backgroundColor: buttonBg,
          foregroundColor: buttonFg,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.r),
          ),
        ),
        onPressed: onpressed,
        child: Text(
          text ?? '',
          style: context.adaptiveFont(
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
            color: buttonFg,
          ),
        ),
      ),
    );
  }
}
