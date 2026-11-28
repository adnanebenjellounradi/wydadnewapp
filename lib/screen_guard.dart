import 'package:flutter/services.dart';

/// Remplace le plugin screen_protector (incompatible avec AGP 9 / Kotlin intégré).
/// Android : FLAG_SECURE via MainActivity. iOS : appels sans effet.
class ScreenGuard {
  static const MethodChannel _ch = MethodChannel('wac/screen_guard');

  static Future<void> preventScreenshotOn() async {
    try { await _ch.invokeMethod('secureOn'); } catch (_) {}
  }

  static Future<void> preventScreenshotOff() async {
    try { await _ch.invokeMethod('secureOff'); } catch (_) {}
  }

  static Future<void> protectDataLeakageWithBlur() async {}
  static Future<void> protectDataLeakageWithBlurOff() async {}
}
