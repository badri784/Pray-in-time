import 'package:shared_preferences/shared_preferences.dart';

import '../../l10n/app_localizations.dart';

class AdhanSound {
  const AdhanSound({required this.id});

  final String id;

  static const String prefKey = 'selected_adhan_sound';
  static const String defaultId = 'alarm';

  static const List<AdhanSound> all = [
    AdhanSound(id: 'alarm'),
    AdhanSound(id: 'adhan_gazy'),
    AdhanSound(id: 'nasser_elkatame'),
    AdhanSound(id: 'adhan_naqshbandi'),
  ];

  static AdhanSound byId(String? id) {
    for (final sound in all) {
      if (sound.id == id) return sound;
    }
    return all.first;
  }

  String localizedName(AppLocalizations l10n) {
    switch (id) {
      case 'adhan_gazy':
        return l10n.adhanSoundGazy;
      case 'nasser_elkatame':
        return l10n.adhanSoundQatami;
      case 'adhan_naqshbandi':
        return l10n.adhanSoundNaqshbandi;
      default:
        return l10n.adhanSoundDefault;
    }
  }

  String localizedSubtitle(AppLocalizations l10n) {
    switch (id) {
      case 'adhan_gazy':
        return l10n.adhanSoundGazySubtitle;
      case 'nasser_elkatame':
        return l10n.adhanSoundQatamiSubtitle;
      case 'adhan_naqshbandi':
        return l10n.adhanSoundNaqshbandiSubtitle;
      default:
        return l10n.adhanSoundDefaultSubtitle;
    }
  }

  static Future<String> loadSelectedId() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? saved = prefs.getString(prefKey);
    return byId(saved).id;
  }

  static Future<void> saveSelectedId(String id) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(prefKey, byId(id).id);
  }
}
