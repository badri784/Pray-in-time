import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../../../../core/theming/app_palette.dart';
import '../../../../core/utils/responsive_helper.dart';

class AmberContainer extends StatelessWidget {
  const AmberContainer({
    super.key,
    this.icon,
    this.iconColor,
    this.color,
    this.borderRadius,
    this.borderColor,
    this.iconSize,
    this.padding,
    this.height,
    this.width,
    this.shape,
  });

  final IconData? icon;
  final double? height;
  final double? width;
  final Color? iconColor;
  final Color? color;
  final BorderRadius? borderRadius;
  final Color? borderColor;
  final double? iconSize;
  final double? padding;
  final BoxShape? shape;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final BoxShape effectiveShape =
        shape ?? (p.isDark ? BoxShape.circle : BoxShape.rectangle);
    final BorderRadius? effectiveRadius = effectiveShape == BoxShape.rectangle
        ? (borderRadius ?? BorderRadius.circular(12.r))
        : null;

    return Container(
      width: width ?? 44.w,
      height: height ?? 44.h,
      decoration: BoxDecoration(
        color: color ?? p.iconContainerBg,
        shape: effectiveShape,
        borderRadius: effectiveRadius,
        border: borderColor != null
            ? Border.all(color: borderColor!, width: 1)
            : null,
      ),
      child: Icon(
        icon ?? Icons.settings,
        color: iconColor ?? p.iconContainerFg,
        size: iconSize ?? 22.clampSp(),
      ),
    );
  }
}
