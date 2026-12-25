import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theming/app_palette.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../setting_widgets/ambr_container.dart';
import 'contact_us_widget/contact_footer.dart';
import 'contact_us_widget/contact_methods_card.dart';
import 'contact_us_widget/developer_profile_card.dart';
import 'contact_us_widget/quick_message_form.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  static const String _phoneNumber = '01500730240';
  static const String _whatsappNumber = '201500730240';
  static const String _emailAddress = 'aelbadri23@gmail.com';
  static const String _linkedinUrl =
      'https://www.linkedin.com/in/ahmed-salah-g63/';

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

  void _callPhone(BuildContext context) {
    final uri = Uri(scheme: 'tel', path: _phoneNumber);
    _launchUri(uri, context);
  }

  void _openWhatsApp(BuildContext context) {
    final text = context.l10n.whatsappDefaultMessage;
    final uri = Uri.parse(
      'https://wa.me/$_whatsappNumber?text=${Uri.encodeComponent(text)}',
    );
    _launchUri(uri, context);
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
    _launchUri(uri, context);
  }

  void _openLinkedIn(BuildContext context) {
    final uri = Uri.parse(_linkedinUrl);
    _launchUri(uri, context);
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
      appBar: AppBar(
        backgroundColor: p.background,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded, color: p.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          l10n.contactUs,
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
              icon: Icons.support_agent_rounded,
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
            const DeveloperProfileCard(),
            const Gap(24),
            _buildSectionHeader(context, l10n.getInTouchSection),
            const Gap(10),
            ContactMethodsCard(
              phoneNumber: _phoneNumber,
              emailAddress: _emailAddress,
              onCallPhone: () => _callPhone(context),
              onCopyPhone: () => _copyToClipboard(
                context,
                _phoneNumber,
                l10n.phoneNumberLabel,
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
            _buildSectionHeader(context, l10n.sendQuickMessageSection),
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
