import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';
import 'package:toastification/toastification.dart';

import '../../../../alarm.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/localization/locale_cubit.dart';
import '../../../../core/logic/prayer_time_cubit.dart';
import '../../../../core/models/adhan_sound.dart';
import '../../../../core/services/native_adhan_service.dart';
import '../../../../core/theming/app_palette.dart';
import '../../../../core/theming/app_theme.dart';
import '../../../../core/theming/theme_cubit.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../widget/app_loading_dialog.dart';
import 'adhan_sound_picker_sheet.dart';
import 'ambr_container.dart';
import 'driver_widget.dart';
import 'settings_listtile.dart';
import 'settings_section_card.dart';

class AlarmAndNofiticationSection extends StatefulWidget {
  const AlarmAndNofiticationSection({super.key});

  @override
  State<AlarmAndNofiticationSection> createState() =>
      _AlarmAndNofiticationSectionState();
}

class _AlarmAndNofiticationSectionState
    extends State<AlarmAndNofiticationSection> {
  String _selectedSoundId = AdhanSound.defaultId;
  bool _remindersEnabled = true;
  bool _isUpdatingReminders = false;

  @override
  void initState() {
    super.initState();
    _loadInitialSettings();
  }

  Future<void> _loadInitialSettings() async {
    final String id = await AdhanSound.loadSelectedId();
    final bool remindersEnabled = await loadPrayerRemindersEnabled();
    if (!mounted) return;
    setState(() {
      _selectedSoundId = id;
      _remindersEnabled = remindersEnabled;
    });
  }

  Future<void> _onToggleReminders(bool enabled) async {
    if (_isUpdatingReminders) return;
    setState(() {
      _remindersEnabled = enabled;
      _isUpdatingReminders = true;
    });
    try {
      await setPrayerRemindersEnabled(enabled);
      if (!mounted) return;
      final l10n = context.l10n;
      context.showAppSnackBar(
        enabled
            ? l10n.prayerRemindersEnabled
            : l10n.prayerRemindersDisabled,
        type: enabled ? ToastificationType.success : ToastificationType.info,
        alignment: Alignment.topCenter,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isUpdatingReminders = false;
        });
      }
    }
  }

  void _openSoundPicker(BuildContext context) {
    final l10n = context.l10n;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AdhanSoundPickerSheet(
        initialSelectedId: _selectedSoundId,
        onSoundSelected: (String newSoundId) {
          if (mounted) {
            setState(() {
              _selectedSoundId = newSoundId;
            });
          }
          final String soundName = AdhanSound.byId(
            newSoundId,
          ).localizedName(l10n);
          context.showAppSnackBar(l10n.adhanSoundSaved(soundName));
        },
      ),
    ).whenComplete(NativeAdhanService.stopPreview);
  }

  Future<void> _refreshPrayerTimes(BuildContext context) async {
    final l10n = context.l10n;
    final cubit = context.read<PrayerTimeCubit>();
    await runWithLoadingDialog<void>(
      context: context,
      message: l10n.refreshingPrayerTimes,
      action: () => Future.wait<void>([
        cubit.getPrayerTimes(),
        Future<void>.delayed(const Duration(milliseconds: 500)),
      ]),
    );
    if (!context.mounted) return;
    context.showAppSnackBar(l10n.prayerTimesRefreshed);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;
    final titleStyle = context.adaptiveFont(
      color: p.textPrimary,
      fontSize: 15.sp,
      fontWeight: FontWeight.w500,
    );
    final subtitleStyle = context.adaptiveFont(
      color: p.textMuted,
      fontSize: 12.sp,
      fontWeight: FontWeight.w400,
    );

    return SettingsSectionCard(
      title: l10n.alarmAndNotificationSection,
      headerGap: 12.h,
      child: Column(
        children: [
          const Gap(4),
          ListTileSetting(
            ontap: () => _openSoundPicker(context),
            text: l10n.adhanSounds,
            textStyle: titleStyle,
            subtitle: AdhanSound.byId(_selectedSoundId).localizedName(l10n),
            subtitleStyle: subtitleStyle,
            trailing: Icon(
              Icons.keyboard_arrow_down_rounded,
              color: p.accent,
              size: 24.clampSp(),
            ),
            leading: const AmberContainer(icon: Icons.notifications),
          ),
          const Gap(4),
          const DriverWidget(),
          const Gap(4),
          ListTileSetting(
            ontap: () => _refreshPrayerTimes(context),
            text: l10n.restartPrayerTimeTitle,
            textStyle: titleStyle,
            subtitle: l10n.restartPrayerTimeSubtitle,
            subtitleStyle: subtitleStyle,
            trailing: Icon(
              Icons.restart_alt_sharp,
              color: p.accent,
              size: 24.clampSp(),
            ),
            leading: const AmberContainer(icon: Icons.restart_alt_rounded),
          ),
          const Gap(6),
          const DriverWidget(),
          const Gap(6),
          SettingsSwitchTile(
            icon: _remindersEnabled
                ? Icons.notifications_active_rounded
                : Icons.notifications_off_rounded,
            title: l10n.prayerRemindersTitle,
            subtitle: l10n.prayerRemindersSubtitle,
            value: _remindersEnabled,
            onChanged: _isUpdatingReminders ? null : _onToggleReminders,
          ),
          const Gap(6),
          const DriverWidget(),
          const Gap(6),
          ThemeSwitcher.withTheme(
            clipper: const ThemeSwitcherCircleClipper(),
            builder: (context, switcher, theme) {
              final bool isLight = theme.brightness == Brightness.light;
              return SettingsSwitchTile(
                icon: isLight
                    ? Icons.light_mode_rounded
                    : Icons.dark_mode_rounded,
                title: isLight
                    ? l10n.themeTileTitleLight
                    : l10n.themeTileTitleDark,
                subtitle: isLight
                    ? l10n.themeTileSubtitleToDark
                    : l10n.themeTileSubtitleToLight,
                value: isLight,
                onChanged: (bool switchToLight) {
                  final Locale locale = context.read<LocaleCubit>().state;
                  switcher.changeTheme(
                    theme: switchToLight
                        ? AppTheme.lightTheme(locale)
                        : AppTheme.darkTheme(locale),
                  );
                  context.read<ThemeCubit>().setThemeMode(
                    switchToLight ? ThemeMode.light : ThemeMode.dark,
                  );
                },
              );
            },
          ),
          const Gap(4),
        ],
      ),
    );
  }
}
