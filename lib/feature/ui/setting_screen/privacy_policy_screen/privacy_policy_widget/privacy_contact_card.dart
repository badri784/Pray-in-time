import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theming/app_palette.dart';

class PrivacyContactCard extends StatelessWidget {
  const PrivacyContactCard({
    super.key,
    required this.onSendEmail,
    this.contactEmail = 'aelbadri23@gmail.com',
  });

  final VoidCallback onSendEmail;
  final String contactEmail;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: p.cardDecoration(
        radius: 16.r,
        borderColor: p.isDark
            ? p.gold.withValues(alpha: 0.25)
            : p.cardBorder,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.privacyQuestionsTitle,
            style: context.adaptiveFont(
              color: p.textPrimary,
              fontSize: 15.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Gap(6),
          Text(
            l10n.privacyQuestionsDesc,
            style: context.adaptiveFont(
              color: p.textSecondary,
              fontSize: 12.sp,
              height: 1.35,
            ),
          ),
          const Gap(14),
          ElevatedButton.icon(
            onPressed: onSendEmail,
            icon: const Icon(
              Icons.email_outlined,
              color: Colors.white,
              size: 18,
            ),
            label: Text(
              l10n.privacyEmailButton(contactEmail),
              style: context.adaptiveFont(
                color: Colors.white,
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: p.emerald,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
              elevation: 0,
            ),
          ),
        ],
      ),
    );
  }
}
