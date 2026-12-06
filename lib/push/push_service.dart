// Notifications push (Firebase Cloud Messaging)
//   • jeton FCM : PushService.token → envoyé à la connexion (champ « fcmtoken »)
//   • écouteurs : message reçu appli ouverte / en arrière-plan / appli fermée, clic sur la notification
//   • chaque message est rangé dans NotifStore (cloche de l'accueil + compteur)
// Sans configuration Firebase (google-services.json / GoogleService-Info.plist) : tout est ignoré sans erreur.
import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../secure/secure_store.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'notif_store.dart';
import '../firebase_options.dart';
import 'notifications_page.dart';

/// Navigateur de l'appli (ouvre les notifications depuis un clic sur une notif)
final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

NotifItem _toItem(RemoteMessage m) => NotifItem(
      id: m.messageId ?? '${DateTime.now().microsecondsSinceEpoch}',
      title: m.notification?.title ?? '${m.data['title'] ?? ''}',
      body: m.notification?.body ?? '${m.data['body'] ?? m.data['message'] ?? ''}',
      data: Map<String, dynamic>.from(m.data),
      date: m.sentTime ?? DateTime.now(),
    );

/// Message reçu appli en arrière-plan ou fermée (isolate séparé)
@pragma('vm:entry-point')
Future<void> firebaseBackgroundHandler(RemoteMessage m) async {
  try {
    final opts = DefaultFirebaseOptions.currentPlatform;
    if (opts != null) await Firebase.initializeApp(options: opts);
    await NotifStore.add(_toItem(m));
  } catch (_) {}
}

class PushService {
  static const _prefKey = 'fcm_token';
  static String? token;
  static bool _ready = false;

  /// FCM : Android et iOS uniquement (pas Windows)
  static bool get _supported => Platform.isAndroid || Platform.isIOS;

  /// À appeler au démarrage (main), avant runApp
  static Future<void> init() async {
    await NotifStore.load();
    // Retour au premier plan : relit les notifs reçues pendant que l'appli était en arrière-plan
    WidgetsBinding.instance.addObserver(_ResumeReload());
    if (!_supported) return;
    final opts = DefaultFirebaseOptions.currentPlatform;
    if (opts == null) return; // plateforme pas encore configurée (iOS)
    try {
      await Firebase.initializeApp(options: opts);
    } catch (e) {
      debugPrint('Firebase non configuré : $e');
      return;
    }
    _ready = true;
    final fm = FirebaseMessaging.instance;
    FirebaseMessaging.onBackgroundMessage(firebaseBackgroundHandler);

    // Autorisation (iOS, Android 13+) — seulement si le client n'a pas coupé les notifs
    if (await enabled()) {
      try {
        await fm.requestPermission(alert: true, badge: true, sound: true);
        // iOS : bannière aussi quand l'appli est ouverte
        await fm.setForegroundNotificationPresentationOptions(alert: true, badge: true, sound: true);
      } catch (_) {}
    }

    // Jeton FCM (gardé pour la prochaine connexion)
    try {
      token = await fm.getToken();
      await _saveToken(token);
      debugPrint('FCM token : $token');
    } catch (e) {
      debugPrint('FCM getToken : $e');
    }
    fm.onTokenRefresh.listen((t) {
      token = t;
      _saveToken(t);
      registerToken(); // nouveau jeton → serveur
    });
    // Client déjà connecté : jeton (re)déclaré au serveur à chaque démarrage
    registerToken();

    // Appli ouverte : message rangé + bannière dans l'appli, puis liste resynchronisée avec l'API
    FirebaseMessaging.onMessage.listen((m) async {
      final n = _toItem(m);
      await NotifStore.add(n);
      if (await enabled()) _showBanner(n);
      NotifStore.load();
    });

    // Clic sur une notification (appli en arrière-plan)
    FirebaseMessaging.onMessageOpenedApp.listen((m) async {
      await NotifStore.add(_toItem(m));
      _openList();
    });

    // Appli lancée par un clic sur une notification
    final initial = await fm.getInitialMessage();
    if (initial != null) {
      await NotifStore.add(_toItem(initial));
      WidgetsBinding.instance.addPostFrameCallback((_) => Future.delayed(const Duration(seconds: 4), _openList));
    }
  }

  static String get platform => Platform.isIOS ? 'ios' : 'android';

  static const enabledPref = 'notif_push';

  /// Réglage Profil › Notifications › « Notifications push sur ce téléphone » (activé par défaut)
  static Future<bool> enabled() async {
    final p = await SharedPreferences.getInstance();
    return p.getBool(enabledPref) ?? true;
  }

