import 'package:flutter/material.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theming/app_palette.dart';

class AlarmsArmed extends StatelessWidget {
  const AlarmsArmed({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;
    return Align(
      alignment: Alignment.bottomCenter,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: '${l10n.appTitle} ',
              style: TextStyle(
                color: p.accent,
                fontWeight: FontWeight.w600,
              ),
            ),
            TextSpan(
              text: l10n.alarmsArmed,
              style: TextStyle(color: p.textPrimary),
            ),
          ],
        ),
      ),
    );
  }
}
