import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:toastification/toastification.dart';

import 'core/Route/app_router.dart';
import 'core/Route/route.dart';
import 'core/localization/l10n_extension.dart';
import 'core/localization/locale_cubit.dart';
import 'core/theming/app_palette.dart';
import 'core/theming/app_theme.dart';
import 'core/theming/theme_cubit.dart';

class PrayerInTimeApp extends StatelessWidget {
  const PrayerInTimeApp({
    super.key,
    required this.appRouter,
    required this.isFirstLaunch,
  });

  final AppRouter appRouter;
  final bool isFirstLaunch;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = constraints.maxWidth > 600;
        final designSize = isTablet
            ? const Size(600, 1024)
            : const Size(390, 884);
        return ScreenUtilPlusInit(
          autoRebuild: false,
          designSize: designSize,
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            final Locale initialLocale = context.read<LocaleCubit>().state;
            final ThemeMode initialThemeMode = context.read<ThemeCubit>().state;
            final Brightness platformBrightness = MediaQuery.platformBrightnessOf(
              context,
            );
            final bool initialIsLight =
                initialThemeMode == ThemeMode.light ||
                (initialThemeMode == ThemeMode.system &&
                    platformBrightness == Brightness.light);
            final ThemeData initTheme = initialIsLight
                ? AppTheme.lightTheme(initialLocale)
                : AppTheme.darkTheme(initialLocale);

            return ToastificationWrapper(
              config: const ToastificationConfig(
                alignment: Alignment.bottomCenter,
                animationDuration: Duration(milliseconds: 350),
                maxTitleLines: 3,
              ),
              child: ThemeProvider(
                initTheme: initTheme,
                duration: const Duration(milliseconds: 550),
                builder: (context, myTheme) {
                  return BlocBuilder<LocaleCubit, Locale>(
                    builder: (context, locale) {
                      final ThemeData activeTheme =
                          myTheme.brightness == Brightness.dark
                          ? AppTheme.darkTheme(locale)
                          : AppTheme.lightTheme(locale);
                      final SystemUiOverlayStyle overlayStyle =
                          activeTheme.brightness == Brightness.dark
                          ? AppTheme.darkOverlayStyle
                          : AppTheme.lightOverlayStyle;
                      return AnnotatedRegion<SystemUiOverlayStyle>(
                        value: overlayStyle,
                        child: MaterialApp(
                          debugShowCheckedModeBanner: false,
                          scrollBehavior: const _AppScrollBehavior(),
                          onGenerateTitle: (ctx) => ctx.l10n.appTitle,
                          locale: locale,
                          localizationsDelegates:
                              AppLocalizations.localizationsDelegates,
                          supportedLocales: AppLocalizations.supportedLocales,
                          theme:activeTheme,
                          initialRoute: isFirstLaunch
                              ? Routes.notificationAccess
                              : Routes.homeScreen,
                          onGenerateRoute: appRouter.generateRoute,
                        ),
                      );
                    },
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}

/// Replaces Material 3's [StretchingOverscrollIndicator] with a lightweight
/// [GlowingOverscrollIndicator] so overscrolling does not trigger GPU stretch
/// shader blank frames on Android emulators/Impeller.
class _AppScrollBehavior extends MaterialScrollBehavior {
  const _AppScrollBehavior();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return GlowingOverscrollIndicator(
      axisDirection: details.direction,
      color: context.palette.accent,
      child: child,
    );
  }
}
