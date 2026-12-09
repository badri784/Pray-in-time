import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theming/app_color.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../setting_widgets/ambr_container.dart';
import 'about_rate_us_widget/rate_us_interactive_card.dart';
import 'about_rate_us_widget/share_and_update_card.dart';

class AboutRateUsScreen extends StatelessWidget {
  const AboutRateUsScreen({super.key});

  static const String reviewUrl =
      'https://apkpure.com/reviews/com.ahmedsalah.pray_in_time#publish';
  static const String appPageUrl =
      'https://apkpure.com/pray-in-time/com.ahmedsalah.pray_in_time';

  Future<void> _launchUri(Uri uri, BuildContext context) async {
    try {
      final canLaunch = await canLaunchUrl(uri);
      if (canLaunch) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        await launchUrl(uri, mode: LaunchMode.platformDefault);
      }
    } catch (_) {
      if (context.mounted) {
        _showSnackBar(context, context.l10n.couldNotLaunchAction);
      }
    }
  }

  void _openReviewPage(BuildContext context) {
    _launchUri(Uri.parse(reviewUrl), context);
  }

  void _openAppStorePage(BuildContext context) {
    _launchUri(Uri.parse(appPageUrl), context);
  }

  void _shareViaWhatsApp(BuildContext context) {
    final text = context.l10n.shareWhatsappMessage(appPageUrl);
    final uri = Uri.parse('https://wa.me/?text=${Uri.encodeComponent(text)}');
    _launchUri(uri, context);
  }

  void _copyDownloadLink(BuildContext context) {
    Clipboard.setData(const ClipboardData(text: appPageUrl));
    _showSnackBar(
      context,
      context.l10n.copiedToClipboard(context.l10n.appLinkLabel),
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: context.adaptiveFont(color: Colors.white, fontSize: 13.sp),
        ),
        backgroundColor: const Color(0xff121829),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
          side: BorderSide(
            color: Theme.of(
              context,
            ).colorScheme.secondary.withValues(alpha: 0.3),
          ),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final secondaryColor = Theme.of(context).colorScheme.secondary;

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        backgroundColor: AppColors.darkBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          l10n.aboutAndRateUs,
          style: context.adaptiveFont(
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsetsDirectional.only(end: 16.w),
            child: AmberContainer(
              height: 40.h,
              width: 40.w,
              icon: Icons.star_rounded,
              iconColor: secondaryColor,
              color: Theme.of(context).colorScheme.surface,
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(14.r),
              iconSize: 22.clampSp(),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RateUsInteractiveCard(onRateTap: () => _openReviewPage(context)),
            const Gap(24),

            _buildSectionHeader(context, l10n.shareAndUpdatesHeader),
            const Gap(10),
            ShareAndUpdateCard(
              onShareWhatsApp: () => _shareViaWhatsApp(context),
              onCopyAppLink: () => _copyDownloadLink(context),
              onOpenAppStorePage: () => _openAppStorePage(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Text(
      title,
      style: context.adaptiveFont(
        color: Colors.white.withValues(alpha: 0.4),
        fontSize: 12.sp,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.8,
      ),
    );
  }
}
