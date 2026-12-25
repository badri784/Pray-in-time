import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

import '../theming/app_palette.dart';

/// Toast helper extension matching the active [AppPalette] theme.
extension AppToastExtension on BuildContext {
  /// Displays a themed floating toast with an animated countdown timeline.
  void showAppSnackBar(
    String message, {
    bool isError = false,
    ToastificationType? type,
    AlignmentGeometry alignment = Alignment.bottomCenter,
    Duration duration = const Duration(seconds: 3),
  }) {
    final p = palette;
    final ToastificationType resolvedType =
        type ?? (isError ? ToastificationType.error : ToastificationType.success);
    final bool resolvedIsError = resolvedType == ToastificationType.error;
    final Color accentColor = resolvedIsError
        ? Theme.of(this).colorScheme.error
        : p.accent;
    final IconData iconData = switch (resolvedType) {
      ToastificationType.error => Icons.error_outline_rounded,
      ToastificationType.warning => Icons.warning_amber_rounded,
      ToastificationType.info => Icons.info_outline_rounded,
      _ => Icons.check_circle_rounded,
    };

    toastification.dismissAll(delayForAnimation: false);
    toastification.show(
      context: this,
      type: resolvedType,
      style: ToastificationStyle.flat,
      alignment: alignment,
      direction: Directionality.maybeOf(this),
      autoCloseDuration: duration,
      animationDuration: const Duration(milliseconds: 350),
      primaryColor: accentColor,
      backgroundColor: p.card,
      foregroundColor: p.textPrimary,
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(
        color: accentColor.withValues(alpha: p.isDark ? 0.45 : 0.30),
        width: 1.2,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: p.isDark ? 0.35 : 0.08),
          blurRadius: 18,
          offset: const Offset(0, 6),
        ),
      ],
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      showIcon: true,
      icon: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: accentColor.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(iconData, color: accentColor, size: 18),
      ),
      title: Text(
        message,
        style: TextStyle(
          color: p.textPrimary,
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
        ),
      ),
      showProgressBar: true,
      progressBarTheme: ProgressIndicatorThemeData(
        color: accentColor,
        linearTrackColor: accentColor.withValues(alpha: 0.16),
        linearMinHeight: 3.5,
        borderRadius: BorderRadius.circular(999),
      ),
      closeButton: ToastCloseButton(
        showType: CloseButtonShowType.always,
        buttonBuilder: (context, onClose) {
          return IconButton(
            onPressed: onClose,
            icon: Icon(Icons.close_rounded, size: 18, color: p.textMuted),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
            splashRadius: 16,
          );
        },
      ),
      dragToClose: true,
      pauseOnHover: false,
    );
  }
}
