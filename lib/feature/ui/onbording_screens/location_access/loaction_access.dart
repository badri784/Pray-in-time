import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toastification/toastification.dart';

import '../../../../core/Route/route.dart';
import '../../../../core/helper/extensionss.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/logic/prayer_time_cubit.dart';
import '../../../../core/logic/prayer_time_state.dart';
import '../../../../core/services/whats_new_service.dart';
import '../../../../core/theming/app_palette.dart';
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
    return Scaffold(
      backgroundColor: const Color(0xff090b15),
      body: SafeArea(
        child: Stack(
          children: [
            const NotificationAccessHeader(),
            const LocationTopWatermark(),
            const LocationAmbientBacklight(),
            const LocationAccessBackground(),
            const LocationBottomWatermark(),
            Positioned(
              left: 0,
              right: 0,
              bottom: 120,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const LocationAccessTexts(),
                    const SizedBox(height: 8),
                    BlocConsumer<PrayerTimeCubit, PrayerTimeState>(
                      builder: (context, state) {
                        if (state is PrayerTimeLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        return AllowButtonWidget(
                          text: l10n.enableLocationButton,
                          onpressed: () async {
                            final SharedPreferences prefs =
                                await SharedPreferences.getInstance();
                            await prefs.setBool('isFirstLaunch', false);
                            await WhatsNewService.markCurrentBuildSeen();
                            await cubit.getLoactionPermisons();
                            if (!context.mounted) return;
                            context.pushAndRemoveUntilname(Routes.homeScreen);
                          },
                        );
                      },
                      listener: (context, state) async {
                        if (state is LoactionPermissionGranted) {
                          // final SharedPreferences prefs =
                          //     await SharedPreferences.getInstance();
                          // await prefs.setBool('isFirstLaunch', false);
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
                        const SizedBox.shrink();
                        // AllowButtonWidget(
                        //   text: 'Enaple Location Access',
                        //   onpressed: () async {
                        //     await context
                        //         .read<PrayerTimeCubit>()
                        //         .getLoactionPermisons();
                        //     if (!context.mounted) return;
                        //     context.pushReplacementName(Routes.homeScreen);
                        //   },
                        // );
                      },
                    ),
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
