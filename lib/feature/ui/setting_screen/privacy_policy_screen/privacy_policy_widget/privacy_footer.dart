import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theming/app_palette.dart';

class PrivacyFooter extends StatelessWidget {
  const PrivacyFooter({
    super.key,
    this.version,
    this.lastUpdated,
  });

  final String? version;
  final String? lastUpdated;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;

    return Center(
      child: Column(
        children: [
          Text(
            version ?? l10n.privacyFooterVersion,
            style: context.adaptiveFont(
              color: p.accent,
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Gap(4),
          Text(
            lastUpdated ?? l10n.privacyLastUpdated,
            style: context.adaptiveFont(
              color: p.textMuted,
              fontSize: 12.sp,
            ),
          ),
        ],
      ),
    );
  }
}
