// Configuration Firebase (projet « Ticketing » : ticketing-93d64)
// Android : valeurs de android/app/google-services.json (app com.wydad.ticketing).
// Initialisation directe en Dart : pas besoin du plugin Gradle Google Services.
// iOS : à compléter quand l'app iOS sera ajoutée dans Firebase.
import 'dart:io';
import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  /// null : plateforme non configurée (iOS pour l'instant, Windows…)
  static FirebaseOptions? get currentPlatform {
    if (Platform.isAndroid) return android;
    return null;
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyB5GmU64jd-bwUspwNSbBm_9QjSrm3-gFM',
    appId: '1:104191471578:android:a56afa8651af540dae1ae3',
    messagingSenderId: '104191471578',
    projectId: 'ticketing-93d64',
    storageBucket: 'ticketing-93d64.firebasestorage.app',
  );
}
