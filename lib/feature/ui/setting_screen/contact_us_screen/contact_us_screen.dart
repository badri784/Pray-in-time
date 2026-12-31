import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../../../core/helper/url_launcher_helper.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theming/app_palette.dart';
import '../setting_widgets/appbar_setting.dart';
import '../setting_widgets/settings_section_card.dart';
import 'contact_us_widget/contact_footer.dart';
import 'contact_us_widget/contact_methods_card.dart';
import 'contact_us_widget/developer_profile_card.dart';
import 'contact_us_widget/quick_message_form.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  static const String _portfolioUrl = 'https://ahmed.elbadri.workers.dev/';
  static const String _portfolioDisplayUrl = 'ahmed.elbadri.workers.dev';
  static const String _whatsappUsername = 'badri911';
  static const String _emailAddress = 'aelbadri23@gmail.com';
  static const String _linkedinUrl =
      'https://www.linkedin.com/in/ahmed-salah-g63/';

  void _openPortfolio(BuildContext context) {
    launchExternalUri(context, Uri.parse(_portfolioUrl));
  }

  void _openWhatsApp(BuildContext context) {
    final text = context.l10n.whatsappDefaultMessage;
    final uri = Uri.parse(
      'https://wa.me/$_whatsappUsername?text=${Uri.encodeComponent(text)}',
    );
    launchExternalUri(context, uri);
  }

  void _sendEmail(BuildContext context, {String? subject, String? body}) {
    final uri = Uri(
      scheme: 'mailto',
      path: _emailAddress,
      queryParameters: {
        'subject': subject ?? context.l10n.emailDefaultSubject,
        if (body != null && body.isNotEmpty) 'body': body,
      },
    );
    launchExternalUri(context, uri);
  }

  void _openLinkedIn(BuildContext context) {
    launchExternalUri(context, Uri.parse(_linkedinUrl));
  }

  void _copyToClipboard(BuildContext context, String text, String label) {
    Clipboard.setData(ClipboardData(text: text));
    context.showAppSnackBar(context.l10n.copiedToClipboard(label));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;

    return Scaffold(
      backgroundColor: p.background,
      appBar: AppBarSettings(
        title: l10n.contactUs,
        trailingIcon: Icons.support_agent_rounded,
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const DeveloperProfileCard(),
            const Gap(24),
            SettingsSectionHeader(
              title: l10n.getInTouchSection,
              letterSpacing: 0.8,
            ),
            const Gap(10),
            ContactMethodsCard(
              portfolioDisplayUrl: _portfolioDisplayUrl,
              whatsappDisplayHandle: '@$_whatsappUsername',
              emailAddress: _emailAddress,
              onOpenPortfolio: () => _openPortfolio(context),
              onCopyPortfolio: () => _copyToClipboard(
                context,
                _portfolioUrl,
                l10n.portfolioLinkLabel,
              ),
              onOpenWhatsApp: () => _openWhatsApp(context),
              onSendEmail: () => _sendEmail(context),
              onCopyEmail: () => _copyToClipboard(
                context,
                _emailAddress,
                l10n.emailAddressLabel,
              ),
              onOpenLinkedIn: () => _openLinkedIn(context),
            ),
            const Gap(24),
            SettingsSectionHeader(
              title: l10n.sendQuickMessageSection,
              letterSpacing: 0.8,
            ),
            const Gap(10),
            QuickMessageForm(
              targetEmail: _emailAddress,
              onSendMessage: (subject, body) {
                if (subject.isEmpty && body.isEmpty) {
                  _sendEmail(context);
                } else {
                  _sendEmail(
                    context,
                    subject: subject.isNotEmpty
                        ? subject
                        : l10n.emailFeedbackSubject,
                    body: body,
                  );
                }
              },
            ),
            const Gap(32),
            const ContactFooter(),
            const Gap(24),
          ],
        ),
      ),
    );
  }
}
