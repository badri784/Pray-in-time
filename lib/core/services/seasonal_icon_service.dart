import 'package:dynamic_app_icon_flutter_plus/dynamic_app_icon_flutter_plus.dart';
import 'package:hijri_date/hijri.dart';

/// Automatically switches the app launcher icon between Default, Ramadan, and
/// Eid based on the current Hijri calendar date.
class SeasonalIconService {
  SeasonalIconService._();

  static const String ramadanIcon = 'ramadan';
  static const String eidIcon = 'eid';

  /// Returns the expected alternate icon alias for [hijriDate]:
  /// - `'ramadan'` throughout Ramadan (month 9)
  /// - `'eid'` during Eid al-Fitr (1-3 Shawwal) & Eid al-Adha (10-13 Dhul-Hijjah)
  /// - `null` (default icon) for the rest of the year
  static String? resolveIconForHijriDate(HijriDate hijriDate) {
    if (hijriDate.hMonth == 9) return ramadanIcon;
    if (hijriDate.hMonth == 10 &&
        hijriDate.hDay >= 1 &&
        hijriDate.hDay <= 3) {
      return eidIcon;
    }
    if (hijriDate.hMonth == 12 &&
        hijriDate.hDay >= 10 &&
        hijriDate.hDay <= 13) {
      return eidIcon;
    }
    return null;
  }

  /// Queues a launcher icon update if today's Hijri date calls for a different
  /// icon than what is currently active. Swapping is deferred until background
  /// so OEM launchers do not close the app while foregrounded.
  static Future<void> syncSeasonalAppIcon() async {
    try {
      final bool supported =
          await DynamicAppIconFlutterPlus.supportsAlternateIcons;
      if (!supported) return;

      final String? targetIcon = resolveIconForHijriDate(HijriDate.now());
      final String? currentIcon =
          await DynamicAppIconFlutterPlus.getAlternateIconName();

      if (currentIcon == targetIcon) return;

      if (targetIcon != null) {
        final List<String> available =
            await DynamicAppIconFlutterPlus.getAvailableIcons();
        if (!available.contains(targetIcon)) return;
      }

      await DynamicAppIconFlutterPlus.setAlternateIconName(
        targetIcon,
        showAlert: false,
        deferUntilBackground: true,
      );
    } catch (_) {}
  }

  /// Applies any queued seasonal icon swap when the app enters the background.
  static Future<void> applyPendingIcon() async {
    try {
      await DynamicAppIconFlutterPlus.applyPendingIcon();
    } catch (_) {}
  }
}
