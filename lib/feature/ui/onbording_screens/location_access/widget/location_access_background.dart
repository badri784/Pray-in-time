import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../../../../../core/theming/app_palette.dart';

class LocationAccessBackground extends StatelessWidget {
  const LocationAccessBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    if (p.isDark) {
      return Center(
        child: ShaderMask(
          blendMode: BlendMode.dstIn,
          shaderCallback: (bounds) => LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: const [0.0, 0.72, 1.0],
            colors: [
              Colors.black,
              Colors.black,
              Colors.black.withValues(alpha: 0.25),
            ],
          ).createShader(bounds),
          child: Image.asset(
            'assets/image/location_access_image.png',
            width: 270.w,
            fit: BoxFit.contain,
          ),
        ),
      );
    }

    return Center(
      child: SizedBox(
        width: 290.w,
        height: 290.w,
        child: CustomPaint(
          painter: _LightCompassPainter(emeraldColor: p.emerald),
        ),
      ),
    );
  }
}

class _LightCompassPainter extends CustomPainter {
  const _LightCompassPainter({required this.emeraldColor});

  final Color emeraldColor;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = Offset(size.width * 0.48, size.height * 0.54);
    final double compassRadius = size.width * 0.32;

    _paintDecorativeArcsAndStars(canvas, size, center, compassRadius);
    _paintCompassDisc(canvas, center, compassRadius);
    _paintCompassStar(canvas, center, compassRadius);
    _paintLocationPin(canvas, center, compassRadius);
  }

  void _paintDecorativeArcsAndStars(
    Canvas canvas,
    Size size,
    Offset center,
    double compassRadius,
  ) {
    final Paint arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = const Color(0xFFE0B458).withValues(alpha: 0.45);

    final Path leftLoop = Path()
      ..moveTo(center.dx - compassRadius * 0.25, center.dy - compassRadius * 0.78)
      ..cubicTo(
        center.dx - compassRadius * 1.55,
        center.dy - compassRadius * 0.95,
        center.dx - compassRadius * 1.55,
        center.dy + compassRadius * 0.62,
        center.dx - compassRadius * 0.15,
        center.dy + compassRadius * 0.98,
      );
    canvas.drawPath(leftLoop, arcPaint);

    final Paint faintRightArc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1
      ..color = const Color(0xFFE0B458).withValues(alpha: 0.24);
    final Path rightLoop = Path()
      ..moveTo(center.dx + compassRadius * 0.95, center.dy - compassRadius * 0.35)
      ..cubicTo(
        center.dx + compassRadius * 1.52,
        center.dy + compassRadius * 0.15,
        center.dx + compassRadius * 1.18,
        center.dy + compassRadius * 0.85,
        center.dx + compassRadius * 0.28,
        center.dy + compassRadius * 1.02,
      );
    canvas.drawPath(rightLoop, faintRightArc);

    _drawFourPointSparkle(
      canvas,
      Offset(center.dx - compassRadius * 1.05, center.dy - compassRadius * 0.56),
      5.5,
      const Color(0xFFE6AC34),
    );
    _drawFourPointSparkle(
      canvas,
      Offset(center.dx - compassRadius * 1.08, center.dy + compassRadius * 1.06),
      5.0,
      const Color(0xFFE7CA80).withValues(alpha: 0.8),
    );
    _drawFourPointSparkle(
      canvas,
      Offset(center.dx + compassRadius * 1.12, center.dy + compassRadius * 0.45),
      4.5,
      const Color(0xFFE7CA80).withValues(alpha: 0.8),
    );
    _drawFourPointSparkle(
      canvas,
      Offset(center.dx + compassRadius * 1.24, center.dy - compassRadius * 1.12),
      4.5,
      const Color(0xFFE6AC34),
    );
  }

  void _paintCompassDisc(Canvas canvas, Offset center, double radius) {
    final Rect discRect = Rect.fromCircle(center: center, radius: radius);

    canvas.drawCircle(
      center.translate(0, 10),
      radius * 1.01,
      Paint()
        ..color = const Color(0xFF17281F).withValues(alpha: 0.22)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18),
    );

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.25, -0.3),
          radius: 1.05,
          colors: [
            Color(0xFF536F60),
            Color(0xFF334E40),
            Color(0xFF233B2F),
          ],
          stops: [0.0, 0.58, 1.0],
        ).createShader(discRect),
    );

    canvas.drawCircle(
      center,
      radius - 1.2,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..color = const Color(0xFF8AA495).withValues(alpha: 0.35),
    );

    canvas.drawCircle(
      center,
      radius * 0.84,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0
        ..color = const Color(0xFFF3D587).withValues(alpha: 0.24),
    );

    canvas.drawCircle(
      center,
      radius * 0.56,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.9
        ..color = const Color(0xFFF3D587).withValues(alpha: 0.14),
    );
  }

  void _paintCompassStar(Canvas canvas, Offset center, double radius) {
    final double armLen = radius * 0.44;
    final double waist = radius * 0.11;

    final Paint lightGold = Paint()..color = const Color(0xFFF7DC88);
    final Paint darkGold = Paint()..color = const Color(0xFFC2871E);

    // Top arm
    canvas.drawPath(
      Path()
        ..moveTo(center.dx, center.dy - armLen)
        ..lineTo(center.dx, center.dy)
        ..lineTo(center.dx - waist, center.dy - waist)
        ..close(),
      lightGold,
    );
    canvas.drawPath(
      Path()
        ..moveTo(center.dx, center.dy - armLen)
        ..lineTo(center.dx + waist, center.dy - waist)
        ..lineTo(center.dx, center.dy)
        ..close(),
      darkGold,
    );

    // Right arm
    canvas.drawPath(
      Path()
        ..moveTo(center.dx + armLen, center.dy)
        ..lineTo(center.dx, center.dy)
        ..lineTo(center.dx + waist, center.dy - waist)
        ..close(),
      lightGold,
    );
    canvas.drawPath(
      Path()
        ..moveTo(center.dx + armLen, center.dy)
        ..lineTo(center.dx + waist, center.dy + waist)
        ..lineTo(center.dx, center.dy)
        ..close(),
      darkGold,
    );

    // Bottom arm
    canvas.drawPath(
      Path()
        ..moveTo(center.dx, center.dy + armLen)
        ..lineTo(center.dx - waist, center.dy + waist)
        ..lineTo(center.dx, center.dy)
        ..close(),
      lightGold,
    );
    canvas.drawPath(
      Path()
        ..moveTo(center.dx, center.dy + armLen)
        ..lineTo(center.dx, center.dy)
        ..lineTo(center.dx + waist, center.dy + waist)
        ..close(),
      darkGold,
    );

    // Left arm
    canvas.drawPath(
      Path()
        ..moveTo(center.dx - armLen, center.dy)
        ..lineTo(center.dx - waist, center.dy - waist)
        ..lineTo(center.dx, center.dy)
        ..close(),
      lightGold,
    );
    canvas.drawPath(
      Path()
        ..moveTo(center.dx - armLen, center.dy)
        ..lineTo(center.dx, center.dy)
        ..lineTo(center.dx - waist, center.dy + waist)
        ..close(),
      darkGold,
    );

    canvas.drawCircle(
      center,
      radius * 0.085,
      Paint()..color = const Color(0xFFFDF2CB),
    );
    canvas.drawCircle(
      center,
      radius * 0.04,
      Paint()..color = const Color(0xFF284235),
    );
  }

  void _paintLocationPin(Canvas canvas, Offset center, double compassRadius) {
    final double pinRadius = compassRadius * 0.30;
    final Offset pinHeadCenter = Offset(
      center.dx + compassRadius * 0.72,
      center.dy - compassRadius * 0.76,
    );
    final Offset tip = Offset(
      pinHeadCenter.dx,
      pinHeadCenter.dy + pinRadius * 2.05,
    );

    final Path pinPath = Path();
    const double startAngle = math.pi * 0.14;
    const double sweepAngle = -math.pi * 1.28;
    pinPath.addArc(
      Rect.fromCircle(center: pinHeadCenter, radius: pinRadius),
      startAngle,
      sweepAngle,
    );

    final Offset leftAnchor = Offset(
      pinHeadCenter.dx + pinRadius * math.cos(startAngle + sweepAngle),
      pinHeadCenter.dy + pinRadius * math.sin(startAngle + sweepAngle),
    );
    final Offset rightAnchor = Offset(
      pinHeadCenter.dx + pinRadius * math.cos(startAngle),
      pinHeadCenter.dy + pinRadius * math.sin(startAngle),
    );

    pinPath.quadraticBezierTo(
      leftAnchor.dx,
      pinHeadCenter.dy + pinRadius * 1.12,
      tip.dx,
      tip.dy,
    );
    pinPath.quadraticBezierTo(
      rightAnchor.dx,
      pinHeadCenter.dy + pinRadius * 1.12,
      rightAnchor.dx,
      rightAnchor.dy,
    );
    pinPath.close();

    canvas.drawPath(
      pinPath.shift(const Offset(0, 5)),
      Paint()
        ..color = const Color(0xFFD69118).withValues(alpha: 0.28)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );

    canvas.drawPath(
      pinPath,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6.5
        ..strokeJoin = StrokeJoin.round
        ..color = Colors.white,
    );

    canvas.drawPath(
      pinPath,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFCC337), Color(0xFFE7950B)],
        ).createShader(
          Rect.fromCenter(
            center: pinHeadCenter,
            width: pinRadius * 2,
            height: pinRadius * 3,
          ),
        ),
    );

    canvas.drawCircle(
      pinHeadCenter,
      pinRadius * 0.44,
      Paint()..color = emeraldColor,
    );
    canvas.drawCircle(
      pinHeadCenter,
      pinRadius * 0.22,
      Paint()..color = const Color(0xFFF7F5F1),
    );
  }

  void _drawFourPointSparkle(
    Canvas canvas,
    Offset center,
    double size,
    Color color,
  ) {
    final Path path = Path()
      ..moveTo(center.dx, center.dy - size)
      ..quadraticBezierTo(center.dx, center.dy, center.dx + size, center.dy)
      ..quadraticBezierTo(center.dx, center.dy, center.dx, center.dy + size)
      ..quadraticBezierTo(center.dx, center.dy, center.dx - size, center.dy)
      ..quadraticBezierTo(center.dx, center.dy, center.dx, center.dy - size)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _LightCompassPainter oldDelegate) =>
      oldDelegate.emeraldColor != emeraldColor;
}

