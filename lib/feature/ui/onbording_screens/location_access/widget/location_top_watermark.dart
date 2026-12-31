import 'package:flutter/material.dart';

import '../../../../../core/theming/app_palette.dart';

class LocationTopWatermark extends StatelessWidget {
  const LocationTopWatermark({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Positioned(
      top: 0,
      left: -10,
      child: Image.asset(
        'assets/image/SVG - Faint Islamic Geometric Star Watermark in background.png',
        color: p.isDark ? null : p.textPrimary.withValues(alpha: 0.14),
        colorBlendMode: p.isDark ? null : BlendMode.srcIn,
      ),
    );
  }
}

