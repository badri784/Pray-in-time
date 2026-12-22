import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../core/theming/app_palette.dart';
import '../../core/utils/responsive_helper.dart';

class PrayerTimeLoadingWidget extends StatelessWidget {
  const PrayerTimeLoadingWidget({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            LoadingAnimationWidget.threeArchedCircle(
              color: p.emerald,
              size: 20.clampSp(),
            ),
            SizedBox(height: 10.h),
            Text(
              text,
              style: TextStyle(color: p.textPrimary),
            ),
          ],
        ),
      ),
    );
  }
}
