import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/Route/app_router.dart';
import 'core/localization/locale_cubit.dart';
import 'core/theming/theme_cubit.dart';
import 'notification_helper.dart';
import 'pray_in_time.dart';
import 'simble_bloc_ob.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.manual,
    overlays: SystemUiOverlay.values,
  );
  await NotificationHelper.init();
  Bloc.observer = SimbleBlocOb();
  final prefs = await SharedPreferences.getInstance();
  final bool isFirstLaunch = prefs.getBool('isFirstLaunch') ?? true;
  final Locale initialLocale = await LocaleCubit.loadInitialLocale();
  final ThemeMode initialThemeMode = await ThemeCubit.loadInitialThemeMode();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<LocaleCubit>(
          create: (_) => LocaleCubit(initialLocale),
        ),
        BlocProvider<ThemeCubit>(
          create: (_) => ThemeCubit(initialThemeMode),
        ),
      ],
      child: PrayerInTimeApp(
        appRouter: AppRouter(),
        isFirstLaunch: isFirstLaunch,
      ),
    ),
  );
}
