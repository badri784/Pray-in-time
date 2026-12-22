import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/theming/app_palette.dart';

class QuickMessageForm extends StatefulWidget {
  const QuickMessageForm({
    super.key,
    required this.onSendMessage,
    this.targetEmail = 'aelbadri23@gmail.com',
  });

  final void Function(String subject, String body) onSendMessage;
  final String targetEmail;

  @override
  State<QuickMessageForm> createState() => _QuickMessageFormState();
}

class _QuickMessageFormState extends State<QuickMessageForm> {
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    final subject = _subjectController.text.trim();
    final body = _messageController.text.trim();
    widget.onSendMessage(subject, body);
  }

  InputDecoration _buildInputDecoration({
    required BuildContext context,
    required AppPalette p,
    required String hint,
  }) {
    final Color borderColor = p.isDark
        ? Colors.white.withValues(alpha: 0.08)
        : p.cardBorder;
    return InputDecoration(
      filled: true,
      fillColor: p.isDark ? p.inputFill : p.card,
      hintText: hint,
      hintStyle: context.adaptiveFont(
        color: p.textMuted.withValues(alpha: p.isDark ? 0.8 : 0.75),
        fontSize: 13.sp,
      ),
      contentPadding: EdgeInsets.symmetric(
        horizontal: 14.w,
        vertical: 12.h,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: BorderSide(color: p.accent, width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: p.cardDecoration(radius: 16.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _subjectController,
            style: context.adaptiveFont(color: p.textPrimary, fontSize: 14.sp),
            decoration: _buildInputDecoration(
              context: context,
              p: p,
              hint: l10n.subjectHint,
            ),
          ),
          const Gap(12),
          TextField(
            controller: _messageController,
            maxLines: 4,
            style: context.adaptiveFont(color: p.textPrimary, fontSize: 14.sp),
            decoration: _buildInputDecoration(
              context: context,
              p: p,
              hint: l10n.messageHint,
            ),
          ),
          const Gap(16),
          ElevatedButton.icon(
            onPressed: _handleSubmit,
            icon: const Icon(Icons.send_rounded, color: Colors.white, size: 18),
            label: Text(
              l10n.sendToEmail(widget.targetEmail),
              style: context.adaptiveFont(
                color: Colors.white,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: p.emerald,
              padding: EdgeInsets.symmetric(vertical: 14.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              elevation: 0,
            ),
          ),
        ],
      ),
    );
  }
}
