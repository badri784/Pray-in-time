import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../../../../../core/theming/app_palette.dart';

class NotificationAccessBackground extends StatelessWidget {
  const NotificationAccessBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (bounds) => LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        stops: const [0.0, 0.58, 1.0],
        colors: [
          Colors.black,
          Colors.black,
          Colors.black.withValues(alpha: p.isDark ? 0.12 : 0.42),
        ],
      ).createShader(bounds),
      child: Image.asset(
        'assets/image/loaction_access_background.png',
        width: 240.w,
        fit: BoxFit.contain,
        color: p.isDark ? null : const Color(0xFFF6CB68),
        colorBlendMode: p.isDark ? null : BlendMode.srcIn,
      ),
    );
  }
}

