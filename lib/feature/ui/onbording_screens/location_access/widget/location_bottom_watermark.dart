import 'package:flutter/material.dart';

import '../../../../../core/theming/app_palette.dart';

class LocationBottomWatermark extends StatelessWidget {
  const LocationBottomWatermark({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Positioned(
      bottom: 0,
      right: -12,
      child: Image.asset(
        'assets/image/SVG (1).png',
        color: p.isDark ? null : p.textPrimary.withValues(alpha: 0.12),
        colorBlendMode: p.isDark ? null : BlendMode.srcIn,
      ),
    );
  }
}

