import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toastification/toastification.dart';

import '../../../../core/Route/route.dart';
import '../../../../core/helper/extensionss.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/logic/prayer_time_cubit.dart';
import '../../../../core/logic/prayer_time_state.dart';
import '../../../../core/services/whats_new_service.dart';
import '../../../../core/theming/app_palette.dart';
import '../../../../core/theming/app_theme.dart';
import '../../../widget/prayer_time_error_widget.dart';
import '../notification_access/widget/allow_notification_button.dart';
import '../notification_access/widget/notification_access_header.dart';
import 'widget/location_access_background.dart';
import 'widget/location_access_texts.dart';
import 'widget/location_ambient_backlight.dart';
import 'widget/location_bottom_watermark.dart';
import 'widget/location_top_watermark.dart';

class LoactionAccess extends StatelessWidget {
  const LoactionAccess({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PrayerTimeCubit>();
    final l10n = context.l10n;
    final p = context.palette;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: p.isDark ? AppTheme.darkOverlayStyle : AppTheme.lightOverlayStyle,
      child: Scaffold(
        backgroundColor: p.isDark ? const Color(0xff090b15) : p.background,
        body: Stack(
          children: [
            const LocationTopWatermark(),
            const LocationAmbientBacklight(),
            const LocationBottomWatermark(),
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const NotificationAccessHeader(),
                    const Expanded(
                      child: LocationAccessBackground(),
                    ),
                    const LocationAccessTexts(),
                    Gap(24.h),
                    BlocConsumer<PrayerTimeCubit, PrayerTimeState>(
                      builder: (context, state) {
                        if (state is PrayerTimeLoading) {
                          return Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 10.h),
                              child: CircularProgressIndicator(
                                color: p.accent,
                              ),
                            ),
                          );
                        }
                        return AllowButtonWidget(
                          text: l10n.enableLocationButton,
                          onpressed: () async {
                            final bool granted = await cubit
                                .getLoactionPermisons();
                            if (!granted || !context.mounted) return;
                            final SharedPreferences prefs =
                                await SharedPreferences.getInstance();
                            await prefs.setBool('isFirstLaunch', false);
                            await WhatsNewService.markCurrentBuildSeen();
                            if (!context.mounted) return;
                            context.pushAndRemoveUntilname(Routes.homeScreen);
                          },
                        );
                      },
                      listener: (context, state) async {
                        if (state is LoactionPermissionGranted) {
                          context.pushReplacementName(Routes.homeScreen);
                        }
                        if (state is PrayerTimeError) {
                          context.showAppSnackBar(
                            PrayerTimeErrorWidget.resolveErrorMessage(
                              context,
                              state.message,
                            ),
                            type: ToastificationType.error,
                          );
                        }
                      },
                    ),
                    Gap(32.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
