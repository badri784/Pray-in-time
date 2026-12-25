import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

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
      builder: (sheetContext) {
        return AdhanSoundPickerSheet(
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
        );
      },
    ).whenComplete(() {
      NativeAdhanService.stopPreview();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;
    final selectedSoundName = AdhanSound.byId(
      _selectedSoundId,
    ).localizedName(l10n);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.alarmAndNotificationSection,
          style: context.adaptiveFont(
            color: p.textMuted,
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        Gap(12.h),
        Material(
          color: p.card,
          shape: p.cardShape(radius: 12.r),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              const Gap(4),
              ListTileSetting(
                ontap: () => _openSoundPicker(context),
                text: l10n.adhanSounds,
                textStyle: context.adaptiveFont(
                  color: p.textPrimary,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                ),
                subtitle: selectedSoundName,
                subtitleStyle: context.adaptiveFont(
                  color: p.textMuted,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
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
                ontap: () async {
                  final cubit = context.read<PrayerTimeCubit>();
                  await runWithLoadingDialog<void>(
                    context: context,
                    message: l10n.refreshingPrayerTimes,
                    action: () async {
                      await Future.wait<void>([
                        cubit.getPrayerTimes(),
                        Future<void>.delayed(const Duration(milliseconds: 500)),
                      ]);
                    },
                  );
                  if (!context.mounted) return;
                  context.showAppSnackBar(l10n.prayerTimesRefreshed);
                },
                text: l10n.restartPrayerTimeTitle,
                textStyle: context.adaptiveFont(
                  color: p.textPrimary,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                ),
                subtitle: l10n.restartPrayerTimeSubtitle,
                subtitleStyle: context.adaptiveFont(
                  color: p.textMuted,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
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
              SwitchListTile(
                secondary: AmberContainer(
                  icon: _remindersEnabled
                      ? Icons.notifications_active_rounded
                      : Icons.notifications_off_rounded,
                ),
                activeThumbColor: p.switchActiveThumb,
                activeTrackColor: p.switchActiveTrack,
                title: Text(
                  l10n.prayerRemindersTitle,
                  style: context.adaptiveFont(
                    color: p.textPrimary,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  l10n.prayerRemindersSubtitle,
                  style: context.adaptiveFont(
                    color: p.textMuted,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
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
                  return SwitchListTile(
                    secondary: AmberContainer(
                      icon: isLight
                          ? Icons.light_mode_rounded
                          : Icons.dark_mode_rounded,
                    ),
                    activeThumbColor: p.switchActiveThumb,
                    activeTrackColor: p.switchActiveTrack,
                    title: Text(
                      isLight
                          ? l10n.themeTileTitleLight
                          : l10n.themeTileTitleDark,
                      style: context.adaptiveFont(
                        color: p.textPrimary,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    subtitle: Text(
                      isLight
                          ? l10n.themeTileSubtitleToDark
                          : l10n.themeTileSubtitleToLight,
                      style: context.adaptiveFont(
                        color: p.textMuted,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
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
        ),
      ],
    );
  }
}
