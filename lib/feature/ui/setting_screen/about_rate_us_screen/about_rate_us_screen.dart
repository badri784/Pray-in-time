import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theming/app_palette.dart';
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
        context.showAppSnackBar(
          context.l10n.couldNotLaunchAction,
          isError: true,
        );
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
    context.showAppSnackBar(
      context.l10n.copiedToClipboard(context.l10n.appLinkLabel),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;

    return Scaffold(
      backgroundColor: p.background,
      appBar: AppBar(
        backgroundColor: p.background,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded, color: p.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          l10n.aboutAndRateUs,
          style: context.adaptiveFont(
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
            color: p.textPrimary,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsetsDirectional.only(end: 16.w),
            child: AmberContainer(
              height: 40.h,
              width: 40.w,
              icon: Icons.star_rounded,
              iconColor: p.accent,
              color: p.card,
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(14.r),
              borderColor: p.isDark ? null : p.cardBorder,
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
            const Gap(24),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Text(
      title,
      style: context.adaptiveFont(
        color: context.palette.textMuted,
        fontSize: 12.sp,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.8,
      ),
    );
  }
}
