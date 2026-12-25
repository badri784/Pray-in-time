import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../localization/l10n_extension.dart';
import '../theming/app_palette.dart';

/// Launches an external [uri], falling back to the platform default handler
/// and optionally showing an error toast if launching fails.
Future<void> launchExternalUri(
  BuildContext context,
  Uri uri, {
  bool showErrorToast = true,
}) async {
  try {
    final canLaunch = await canLaunchUrl(uri);
    await launchUrl(
      uri,
      mode: canLaunch
          ? LaunchMode.externalApplication
          : LaunchMode.platformDefault,
    );
  } catch (_) {
    if (showErrorToast && context.mounted) {
      context.showAppSnackBar(
        context.l10n.couldNotLaunchAction,
        isError: true,
      );
    }
  }
}
