import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theming/app_palette.dart';
import 'ambr_container.dart';

/// Uppercase/muted section heading reused across Settings & sub-screens.
class SettingsSectionHeader extends StatelessWidget {
  const SettingsSectionHeader({
    super.key,
    required this.title,
    this.letterSpacing,
  });

  final String title;
  final double? letterSpacing;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: context.adaptiveFont(
        color: context.palette.textMuted,
        fontSize: 12.sp,
        fontWeight: FontWeight.w500,
        letterSpacing: letterSpacing,
      ),
    );
  }
}

/// Framed Settings section combining a [SettingsSectionHeader] with a rounded
/// [Material] card so ink splashes render cleanly in both themes.
class SettingsSectionCard extends StatelessWidget {
  const SettingsSectionCard({
    super.key,
    required this.title,
    required this.child,
    this.headerGap,
  });

  final String title;
  final Widget child;
  final double? headerGap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SettingsSectionHeader(title: title),
        Gap(headerGap ?? 8),
        Material(
          color: p.card,
          shape: p.cardShape(radius: 12.r),
          clipBehavior: Clip.antiAlias,
          child: child,
        ),
      ],
    );
  }
}

/// Consistent [SwitchListTile] styling shared across Settings toggles.
class SettingsSwitchTile extends StatelessWidget {
  const SettingsSwitchTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return SwitchListTile(
      secondary: AmberContainer(icon: icon),
      activeThumbColor: p.switchActiveThumb,
      activeTrackColor: p.switchActiveTrack,
      title: Text(
        title,
        style: context.adaptiveFont(
          color: p.textPrimary,
          fontSize: 15.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: context.adaptiveFont(
          color: p.textMuted,
          fontSize: 12.sp,
          fontWeight: FontWeight.w400,
        ),
      ),
      value: value,
      onChanged: onChanged,
    );
  }
}
