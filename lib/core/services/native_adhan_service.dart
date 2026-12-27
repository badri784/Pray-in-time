import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class NativeAdhanService {
  NativeAdhanService._();

  static const MethodChannel _channel = MethodChannel(
    'com.example.pray_in_time/adhan_alarm',
  );

  static VoidCallback? _onPreviewCompleted;
  static bool _handlerRegistered = false;

  static void setOnPreviewCompleted(VoidCallback? callback) {
    _onPreviewCompleted = callback;
    if (!_handlerRegistered) {
      _handlerRegistered = true;
      _channel.setMethodCallHandler((MethodCall call) async {
        if (call.method == 'onPreviewCompleted') {
          _onPreviewCompleted?.call();
        }
      });
    }
  }

  static Future<void> scheduleAdhan({
    required int id,
    required String prayerName,
    required DateTime scheduledTime,
  }) async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    await _channel.invokeMethod<bool>('scheduleAdhan', <String, dynamic>{
      'id': id,
      'prayerName': prayerName,
      'epochMillis': scheduledTime.millisecondsSinceEpoch,
    });
  }

  static Future<void> cancelAdhan(int id) async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    await _channel.invokeMethod<bool>('cancelAdhan', <String, dynamic>{
      'id': id,
    });
  }

  static Future<void> stopAdhan() async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    await _channel.invokeMethod<bool>('stopAdhan');
  }

  static Future<void> playAdhanNow({String prayerName = 'الصلاة'}) async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    await _channel.invokeMethod<bool>('playAdhanNow', <String, dynamic>{
      'prayerName': prayerName,
    });
  }

  static Future<void> previewAdhan(String soundKey) async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    await _channel.invokeMethod<bool>('previewAdhan', <String, dynamic>{
      'soundKey': soundKey,
    });
  }

  static Future<void> stopPreview() async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    await _channel.invokeMethod<bool>('stopPreview');
  }

  static Future<void> updateWidgets() async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    try {
      await _channel.invokeMethod<bool>('updateWidgets');
    } catch (_) {}
  }

  static Future<int> getAppBuildNumber() async {
    if (defaultTargetPlatform != TargetPlatform.android) return 0;
    try {
      final int? value = await _channel.invokeMethod<int>('getAppBuildNumber');
      return value ?? 0;
    } catch (_) {
      return 0;
    }
  }
}
