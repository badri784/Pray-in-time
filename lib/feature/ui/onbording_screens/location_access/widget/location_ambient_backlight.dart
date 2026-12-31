import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../../../../../core/theming/app_palette.dart';

class LocationAmbientBacklight extends StatelessWidget {
  const LocationAmbientBacklight({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    if (p.isDark) {
      return Center(
        child: Image.asset('assets/image/Ambient Gold Backlight.png'),
      );
    }
    return Center(
      child: Container(
        width: 310.w,
        height: 310.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              const Color(0xFFE7B64C).withValues(alpha: 0.24),
              const Color(0xFFE7B64C).withValues(alpha: 0.08),
              Colors.transparent,
            ],
            stops: const [0.0, 0.52, 1.0],
          ),
        ),
      ),
    );
  }
}

