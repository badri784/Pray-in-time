import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../../../core/helper/url_launcher_helper.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theming/app_palette.dart';
import '../setting_widgets/appbar_setting.dart';
import '../setting_widgets/settings_section_card.dart';
import 'about_rate_us_widget/rate_us_interactive_card.dart';
import 'about_rate_us_widget/share_and_update_card.dart';

class AboutRateUsScreen extends StatelessWidget {
  const AboutRateUsScreen({super.key});

  static const String reviewUrl =
      'https://apkpure.com/reviews/com.ahmedsalah.pray_in_time#publish';
  static const String appPageUrl =
      'https://apkpure.com/pray-in-time/com.ahmedsalah.pray_in_time';

  void _openReviewPage(BuildContext context) {
    launchExternalUri(context, Uri.parse(reviewUrl));
  }

  void _openAppStorePage(BuildContext context) {
    launchExternalUri(context, Uri.parse(appPageUrl));
  }

  void _shareViaWhatsApp(BuildContext context) {
    final text = context.l10n.shareWhatsappMessage(appPageUrl);
    final uri = Uri.parse('https://wa.me/?text=${Uri.encodeComponent(text)}');
    launchExternalUri(context, uri);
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
      appBar: AppBarSettings(
        title: l10n.aboutAndRateUs,
        trailingIcon: Icons.star_rounded,
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RateUsInteractiveCard(onRateTap: () => _openReviewPage(context)),
            const Gap(24),
            SettingsSectionHeader(
              title: l10n.shareAndUpdatesHeader,
              letterSpacing: 0.8,
            ),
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
}
