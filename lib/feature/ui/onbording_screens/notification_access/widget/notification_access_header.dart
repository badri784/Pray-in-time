import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theming/app_palette.dart';
import '../../../../../core/utils/responsive_helper.dart';

class NotificationAccessHeader extends StatelessWidget {
  const NotificationAccessHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: EdgeInsetsDirectional.only(top: 16.h, bottom: 8.h),
      child: Row(
        children: [
          Icon(
            Icons.mosque,
            size: 22.clampSp(),
            color: p.isDark ? const Color(0xffc58505) : p.emerald,
          ),
          SizedBox(width: 10.w),
          Text(
            context.l10n.appTitle,
            style: context.adaptiveFont(
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              color: p.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
