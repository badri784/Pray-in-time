import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../../../core/Route/route.dart';
import '../../../../core/helper/extensionss.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theming/app_palette.dart';
import '../../../../core/theming/app_theme.dart';
import '../../../../notification_helper.dart';
import 'widget/allow_notification_button.dart';
import 'widget/notification_access_background.dart';
import 'widget/notification_access_header.dart';
import 'widget/notification_access_texts.dart';

class NotificationAccess extends StatelessWidget {
  const NotificationAccess({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: p.isDark ? AppTheme.darkOverlayStyle : AppTheme.lightOverlayStyle,
      child: Scaffold(
        backgroundColor: p.isDark ? const Color(0xff090b15) : p.background,
        body: Container(
          decoration: p.isDark
              ? const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xff090b15), Color(0xff131215)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                )
              : null,
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const NotificationAccessHeader(),
                  const Expanded(
                    child: Center(
                      child: NotificationAccessBackground(),
                    ),
                  ),
                  const NotificationAccessTexts(),
                  Gap(24.h),
                  AllowButtonWidget(
                    text: l10n.allowNotificationsButton,
                    onpressed: () async {
                      try {
                        await NotificationHelper.init();
                        await NotificationHelper.requestPermission();
                      } catch (e) {
                        if (context.mounted) {
                          showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: Text(
                                l10n.notificationPermissionError(
                                  e.toString(),
                                ),
                              ),
                              actions: [
                                IconButton(
                                  onPressed: () {
                                    context.pop();
                                  },
                                  icon: const Icon(Icons.done),
                                ),
                              ],
                            ),
                          );
                        }
                      }
                      if (!context.mounted) {
                        return;
                      }
                      context.pushReplacementName(Routes.locationAccess);
                    },
                  ),
                  Gap(32.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
