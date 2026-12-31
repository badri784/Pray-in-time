import 'dart:math' hide log;

import 'package:adhan/adhan.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/logic/prayer_time_cubit.dart';
import '../../../../core/logic/prayer_time_state.dart';
import '../../../../core/theming/app_palette.dart';
import '../../../widget/prayer_time_error_widget.dart';
import '../../../widget/prayer_time_loading_widget.dart';
import 'conteiner_loaded_prayer.dart';

class ConrtainerOfNextPrayreBuilder extends StatelessWidget {
  const ConrtainerOfNextPrayreBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;

    return BlocBuilder<PrayerTimeCubit, PrayerTimeState>(
      builder: (context, state) {
        if (state is PrayerTimeLoading) {
          return Container(
            constraints: BoxConstraints(minHeight: min(250.h, 300)),
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 12.w),
            decoration: p.heroDecoration(radius: 16.r),
            child: PrayerTimeLoadingWidget(text: l10n.loadingPrayer),
          );
        }
        if (state is PrayerTimeError) {
          return PrayerTimeErrorWidget(message: state.message);
        }
        if (state is PrayerTimeLoaded) {
          final PrayerTimes prayerTimes = state.prayerTimes;
          final Prayer currentNext = prayerTimes.nextPrayer();
          final String nextPrayer = currentNext == Prayer.none
              ? 'fajr'
              : currentNext.name;

          final DateTime? nextPrayerTime;
          if (currentNext == Prayer.none) {
            final DateComponents tomorrow = DateComponents.from(
              DateTime.now().add(const Duration(days: 1)),
            );
            final PrayerTimes tomorrowPrayers = PrayerTimes(
              prayerTimes.coordinates,
              tomorrow,
              prayerTimes.calculationParameters,
            );
            nextPrayerTime = tomorrowPrayers.fajr;
          } else {
            nextPrayerTime = prayerTimes.timeForPrayer(currentNext);
          }

          return ContainerLoadedPrayer(
            nextPrayer: nextPrayer,
            nextPrayerTime: nextPrayerTime,
          );
        } else {
          return Container(
            constraints: BoxConstraints(minHeight: min(250.h, 300)),
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 12.w),
            decoration: p.heroDecoration(radius: 16.r),
            child: Center(
              child: Text(
                l10n.noPrayerTimesFound,
                style: TextStyle(color: p.textPrimary),
              ),
            ),
          );
        }
      },
    );
  }
}
