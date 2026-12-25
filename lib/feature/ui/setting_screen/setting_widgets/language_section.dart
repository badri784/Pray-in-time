import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/localization/locale_cubit.dart';
import '../../../widget/app_loading_dialog.dart';
import 'settings_section_card.dart';

class LanguageSection extends StatelessWidget {
  const LanguageSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return SettingsSectionCard(
      title: l10n.languageSection,
      child: BlocBuilder<LocaleCubit, Locale>(
        builder: (context, locale) {
          final bool isArabic = locale.languageCode == 'ar';
          return SettingsSwitchTile(
            icon: Icons.language_rounded,
            title: l10n.languageTileTitle,
            subtitle: l10n.languageTileSubtitle,
            value: isArabic,
            onChanged: (bool switchToArabic) async {
              final localeCubit = context.read<LocaleCubit>();
              await runWithLoadingDialog<void>(
                context: context,
                message: l10n.changingLanguage,
                action: () => Future.wait<void>([
                  localeCubit.changeLocale(
                    Locale(switchToArabic ? 'ar' : 'en'),
                  ),
                  Future<void>.delayed(const Duration(milliseconds: 500)),
                ]),
              );
            },
          );
        },
      ),
    );
  }
}
