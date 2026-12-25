import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theming/app_palette.dart';
import '../../../../core/utils/responsive_helper.dart';
import 'ambr_container.dart';

/// Shared AppBar used across the main Settings screen and its sub-screens.
class AppBarSettings extends StatelessWidget implements PreferredSizeWidget {
  const AppBarSettings({
    super.key,
    this.title,
    this.trailingIcon = Icons.settings,
    this.showBackButton = false,
  });

  final String? title;
  final IconData trailingIcon;
  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return AppBar(
      backgroundColor: p.background,
      elevation: 0,
      leading: showBackButton
          ? IconButton(
              icon: Icon(Icons.arrow_back_ios_rounded, color: p.textPrimary),
              onPressed: () => Navigator.pop(context),
            )
          : null,
      title: Text(
        title ?? context.l10n.settingsTitle,
        style: context.adaptiveFont(
          fontSize: 20.sp,
          fontWeight: FontWeight.w700,
          color: p.textPrimary,
        ),
      ),
      actions: [
        Padding(
          padding: EdgeInsetsDirectional.only(end: 16.w),
          child: AmberContainer(
            height: 40.h,
            width: 40.w,
            icon: trailingIcon,
            iconColor: p.accent,
            color: p.card,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(14.r),
            borderColor: p.isDark ? null : p.cardBorder,
            iconSize: 22.clampSp(),
            padding: 8.r,
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
