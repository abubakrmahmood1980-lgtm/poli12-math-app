import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Detects whether the app is running on a Smart TV (Android TV / Google TV /
/// Fire TV / Leanback) via a zero-plugin platform channel in MainActivity.kt.
/// Safely returns false on Web / Safari PWA / iOS / Windows.
class DevicePlatformService {
  static const _channel = MethodChannel('com.poli12.poli12_math_app/device');

  static Future<bool> detectSmartTv() async {
    if (kIsWeb) return false;
    try {
      if (defaultTargetPlatform != TargetPlatform.android) return false;
      final res = await _channel.invokeMethod<bool>('isSmartTv');
      return res ?? false;
    } catch (_) {
      return false;
    }
  }
}
