import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../../core/logic/prayer_time_cubit.dart';
import '../../../core/logic/prayer_time_state.dart';
import '../../../core/services/seasonal_icon_service.dart';
import '../../../core/services/update_checker_service.dart';
import '../../../core/services/whats_new_service.dart';
import '../../widget/app_update_dialog.dart';
import '../../widget/whats_new_sheet.dart';
import 'container_home_screen/alarms_armed.dart';
import 'container_home_screen/container_next_prayer_builder.dart';
import 'home_widget/daily_prayer.dart';
import 'home_widget/hijri_date.dart';
import 'home_widget/home_app_bar.dart';
import 'home_widget/prayer_time_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _runStartupPrompts();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!mounted) return;
    if (state == AppLifecycleState.resumed) {
      context.read<PrayerTimeCubit>().getMyCoordinates();
      SeasonalIconService.syncSeasonalAppIcon();
      setState(() {});
    } else if (state == AppLifecycleState.paused) {
      SeasonalIconService.applyPendingIcon();
    }
  }

  Future<void> _runStartupPrompts() async {
    await SeasonalIconService.syncSeasonalAppIcon();
    if (!mounted) return;
    final bool showWhatsNew = await WhatsNewService.shouldShowWhatsNew();
    if (!mounted) return;
    if (showWhatsNew) {
      await WhatsNewService.markCurrentBuildSeen();
      if (!mounted) return;
      await showWhatsNewSheet(context);
      if (!mounted) return;
    }

    final AppUpdateInfo? updateInfo =
        await UpdateCheckerService.checkForUpdate();
    if (!mounted || updateInfo == null) return;
    await showAppUpdateDialog(context, updateInfo);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 75,
        title: const HomeAppBar(),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: 15.w, right: 15.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HijriDateWidget(),
              Gap(25.h),
              const ConrtainerOfNextPrayreBuilder(),
              BlocSelector<PrayerTimeCubit, PrayerTimeState, bool>(
                selector: (state) => state is PrayerTimeError,
                builder: (context, isError) {
                  if (isError) return const SizedBox.shrink();
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Gap(8.h),
                      const DailyPrayerSchedule(),
                      Gap(8.h),
                      const PrayerTimeWidget(),
                      Gap(8.h),
                      const AlarmsArmed(),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
