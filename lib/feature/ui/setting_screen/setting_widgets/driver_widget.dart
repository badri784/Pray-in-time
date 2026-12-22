import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../../../../core/theming/app_palette.dart';

class DriverWidget extends StatelessWidget {
  const DriverWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 20.w),
        Expanded(
          child: Divider(
            height: 1,
            thickness: 1,
            color: context.palette.divider,
          ),
        ),
        SizedBox(width: 20.w),
      ],
    );
  }
}
