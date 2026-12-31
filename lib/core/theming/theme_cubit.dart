import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/native_adhan_service.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(super.initialMode);

  static const String prefKey = 'app_theme_mode';

  static Future<ThemeMode> loadInitialThemeMode() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? saved = prefs.getString(prefKey);
    if (saved == 'light') return ThemeMode.light;
    if (saved == 'dark') return ThemeMode.dark;
    return ThemeMode.system;
  }

  bool get isLight {
    if (state == ThemeMode.light) return true;
    if (state == ThemeMode.dark) return false;
    return WidgetsBinding.instance.platformDispatcher.platformBrightness ==
        Brightness.light;
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (state == mode) return;
    emit(mode);
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(prefKey, mode == ThemeMode.light ? 'light' : 'dark');
    await NativeAdhanService.updateWidgets();
  }

  Future<void> toggleTheme() async {
    await setThemeMode(isLight ? ThemeMode.dark : ThemeMode.light);
  }
}