  /// Active / coupe les notifications push de ce téléphone.
  ///   • coupé : jeton retiré du serveur (POST /fcm-token/remove) et supprimé chez Firebase → plus rien n'arrive
  ///   • activé : autorisation redemandée, nouveau jeton déclaré au serveur
  /// Renvoie l'état réellement appliqué (false si l'utilisateur refuse l'autorisation du téléphone).
  static Future<bool> setEnabled(bool on) async {
    final p = await SharedPreferences.getInstance();
    if (!on) {
      await unregisterToken();
      if (_ready) {
        try {
          await FirebaseMessaging.instance.deleteToken();
        } catch (_) {}
      }
      token = null;
      await p.remove(_prefKey);
      await p.setBool(enabledPref, false);
      return false;
    }
    await p.setBool(enabledPref, true);
    if (!_ready) return true; // Firebase indisponible ici (Windows…) : réglage seul
    try {
      final s = await FirebaseMessaging.instance.requestPermission(alert: true, badge: true, sound: true);
      if (s.authorizationStatus == AuthorizationStatus.denied) {
        await p.setBool(enabledPref, false);
        return false;
      }
      token = await FirebaseMessaging.instance.getToken();
      await _saveToken(token);
    } catch (_) {}
    await registerToken();
    return true;
  }

  static const _api = 'https://ticketing.ma/api/customer/fcm-token';

  /// POST /api/customer/fcm-token {fcm_token, platform, device_id} — client connecté
  static Future<void> registerToken() async {
    if (!await enabled()) return; // notifications push coupées dans le profil
    final auth = await TokenStore.read();
    final t = await currentToken();
    if (auth == null || auth.isEmpty || t.isEmpty) return;
    final p = await SharedPreferences.getInstance();
    try {
      final r = await http
          .post(Uri.parse(_api),
              headers: {'Authorization': 'Bearer $auth', 'Accept': 'application/json', 'Content-Type': 'application/json'},
              body: jsonEncode({'fcm_token': t, 'platform': platform, 'device_id': p.getString('deviceIdPrefrences')}))
          .timeout(const Duration(seconds: 13));
      debugPrint('FCM token → serveur : ${r.statusCode}');
    } catch (_) {}
  }

  /// POST /api/customer/fcm-token/remove — déconnexion : ce téléphone ne reçoit plus les notifs du compte
  static Future<void> unregisterToken() async {
    final auth = await TokenStore.read();
    final t = await currentToken();
    if (auth == null || auth.isEmpty || t.isEmpty) return;
    try {
      await http
          .post(Uri.parse('$_api/remove'),
              headers: {'Authorization': 'Bearer $auth', 'Accept': 'application/json', 'Content-Type': 'application/json'},
              body: jsonEncode({'fcm_token': t}))
          .timeout(const Duration(seconds: 8));
    } catch (_) {}
  }

  static Future<void> _saveToken(String? t) async {
    if (t == null || t.isEmpty) return;
    final p = await SharedPreferences.getInstance();
    await p.setString(_prefKey, t);
  }

  /// Jeton FCM à envoyer au serveur (champ « fcmtoken » de la connexion)
  static Future<String> currentToken() async {
    if (token != null && token!.isNotEmpty) return token!;
    if (_ready) {
      try {
        token = await FirebaseMessaging.instance.getToken();
        await _saveToken(token);
      } catch (_) {}
    }
    if (token != null && token!.isNotEmpty) return token!;
    final p = await SharedPreferences.getInstance();
    return p.getString(_prefKey) ?? '';
  }

  static void _openList() {
    final nav = appNavigatorKey.currentState;
    if (nav == null) return;
    nav.push(MaterialPageRoute(builder: (_) => const NotificationsPage()));
  }

  static void _showBanner(NotifItem n) {
    final ctx = appNavigatorKey.currentContext;
    if (ctx == null) return;
    final messenger = ScaffoldMessenger.maybeOf(ctx);
    if (messenger == null) return;
    messenger.showSnackBar(SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: const Color(0xFF3A050C),
      duration: const Duration(seconds: 5),
      // Toute la bannière est cliquable (pas seulement la flèche)
      content: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          messenger.hideCurrentSnackBar();
          _openList();
        },
        child: Row(children: [
        const Icon(Icons.notifications_active_rounded, color: Colors.white, size: 20),
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            if (n.title.isNotEmpty)
              Text(n.title, style: const TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w700, color: Colors.white)),
            if (n.body.isNotEmpty)
              Text(n.body, maxLines: 2, overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontFamily: 'Inter', fontSize: 12.5, color: Colors.white70)),
          ]),
        ),
        const Icon(Icons.chevron_right_rounded, color: Colors.white70, size: 22),
      ]),
      ),
    ));
  }
}

class _ResumeReload with WidgetsBindingObserver {
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) NotifStore.load();
  }
}
