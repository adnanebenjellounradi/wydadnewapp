// Configuration Firebase (projet « Ticketing » : ticketing-93d64)
// Cette appli : ma.wydad.ticketing — distincte de l'appli Play Store « Wydad Ticketing » (com.wydad.ticketing),
// qui a sa propre app Firebase et son propre google-services.json.
// Initialisation directe en Dart : pas besoin du plugin Gradle Google Services.
// iOS : app Apple « ma.wydad.ticketing » enregistrée dans Firebase (clé APNs à déposer dans Cloud Messaging).
import 'dart:io';
import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  /// null : plateforme non configurée (iOS pour l'instant, Windows…)
  static FirebaseOptions? get currentPlatform {
    if (Platform.isAndroid) return android;
    if (Platform.isIOS) return ios;
    return null;
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyB5GmU64jd-bwUspwNSbBm_9QjSrm3-gFM',
    appId: '1:104191471578:android:0afb15340f94ff41ae1ae3',
    messagingSenderId: '104191471578',
    projectId: 'ticketing-93d64',
    storageBucket: 'ticketing-93d64.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDN-mLM9RlNG5w4X1d2aWCaYtVvte-jskw',
    appId: '1:104191471578:ios:51cc3206674a9636ae1ae3',
    messagingSenderId: '104191471578',
    projectId: 'ticketing-93d64',
    storageBucket: 'ticketing-93d64.firebasestorage.app',
    iosBundleId: 'ma.wydad.ticketing',
  );
}
