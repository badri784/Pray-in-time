import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theming/app_palette.dart';
import 'ambr_container.dart';

class AppBarSettings extends StatelessWidget implements PreferredSizeWidget {
  const AppBarSettings({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return AppBar(
      backgroundColor: p.background,
      title: Text(
        context.l10n.settingsTitle,
        style: context.adaptiveFont(
          fontSize: 20.sp,
          fontWeight: FontWeight.w700,
          color: p.textPrimary,
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 16.0),
          child: AmberContainer(
            height: 40.h,
            width: 40.w,
            icon: Icons.settings,
            iconColor: p.accent,
            color: p.card,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(14.r),
            borderColor: p.isDark ? null : p.cardBorder,
            iconSize: 22,
            padding: 8.r,
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
