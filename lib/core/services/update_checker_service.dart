import 'dart:convert';
import 'dart:io';

import 'native_adhan_service.dart';

class AppUpdateInfo {
  const AppUpdateInfo({
    required this.latestVersion,
    required this.buildNumber,
    required this.forceUpdate,
    required this.downloadUrl,
    required this.notesAr,
    required this.notesEn,
  });

  final String latestVersion;
  final int buildNumber;
  final bool forceUpdate;
  final String downloadUrl;
  final String notesAr;
  final String notesEn;

  String localizedNotes(bool isArabic) => isArabic ? notesAr : notesEn;
}

class UpdateCheckerService {
  UpdateCheckerService._();

  static const String _versionJsonUrl =
      'https://badri784.github.io/Pray-in-time/version.json';
  static const int _fallbackBuildNumber = 2;
  static bool _hasCheckedThisSession = false;

  static Future<AppUpdateInfo?> checkForUpdate({bool forceCheck = false}) async {
    if (!forceCheck && _hasCheckedThisSession) return null;
    _hasCheckedThisSession = true;

    final HttpClient client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 4);

    try {
      final Uri uri = Uri.parse(
        '$_versionJsonUrl?t=${DateTime.now().millisecondsSinceEpoch}',
      );
      final HttpClientRequest request = await client
          .getUrl(uri)
          .timeout(const Duration(seconds: 5));
      request.headers.set(HttpHeaders.cacheControlHeader, 'no-cache');

      final HttpClientResponse response = await request.close().timeout(
        const Duration(seconds: 5),
      );
      if (response.statusCode != 200) return null;

      final String body = await response
          .transform(utf8.decoder)
          .join()
          .timeout(const Duration(seconds: 5));

      final dynamic decoded = jsonDecode(body);
      if (decoded is! Map<String, dynamic>) return null;

      final int remoteBuildNumber =
          (decoded['build_number'] as num?)?.toInt() ?? 0;
      final String downloadUrl =
          (decoded['download_url'] as String?)?.trim() ?? '';

      if (remoteBuildNumber <= 0 || downloadUrl.isEmpty) return null;

      final int nativeBuild = await NativeAdhanService.getAppBuildNumber();
      final int currentBuild = nativeBuild > 0
          ? nativeBuild
          : _fallbackBuildNumber;

      if (remoteBuildNumber > currentBuild) {
        return AppUpdateInfo(
          latestVersion:
              (decoded['latest_version'] as String?)?.trim() ?? '1.1.0',
          buildNumber: remoteBuildNumber,
          forceUpdate: (decoded['force_update'] as bool?) ?? false,
          downloadUrl: downloadUrl,
          notesAr: (decoded['notes_ar'] as String?)?.trim() ?? '',
          notesEn: (decoded['notes_en'] as String?)?.trim() ?? '',
        );
      }
      return null;
    } catch (_) {
      return null;
    } finally {
      client.close(force: true);
    }
  }
}
