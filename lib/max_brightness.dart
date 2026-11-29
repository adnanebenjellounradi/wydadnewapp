// Luminosité de l'écran au maximum tant qu'une page de QR code est affichée
// (billet, QR du profil). Rétablie à la sortie de la page ; remise au maximum
// au retour dans l'app. Android / iOS uniquement.
import 'dart:io' show Platform;

import 'package:flutter/widgets.dart';
import 'package:screen_brightness/screen_brightness.dart';

class MaxBrightness extends StatefulWidget {
  final Widget child;
  const MaxBrightness({Key? key, required this.child}) : super(key: key);

  /// Met la luminosité de l'app au maximum (sans effet hors mobile)
  static Future<void> on() async {
    if (!(Platform.isAndroid || Platform.isIOS)) return;
    try {
      await ScreenBrightness.instance.setApplicationScreenBrightness(1.0);
    } catch (e) {
      debugPrint('[MaxBrightness] $e');
    }
  }

  /// Rend la main à la luminosité du système
  static Future<void> off() async {
    if (!(Platform.isAndroid || Platform.isIOS)) return;
    try {
      await ScreenBrightness.instance.resetApplicationScreenBrightness();
    } catch (e) {
      debugPrint('[MaxBrightness] $e');
    }
  }

  @override
  State<MaxBrightness> createState() => _MaxBrightnessState();
}

class _MaxBrightnessState extends State<MaxBrightness> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    MaxBrightness.on();
    // Encore une fois après l'animation d'ouverture de la page
    WidgetsBinding.instance.addPostFrameCallback((_) => MaxBrightness.on());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) MaxBrightness.on();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    MaxBrightness.off();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
