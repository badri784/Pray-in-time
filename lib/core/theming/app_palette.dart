import 'package:flutter/material.dart';
import 'app_color.dart';

@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.isDark,
    required this.background,
    required this.card,
    required this.cardBorder,
    required this.inputFill,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.divider,
    required this.emerald,
    required this.gold,
    required this.accent,
    required this.iconContainerBg,
    required this.iconContainerFg,
    required this.heroGradientColors,
    required this.heroBorder,
    required this.nextPrayerRowBg,
    required this.nextPrayerRowBorder,
    required this.sheetBg,
  });

  final bool isDark;
  final Color background;
  final Color card;
  final Color cardBorder;
  final Color inputFill;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color divider;
  final Color emerald;
  final Color gold;
  final Color accent;
  final Color iconContainerBg;
  final Color iconContainerFg;
  final List<Color> heroGradientColors;
  final Color heroBorder;
  final Color nextPrayerRowBg;
  final Color nextPrayerRowBorder;
  final Color sheetBg;

  static const AppPalette dark = AppPalette(
    isDark: true,
    background: AppColors.darkBackground,
    card: AppColors.darkCard,
    cardBorder: Color(0x0FFFFFFF),
    inputFill: AppColors.darkBackground,
    textPrimary: Color(0xFFFFFFFF),
    textSecondary: Color(0xB3FFFFFF),
    textMuted: Color(0x66FFFFFF),
    divider: Color(0x0FFFFFFF),
    emerald: AppColors.primaryEmerald,
    gold: AppColors.accentGold,
    accent: AppColors.accentGold,
    iconContainerBg: AppColors.darkSurface,
    iconContainerFg: AppColors.accentGold,
    heroGradientColors: [
      Color(0xff0d0f2f),
      Color(0xff0f1134),
      Color(0xff101239),
      Color(0xff12133e),
      Color(0xff101239),
      Color(0xff0f1134),
      Color(0xff0d0f2f),
    ],
    heroBorder: Colors.transparent,
    nextPrayerRowBg: Color(0x4D2A3A34),
    nextPrayerRowBorder: Colors.transparent,
    sheetBg: AppColors.darkSheet,
  );

  static const AppPalette light = AppPalette(
    isDark: false,
    background: AppColors.lightBackground,
    card: AppColors.lightSurface,
    cardBorder: AppColors.lightBorder,
    inputFill: AppColors.lightBackground,
    textPrimary: AppColors.lightTextPrimary,
    textSecondary: AppColors.lightTextSecondary,
    textMuted: AppColors.lightTextSecondary,
    divider: AppColors.lightDivider,
    emerald: AppColors.lightEmerald,
    gold: AppColors.lightGold,
    accent: AppColors.lightEmerald,
    iconContainerBg: AppColors.lightIconBg,
    iconContainerFg: AppColors.lightEmerald,
    heroGradientColors: [
      AppColors.lightCardStart,
      AppColors.lightCardEnd,
    ],
    heroBorder: AppColors.lightBorder,
    nextPrayerRowBg: AppColors.lightNextPrayerRow,
    nextPrayerRowBorder: AppColors.lightNextPrayerBorder,
    sheetBg: AppColors.lightBackground,
  );

  Color get switchActiveTrack =>
      isDark ? gold.withValues(alpha: 0.48) : accent;

  Color get switchActiveThumb => Colors.white;

  BoxDecoration cardDecoration({
    double radius = 16,
    Color? borderColor,
    double borderWidth = 1,
  }) {
    return BoxDecoration(
      color: card,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: borderColor ?? cardBorder,
        width: borderWidth,
      ),
    );
  }

  RoundedRectangleBorder cardShape({
    double radius = 16,
    Color? borderColor,
    double borderWidth = 1,
  }) {
    return RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: BorderSide(
        color: borderColor ?? cardBorder,
        width: borderWidth,
      ),
    );
  }

  BoxDecoration heroDecoration({double radius = 16}) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(radius),
      border: heroBorder == Colors.transparent
          ? null
          : Border.all(color: heroBorder, width: 1),
      gradient: LinearGradient(
        colors: heroGradientColors,
        begin: isDark ? Alignment.bottomRight : Alignment.topCenter,
        end: isDark ? Alignment.topLeft : Alignment.bottomCenter,
      ),
    );
  }

  @override
  AppPalette copyWith({
    bool? isDark,
    Color? background,
    Color? card,
    Color? cardBorder,
    Color? inputFill,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? divider,
    Color? emerald,
    Color? gold,
    Color? accent,
    Color? iconContainerBg,
    Color? iconContainerFg,
    List<Color>? heroGradientColors,
    Color? heroBorder,
    Color? nextPrayerRowBg,
    Color? nextPrayerRowBorder,
    Color? sheetBg,
  }) {
    return AppPalette(
      isDark: isDark ?? this.isDark,
      background: background ?? this.background,
      card: card ?? this.card,
      cardBorder: cardBorder ?? this.cardBorder,
      inputFill: inputFill ?? this.inputFill,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      divider: divider ?? this.divider,
      emerald: emerald ?? this.emerald,
      gold: gold ?? this.gold,
      accent: accent ?? this.accent,
      iconContainerBg: iconContainerBg ?? this.iconContainerBg,
      iconContainerFg: iconContainerFg ?? this.iconContainerFg,
      heroGradientColors: heroGradientColors ?? this.heroGradientColors,
      heroBorder: heroBorder ?? this.heroBorder,
      nextPrayerRowBg: nextPrayerRowBg ?? this.nextPrayerRowBg,
      nextPrayerRowBorder: nextPrayerRowBorder ?? this.nextPrayerRowBorder,
      sheetBg: sheetBg ?? this.sheetBg,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      isDark: t < 0.5 ? isDark : other.isDark,
      background: Color.lerp(background, other.background, t)!,
      card: Color.lerp(card, other.card, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
      inputFill: Color.lerp(inputFill, other.inputFill, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      emerald: Color.lerp(emerald, other.emerald, t)!,
      gold: Color.lerp(gold, other.gold, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      iconContainerBg: Color.lerp(iconContainerBg, other.iconContainerBg, t)!,
      iconContainerFg: Color.lerp(iconContainerFg, other.iconContainerFg, t)!,
      heroGradientColors:
          t < 0.5 ? heroGradientColors : other.heroGradientColors,
      heroBorder: Color.lerp(heroBorder, other.heroBorder, t)!,
      nextPrayerRowBg: Color.lerp(nextPrayerRowBg, other.nextPrayerRowBg, t)!,
      nextPrayerRowBorder:
          Color.lerp(nextPrayerRowBorder, other.nextPrayerRowBorder, t)!,
      sheetBg: Color.lerp(sheetBg, other.sheetBg, t)!,
    );
  }
}

extension AppPaletteExtension on BuildContext {
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.dark;

  void showAppSnackBar(String message) {
    final p = palette;
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(color: p.textPrimary, fontSize: 13),
        ),
        backgroundColor: p.card,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: p.gold.withValues(alpha: 0.35)),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
