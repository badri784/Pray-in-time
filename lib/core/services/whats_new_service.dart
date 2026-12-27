import 'package:shared_preferences/shared_preferences.dart';

import 'native_adhan_service.dart';

/// Tracks which build number the user last acknowledged so the post-update
/// guide only appears once per update for existing users (never on fresh
/// onboarding).
class WhatsNewService {
  WhatsNewService._();

  static const String _lastSeenBuildKey = 'last_seen_build_number';
  static const int _fallbackBuildNumber = 2;

  static Future<int> _resolveCurrentBuild() async {
    final int nativeBuild = await NativeAdhanService.getAppBuildNumber();
    return nativeBuild > 0 ? nativeBuild : _fallbackBuildNumber;
  }

  /// Marks the current build as seen (called after onboarding completes and
  /// whenever the What's New sheet is shown).
  static Future<void> markCurrentBuildSeen() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final int currentBuild = await _resolveCurrentBuild();
    await prefs.setInt(_lastSeenBuildKey, currentBuild);
  }

  /// Returns true only when an existing user opens a newer build than the one
  /// they previously saw.
  static Future<bool> shouldShowWhatsNew() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool isFirstLaunch = prefs.getBool('isFirstLaunch') ?? true;
    if (isFirstLaunch) return false;

    final int currentBuild = await _resolveCurrentBuild();
    final int? lastSeenBuild = prefs.getInt(_lastSeenBuildKey);
    return lastSeenBuild == null || lastSeenBuild < currentBuild;
  }
}
