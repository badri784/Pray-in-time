import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_color.dart';
import 'app_palette.dart';

class AppTheme {
  static const SystemUiOverlayStyle lightOverlayStyle = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
  );

  static const SystemUiOverlayStyle darkOverlayStyle = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
  );

  static ThemeData lightTheme([Locale? locale]) {
    final bool isArabic = locale?.languageCode == 'ar';
    final String? fontFamily = isArabic
        ? GoogleFonts.cairo().fontFamily
        : GoogleFonts.spaceGrotesk().fontFamily;

    return ThemeData(
      fontFamily: fontFamily,
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.lightBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.lightBackground,
        foregroundColor: AppColors.lightTextPrimary,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        elevation: 0,
        systemOverlayStyle: lightOverlayStyle,
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.lightEmerald,
        brightness: Brightness.light,
        primary: AppColors.lightEmerald,
        onPrimary: const Color(0xFFFFFFFF),
        secondary: AppColors.lightGold,
        onSecondary: const Color(0xFF000000),
        surface: AppColors.lightSurface,
        onSurface: AppColors.lightTextPrimary,
        tertiary: AppColors.lightNextPrayerRow,
        onTertiary: AppColors.lightTextPrimary,
        error: const Color(0xFFBA1A1A),
        onError: const Color(0xFFFFFFFF),
      ),
      extensions: const <ThemeExtension<dynamic>>[AppPalette.light],
    );
  }

  static ThemeData darkTheme([Locale? locale]) {
    final bool isArabic = locale?.languageCode == 'ar';
    final String? fontFamily = isArabic
        ? GoogleFonts.cairo().fontFamily
        : GoogleFonts.spaceGrotesk().fontFamily;

    return ThemeData(
      fontFamily: fontFamily,
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.darkBackground,
        foregroundColor: AppColors.darkTextPrimary,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        elevation: 0,
        systemOverlayStyle: darkOverlayStyle,
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryEmerald,
        brightness: Brightness.dark,
        primary: AppColors.primaryEmerald,
        onPrimary: const Color(0xFFFFFFFF),
        secondary: AppColors.accentGold,
        onSecondary: const Color(0xFF000000),
        surface: AppColors.darkSurface,
        onSurface: AppColors.darkTextPrimary,
        tertiary: AppColors.darkSurfaceHighlight,
        onTertiary: const Color(0xFFFFFFFF),
        error: const Color(0xFFCF6679),
        onError: const Color(0xFF000000),
      ),
      extensions: const <ThemeExtension<dynamic>>[AppPalette.dark],
    );
  }
}
