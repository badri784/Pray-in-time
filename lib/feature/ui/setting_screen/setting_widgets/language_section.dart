import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/localization/locale_cubit.dart';
import '../../../../core/theming/app_palette.dart';
import '../../../widget/app_loading_dialog.dart';
import 'ambr_container.dart';
import 'settings_section_card.dart';

class LanguageSection extends StatelessWidget {
  const LanguageSection({super.key});

  Future<void> _switchLocale(
    BuildContext context,
    bool switchToArabic,
  ) async {
    final l10n = context.l10n;
    final localeCubit = context.read<LocaleCubit>();
    await runWithLoadingDialog<void>(
      context: context,
      message: l10n.changingLanguage,
      action: () => Future.wait<void>([
        localeCubit.changeLocale(Locale(switchToArabic ? 'ar' : 'en')),
        Future<void>.delayed(const Duration(milliseconds: 500)),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;

    return SettingsSectionCard(
      title: l10n.languageSection,
      child: BlocBuilder<LocaleCubit, Locale>(
        builder: (context, locale) {
          final bool isArabic = locale.languageCode == 'ar';
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            child: Row(
              children: [
                const AmberContainer(icon: Icons.language_rounded),
                SizedBox(width: 14.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.languageTileTitle,
                        style: context.adaptiveFont(
                          color: p.textPrimary,
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.languageTileSubtitle,
                        style: context.adaptiveFont(
                          color: p.textMuted,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                _LanguagePillToggle(
                  isArabic: isArabic,
                  onSelectArabic: (bool targetIsArabic) {
                    if (targetIsArabic == isArabic) return;
                    _switchLocale(context, targetIsArabic);
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _LanguagePillToggle extends StatelessWidget {
  const _LanguagePillToggle({
    required this.isArabic,
    required this.onSelectArabic,
  });

  final bool isArabic;
  final ValueChanged<bool> onSelectArabic;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final Color activeBg = p.isDark ? p.gold : p.emerald;
    final Color activeText = p.isDark ? const Color(0xFF020618) : Colors.white;
    final Color inactiveText = p.isDark ? p.textSecondary : p.emerald;
    final Color borderColor = activeBg.withValues(alpha: 0.78);

    final double pillWidth = max(92.w, 90);
    final double pillHeight = max(34.h, 34);

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        width: pillWidth,
        height: pillHeight,
        decoration: BoxDecoration(
          color: p.isDark ? p.inputFill : p.card,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: borderColor, width: 1.4),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            AnimatedAlign(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              alignment:
                  isArabic ? Alignment.centerRight : Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: 0.5,
                heightFactor: 1.0,
                child: Container(
                  decoration: BoxDecoration(
                    color: activeBg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
            ),
            Row(
              children: [
                for (final (label, targetIsArabic) in const [
                  ('EN', false),
                  ('AR', true),
                ])
                  Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => onSelectArabic(targetIsArabic),
                      child: Center(
                        child: AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 180),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.4,
                            color: isArabic == targetIsArabic
                                ? activeText
                                : inactiveText,
                          ),
                          child: Text(label),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
