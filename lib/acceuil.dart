import 'ticketplace/pay_config.dart';
import 'dart:async';
import 'dart:math' as math;
import 'push/notif_store.dart';
import 'winners_page.dart';
import 'push/notifications_page.dart';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'prefs_keep.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'l10n/app_localizations.dart';
import 'package:country_flags/country_flags.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'bottomnavigation.dart';
import 'wallet/wallet_service.dart';
import 'l10n/l10n_global.dart';
import 'ticketplace/tp_ui.dart' show tpFont, tpTitleFont, tpTitleFs, tpEventImage, tpEventDate;
import 'ordersofoneevent.dart';
import 'url_webview.dart';
import 'tp_dialog.dart';
import 'ticket_rules.dart';
import 'api_cache.dart'; // ⚠️ adapte au nom réel du fichier qui contient OrdersOfOneEventPage
import 'sale_closed_dialog.dart';

const String kMediaBase = 'https://quizzbackoff.ma';

/// Délai max d'attente d'une API : au-delà, la section correspondante est masquée.
const Duration kApiTimeout = Duration(seconds: 13);

/// Cache de l'accueil : réglages de l'organisation et paramètres (pas le wallet ni les événements)
const Duration kHomeCacheTtl = Duration(minutes: 45);

String mediaUrl(String? path) {
  if (path == null || path.trim().isEmpty) return '';
  final s = path.trim();
  // Toujours en https (une URL http:// de l'API est passée en https://)
  if (s.startsWith('http://')) return 'https://${s.substring(7)}';
  if (s.startsWith('https://')) return s;
  return '$kMediaBase$s';
}

// ─── Palette maquette ─────────────────────────────────────────
const _bgTop = Color(0xFF4A0710);
const _bgMid = Color(0xFF23030A);
const _bgBot = Color(0xFF120104);
const _yellow = Color(0xFFFEE15A);
const _gold = Color(0xFFFFC97A);
const _redAccent = Color(0xFFA8161F);
const _ink = Color(0xFF120104);

class AcceuilPage extends StatefulWidget {
  final String token;
  final String? organizationId;
  final VoidCallback toggleTheme;
  final Function(String) setLanguage;
  final bool isDarkMode;
  final String currentLocale;

  AcceuilPage({
    Key? key,
    required this.token,
    this.organizationId,
    required this.toggleTheme,
    required this.setLanguage,
    required this.isDarkMode,
    required this.currentLocale,
  }) : super(key: key);

  @override
  _AcceuilPageState createState() => _AcceuilPageState();
}

class _AcceuilPageState extends State<AcceuilPage> with WidgetsBindingObserver {
  String userName = '';
  String userLastName = '';
  String userImage = '';
  String userId = '';
  String userEmail = '';
  Map<String, dynamic>? organizationSettings;
  Map<String, dynamic>? organizationData;
  bool isLoading = false;
  bool get isLoggedIn => widget.token.isNotEmpty;

  double _walletBalance = 0;
  /// Wallet existant (téléphone vérifié ou PIN défini) — sinon « Créer mon Wydad Pay » au lieu de 0,00 MAD
  bool _hasWallet = false;
  bool _walletLoading = true; // squelette sur le solde tant qu'il n'est pas chargé
  bool _eventsLoading = true; // squelette sur la partie événements
  /// true si l'API wallet n'a pas répondu à temps → carte Wydad Pay masquée
  bool _walletUnavailable = false;

  bool _isUnderMaintenance = false;
  bool _shouldUpdateVersion = false;
  String? _versionRequired;
  String _currentAppVersion = '';
  bool _isSupportActivated = true;

  // Events (2 derniers events, issus de l'API ticketing)
  List<Map<String, dynamic>> _homeEvents = [];

  // Actus
  String? _firstActuTitle;
  String? _firstActuImage;
  String? _firstActuUrlBtn;
  String? _secondActuTitle;
  String? _secondActuImage;
  String? _secondActuUrlBtn;

  bool _initialOrgCheckDone = false;

  // Chargement complet de l'accueil (écran WacLoader avec pourcentage)
  bool _homeReady = false;
  int _loadDone = 0;
  int _loadTotal = 1;
  double get _loadProgress => _loadTotal <= 0 ? 1 : (_loadDone / _loadTotal).clamp(0.0, 1.0);

  final Color primary = const Color(0xFFA8161F);

  AppLocalizations get l10n => AppLocalizations.of(context)!;

  /// S'il y a au moins un event → slider events en hero.
  /// Sinon → hero actu.
  bool get _showEventsFirst => _homeEvents.isNotEmpty;

  bool get _hasFirstActu =>
      (_firstActuTitle?.trim().isNotEmpty ?? false) ||
          (_firstActuImage?.trim().isNotEmpty ?? false);

  bool get _hasSecondActu =>
      (_secondActuTitle?.trim().isNotEmpty ?? false) ||
          (_secondActuImage?.trim().isNotEmpty ?? false);

  /// availabilityactualite (réglages de l'organisation) : false → section actualités masquée
  bool _actuAvailable = true;

  /// La bannière actus.png est toujours dans le swiper : seule la dispo de l'organisation compte
  bool get _hasAnyActu => _actuAvailable;

  /// Liste des actus à afficher dans le swiper (url vide si l'API n'en renvoie pas)
  List<Map<String, String>> get _actuItems {
    final items = <Map<String, String>>[];
    if (_hasFirstActu) {
      items.add({
        'title': _firstActuTitle ?? '',
        'image': _firstActuImage ?? '',
        'url': (_firstActuUrlBtn ?? '').trim(),
      });
    }
    if (_hasSecondActu) {
      items.add({
        'title': _secondActuTitle ?? '',
        'image': _secondActuImage ?? '',
        'url': (_secondActuUrlBtn ?? '').trim(),
      });
    }
    // Dernière slide : bannière « Actualités » (assets/actus.png) → page des news
    items.add({'type': 'banner', 'title': '', 'image': 'assets/actus.png', 'url': ''});
    return items;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _bootstrap();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Exécute une étape du chargement et fait avancer le pourcentage.
  /// Une étape qui échoue ou qui traîne (> 8 s) est simplement ignorée : l'accueil s'ouvre quand même.
  Future<void> _step(Future<void> Function() task) async {
    try {
      await task().timeout(const Duration(seconds: 8));
    } catch (e) {
      debugPrint('Accueil : étape de chargement ignorée ($e)');
    } finally {
      if (mounted) setState(() => _loadDone++);
    }
  }

  Future<void> _bootstrap() async {
    final logged = isLoggedIn;
    // (appelé depuis initState : pas de setState ici)
    if (!logged) _walletLoading = false;
    _loadDone = 0;
    // version + organisation + events (+ utilisateur, paramètres, wallet) ; les images s'ajoutent ensuite
    _loadTotal = 3 + (logged ? 3 : 0);
    // Sécurité : on n'attend jamais plus de 15 s, quoi qu'il arrive
    Timer(const Duration(seconds: 15), () {
      if (mounted && (!_homeReady || !_initialOrgCheckDone)) {
        setState(() {
          _initialOrgCheckDone = true;
          _homeReady = true;
        });
      }
    });

    await _step(() async {
      try {
        final packageInfo = await PackageInfo.fromPlatform();
        _currentAppVersion = packageInfo.version;
      } catch (_) {
        _currentAppVersion = '';
      }
    });

    // L'accueil s'affiche tout de suite ; événements et solde ont leur propre squelette
    if (mounted) setState(() => _homeReady = true);

    // Maintenance / mise à jour : on décide sur les réglages FRAIS du serveur (pas sur un cache
    // qui peut dater de 45 min), sinon l'écran « Mise à jour requise » pouvait s'afficher puis
    // laisser place à l'accueil. Cache seulement si le serveur ne répond pas (6 s).
    Map<String, dynamic>? org;
    await _step(() async {
      org = await _fetchOrganizationData().timeout(const Duration(seconds: 6), onTimeout: () => null);
    });
    if (org == null) await _step(() async => await _fetchOrganizationData(useCache: true));
    if (!mounted) return;
    setState(() => _initialOrgCheckDone = true);

    if (_isBlocked) {
      setState(() {
        _eventsLoading = false;
        _walletLoading = false;
      });
      return;
    }

    await Future.wait([
      _step(_fetchHomeEvents),
      if (logged) _step(_loadUserData),
      if (logged) _step(() => _fetchOrganizationSettings(useCache: true)),
      if (logged) _step(_loadWalletBalance),
    ]);

    if (mounted) {
      setState(() {
        _loadDone = _loadTotal;
        _homeReady = true;
      });
    }
  }

  /// Précharge les images de l'accueil (matchs, actus, visuels) pour un affichage complet d'un coup
  Future<void> _precacheHomeImages() async {
    if (!mounted) return;
    final network = <String>{
      for (final e in _homeEvents) tpEventImage(e) ?? '',
      for (final a in _actuItems)
        if (a['type'] != 'banner') a['image'] ?? '',
    }..removeWhere((u) => u.isEmpty);
    const assets = [
      'assets/home_hero.jpg',
      'assets/wac_crest.png',
      'assets/home_wallet.jpg',
      'assets/home_ticketplace.jpg',
      'assets/home_store_1.jpg',
      'assets/home_fanzone.jpg',
      'assets/home_wacbrand.jpg',
      'assets/placeholder.jpg',
      'assets/actus.png',
    ];
    setState(() => _loadTotal += network.length + assets.length);
    await Future.wait([
      for (final u in network)
        _step(() => precacheImage(NetworkImage(u), context, onError: (_, __) {})),
      for (final a in assets) _step(() => precacheImage(AssetImage(a), context, onError: (_, __) {})),
    ]);
  }

  bool get _isBlocked => _isUnderMaintenance || _isUpdateRequired;

  /// Mise à jour requise : activée dans les réglages ET version installée plus ancienne que versionrequired
  bool get _isUpdateRequired {
    if (!_shouldUpdateVersion) return false;
    if (_versionRequired == null || _versionRequired!.trim().isEmpty) return true;
    if (_currentAppVersion.trim().isEmpty) return false; // version inconnue : on ne bloque pas
    return _compareVersions(_normalizeVersion(_currentAppVersion), _normalizeVersion(_versionRequired!)) < 0;
  }

  /// Compare « 28.0.0 » / « 28.1 » numériquement (−1, 0, 1)
  static int _compareVersions(String a, String b) {
    List<int> parts(String v) => v.split(RegExp(r'[.+-]')).map((x) => int.tryParse(x) ?? 0).toList();
    final x = parts(a), y = parts(b);
    for (var i = 0; i < 3; i++) {
      final d = (i < x.length ? x[i] : 0) - (i < y.length ? y[i] : 0);
      if (d != 0) return d < 0 ? -1 : 1;
    }
    return 0;
  }

  String _normalizeVersion(String v) =>
      v.trim().toLowerCase().replaceFirst(RegExp(r'^v'), '');

  @override
  void didUpdateWidget(AcceuilPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.currentLocale != oldWidget.currentLocale) setState(() {});
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      userName = prefs.getString('user_name') ?? '';
      userLastName = prefs.getString('user_last_name') ?? '';
      userImage = prefs.getString('user_image') ?? '';
      userId = prefs.getString('user_id') ?? '';
      userEmail = (prefs.getString('user_email') ?? '').trim();
    });
  }

  Future<void> _loadWalletBalance() async {
    if (!isLoggedIn) return;
    setState(() => _walletLoading = true);
    try {
      final wallet = await WalletService.getWalletInfo(widget.token).timeout(kApiTimeout);
      if (!mounted) return;
      setState(() {
        _walletBalance = (wallet?['balance'] as num?)?.toDouble() ?? 0;
        // même règle que Wydad Pay (WpCtx.hasWallet)
        _hasWallet = wallet != null && (wallet['is_verified'] == true || wallet['pin_set'] == true);
        _walletLoading = false;
        _walletUnavailable = false;
      });
    } on TimeoutException {
      if (!mounted) return;
      setState(() {
        _walletLoading = false;
        _walletUnavailable = true;
      });
    } catch (e) {
      print("Error loading wallet: $e");
      if (!mounted) return;
      setState(() => _walletLoading = false);
    }
  }

  /// Paramètres (boutique…). [useCache] : réutilise la réponse de moins de 45 min (chargement de l'accueil).
  Future<void> _fetchOrganizationSettings({bool useCache = false}) async {
    if (useCache) {
      final cached = await ApiCache.get('org_settings_20', kHomeCacheTtl);
      if (cached is Map) {
        if (mounted) setState(() => organizationSettings = Map<String, dynamic>.from(cached));
        TpPayConfig.save(cached); // moyens de paiement (payment_methods_*, enable_*)
        return;
      }
    }
    try {
      final response = await http.get(
        Uri.parse("https://ticketing.ma/api/customer/organization-setting?organization_id=20"),
        headers: {"Authorization": "Bearer ${widget.token}", "Content-Type": "application/json"},
      ).timeout(kApiTimeout);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data["success"] == true) {
          await ApiCache.put('org_settings_20', data["data"]);
          // Moyens de paiement : enable_* + payment_methods_order + payment_methods_labels
          if (data["data"] is Map) await TpPayConfig.save(data["data"] as Map);
          if (mounted) setState(() => organizationSettings = data["data"]);
        }
      }
    } catch (e) {
      print("Error fetching organization settings: $e");
    }
  }

  // ═══════════════════════════════════════════════════════════
  // EVENTS (slider accueil)
  // ═══════════════════════════════════════════════════════════

  /// Récupère les events et garde les 2 à afficher dans le slider.
  Future<void> _fetchHomeEvents() async {
    try {
      final response = await http.get(
        Uri.parse("https://ticketing.ma/api/customer/events?offset=0&limit=20&organization_id=20"),
        headers: isLoggedIn
            ? {"Authorization": "Bearer ${widget.token}", "Content-Type": "application/json"}
            : {"Content-Type": "application/json"},
      ).timeout(kApiTimeout);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data["success"] == true && mounted) {
          final raw = (data["data"] as List).whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList();
          final picked = _pickHomeEvents(raw);
          // Squelette gardé jusqu'au chargement des images des events (15 s max)
          await _precacheEventImages(picked);
          if (mounted) setState(() => _homeEvents = picked);
        }
      }
    } on TimeoutException {
      // Pas de réponse en 13 s → aucun event
      if (mounted) setState(() => _homeEvents = []);
    } catch (e) {
      print("Error fetching home events: $e");
    } finally {
      if (mounted) setState(() => _eventsLoading = false);
    }
  }

  /// Choix des 2 events : d'abord les prochains (du plus proche au plus lointain),
  /// puis, s'il en manque, les plus récents déjà passés.
  /// 👉 Pour changer la règle (ex: 2 derniers de la liste API), modifier uniquement cette méthode.
  /// Events affichés : uniquement ceux en cours ou à venir (non terminés : coup d'envoi + 2 h),
  /// du plus proche au plus lointain. Les events terminés ne sont plus affichés.
  List<Map<String, dynamic>> _pickHomeEvents(List<Map<String, dynamic>> all) {
    final withDate = all.where((e) => tkEventDate(e['date']) != null).toList();
    final current = withDate.where((e) => !tkEventEnded(e['date'])).toList()
      ..sort((a, b) => tkEventDate(a['date'])!.compareTo(tkEventDate(b['date'])!));
    return current.take(2).toList();
  }

  /// Redirige directement vers l'event ciblé
  void _openEvent(Map<String, dynamic> event) {
    // Vente fermée → modal au lieu de la page d'achat
    if (!eventSaleOpen(event)) {
      showSaleClosedDialog(context);
      return;
    }
    if (!isLoggedIn) {
      _showLoginDialog(message: l10n.loginToAccess);
      return;
    }
    Navigator.pushNamed(context, '/acheterTicketInEvent', arguments: {
      'token': widget.token,
      'eventId': event['id'],
      'organizationId': widget.organizationId,
    });
  }

  /// "Mes billets" → billets de l'utilisateur pour cet event
  void _openMyTickets(Map<String, dynamic> event) {
    if (!isLoggedIn) {
      _showLoginDialog(message: l10n.loginToAccess);
      return;
    }
    final rawId = event['id'];
    final eventId = rawId is int ? rawId : int.tryParse(rawId?.toString() ?? '') ?? 0;
    if (eventId <= 0) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => OrdersOfOneEventPage(
          token: widget.token,
          eventId: eventId,
          currentOrganizationId: widget.organizationId,
        ),
      ),
    );
  }

  /// "Voir tout" → liste de tous les events
  void _openAllEvents() {
    Navigator.pushNamed(context, '/events', arguments: {
      'token': widget.token,
      'organizationId': widget.organizationId,
    });
  }

  // ═══════════════════════════════════════════════════════════
  // ORGANISATION
  // ═══════════════════════════════════════════════════════════

  /// Réglages de l'organisation. [useCache] : réutilise la réponse de moins de 45 min (chargement de l'accueil).
  /// Télécharge les images des events avant de les afficher (erreurs ignorées)
  Future<void> _precacheEventImages(List<Map<String, dynamic>> events) async {
    if (!mounted) return;
    final urls = {for (final e in events) tpEventImage(e) ?? ''}..removeWhere((u) => u.isEmpty);
    if (urls.isEmpty) return;
    try {
      await Future.wait([
        for (final u in urls) precacheImage(NetworkImage(u), context, onError: (_, __) {}),
      ]).timeout(const Duration(seconds: 15));
    } catch (_) {}
  }

  Future<Map<String, dynamic>?> _fetchOrganizationData({bool useCache = false}) async {
    if (useCache) {
      final cached = await ApiCache.get('org_5', kHomeCacheTtl);
      if (cached is Map) {
        final orgData = Map<String, dynamic>.from(cached);
        _applyOrgData(orgData);
        return orgData;
      }
    }
    try {
      const String uniqueId = "dsqqqqqlkkkkljlkwwwwwww";
      final uri = Uri.parse("https://quizzbackoff.ma/api/public/organisation/5")
          .replace(queryParameters: {'mobileApp': 'true', 'unique_id': uniqueId});
      // Timeout 13 s → retourne null : pas d'actus affichées, pas de blocage maintenance
      final response = await http.get(uri).timeout(kApiTimeout);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data["success"] == true) {
          final orgData = data["data"] as Map<String, dynamic>;
          await ApiCache.put('org_5', orgData);
          _applyOrgData(orgData);
          await _saveOrgSettingsToPrefs(orgData);
          return orgData;
        }
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Applique les réglages de l'organisation à l'écran (réponse fraîche ou cache)
  void _applyOrgData(Map<String, dynamic> orgData) {
          if (mounted) {
            setState(() {
              organizationData = orgData;

              _isUnderMaintenance = _truthy(orgData['isUndermaintenance']);
              _shouldUpdateVersion = _truthy(orgData['shouldUpdateVersion']);
              _versionRequired = orgData['versionrequired']?.toString();
              _isSupportActivated = orgData['isactivatedsupport'] == true;

              _actuAvailable = _flagOn(orgData['availabilityactualite']);
              _firstActuTitle = orgData['firstactualitetitle']?.toString();
              _firstActuImage = mediaUrl(orgData['firstactualiteimage']?.toString());
              _firstActuUrlBtn = orgData['firstactualiteurlbtn']?.toString();

              _secondActuTitle = orgData['secondactualitetitle']?.toString();
              _secondActuImage = mediaUrl(orgData['secondactualiteimage']?.toString());
              _secondActuUrlBtn = (orgData['secondactualiteurlbtn'] ?? orgData['secondactualiteurlbutton'])?.toString();
            });
          }
  }

  /// true / 1 / "true" / "1" → true ; tout le reste (absent compris) → false
  static bool _truthy(dynamic v) => v == true || v == 1 || ['true', '1'].contains(v?.toString().trim().toLowerCase());

  /// Booléen de l'API (true/false, 1/0, "true"/"0"…) ; absent → true
  static bool _flagOn(dynamic v) {
    if (v == null) return true;
    if (v is bool) return v;
    final t = v.toString().trim().toLowerCase();
    return !(t == 'false' || t == '0' || t.isEmpty);
  }

  Future<void> _saveOrgSettingsToPrefs(Map<String, dynamic> orgData) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('availabilityactualite', _flagOn(orgData['availabilityactualite']));
    // Fan Zone
    await prefs.setBool('isavailablequizz', orgData['availability'] == true);
    await prefs.setBool('isactifvotehommedumatch', orgData['isactifvotehommedumatch'] == true);
    await prefs.setBool('isactifvotehommedumois', orgData['isactifvotehommedumois'] == true);
    // Boutique Kappa
    await prefs.setBool('isactiveboutiquekappa', orgData['isactiveboutiquekappa'] == true);
    await prefs.setString('lienKappaStore', (orgData['lienKappaStore'] ?? '').toString().trim());
    await prefs.setBool('ticketplaceactivated', orgData['ticketplaceactivated'] == true);
    await prefs.setBool('isUndermaintenance', orgData['isUndermaintenance'] == true);
    await prefs.setBool('shouldUpdateVersion', orgData['shouldUpdateVersion'] == true);
    if (orgData['versionrequired'] != null) {
      await prefs.setString('versionrequired', orgData['versionrequired'].toString());
    }
  }

  Future<bool> _isUserLoggedIn() async {
    if (!isLoggedIn) return false;
    if (userId.isEmpty) await _loadUserData();
    return userId.isNotEmpty;
  }

  Future<void> _saveLanguagePreference(String locale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('locale', locale);
  }

  /// Page des actualités : actus de l'organisation (quizzbackoff.ma) puis publications Facebook
  Future<void> _handleNewsTap(BuildContext context) async {
    final data = organizationData;
    Navigator.pushNamed(context, '/news', arguments: {
      'token': widget.token,
      'organizationId': widget.organizationId,
      'facebookPageId': data?['facebookPageId'],
      'facebookPageToken': data?['facebookPageToken'],
      'graphApiVersion': data?['graphApiVersion'],
    });
  }


  Future<void> _handleQuizTap(BuildContext context) async {
    bool logged = await _isUserLoggedIn();
    if (!logged) { _showLoginDialog(); return; }
    setState(() => isLoading = true);
    try {
      final data = await _fetchOrganizationData();
      if (data != null && data["availability"] == true) {
        Navigator.pushNamed(context, '/wydadQuiz', arguments: {
          'token': widget.token,
          'organizationId': widget.organizationId
        });
      } else {
        _showComingSoonModal(context, l10n.quiz);
      }
    } catch (e) {
      _showComingSoonModal(context, l10n.quiz);
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  /// Fan Zone : écran des jeux (homme du match, quiz, joueur du mois)
  Future<void> _handleFanZoneTap(BuildContext context) async {
    bool logged = await _isUserLoggedIn();
    if (!logged) { _showLoginDialog(); return; }
    if (!mounted) return;
    Navigator.pushNamed(context, '/fanzone', arguments: {
      'token': widget.token,
      'organizationId': widget.organizationId,
    });
  }

  /// Store : redirige directement vers /boutique (plus de modal Kappa / WAC Brand).
  /// Le contrôle `enable_shop` est conservé pour afficher la maintenance si la boutique est fermée.
  Future<void> _handleStoreTap(BuildContext context) async {
    if (!isLoggedIn) { Navigator.pushNamed(context, '/login'); return; }
    setState(() => isLoading = true);
    try {
      await _fetchOrganizationSettings();
      if (!mounted) return;
      if (organizationSettings != null && organizationSettings!["enable_shop"] == 1) {
        Navigator.pushNamed(context, '/boutique', arguments: {
          'token': widget.token,
          'organizationId': widget.organizationId,
        });
      } else {
        _showShopMaintenanceModal(context);
      }
    } catch (e) {
      if (mounted) _showShopMaintenanceModal(context);
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  Future<void> _handleTicketplaceTap(BuildContext context) async {
    if (!isLoggedIn) { Navigator.pushNamed(context, '/login'); return; }
    setState(() => isLoading = true);
    try {
      // Revente pilotée par enable_resale_ticket (organization-setting, ticketing.ma) — plus par quizzbackoff.ma.
      // Réglage introuvable (réseau) → dernière valeur connue, ouverte par défaut.
      // + Wallet désactivé (enable_baas_wallet = false) → Ticketplace fermée aussi
      final cfg = await TpPayConfig.quick();
      final activated = cfg.ticketplaceOpen;
      if (activated) {
        // Redirige vers TicketplaceEventsScreen (même route que l'onglet Ticketplace de EventsPage)
        Navigator.pushNamed(context, '/ticketplace', arguments: {
          'token': widget.token,
          'organizationId': widget.organizationId,
        });
      } else {
        _showComingSoonModal(context, l10n.ticketplaceLabel);
      }
    } catch (e) {
      _showComingSoonModal(context, l10n.ticketplaceLabel);
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  // ═══════════════════════════════════════════════════════════
  // MAINTENANCE / UPDATE
  // ═══════════════════════════════════════════════════════════

  Widget _buildMaintenanceFullScreen() {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: _bgBot,
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [_bgTop, _bgMid, _bgBot],
              stops: [0.0, 0.3, 1.0],
            ),
          ),
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _dialogIcon(Icons.build_circle_outlined),
                    const SizedBox(height: 28),
                    Text(l10n.maintenanceTitle, textAlign: TextAlign.center,
                        style: const TextStyle(fontFamily: tpTitleFont, fontSize: 24 * tpTitleFs, fontWeight: FontWeight.w700, color: Colors.white)),
                    const SizedBox(height: 14),
                    Text(l10n.maintenanceMessage, textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: tpFont, fontSize: 14, height: 1.5, color: Colors.white.withOpacity(0.75))),
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      child: GestureDetector(
                        onTap: () async {
                          setState(() => isLoading = true);
                          await _fetchOrganizationData();
                          if (!mounted) return;
                          setState(() => isLoading = false);
                        },
                        child: _gradientButton(label: l10n.retry),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUpdateFullScreen() {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: _bgBot,
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [_bgTop, _bgMid, _bgBot],
              stops: [0.0, 0.3, 1.0],
            ),
          ),
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _dialogIcon(Icons.system_update_rounded),
                    const SizedBox(height: 28),
                    Text(l10n.updateRequiredTitle, textAlign: TextAlign.center,
                        style: const TextStyle(fontFamily: tpTitleFont, fontSize: 24 * tpTitleFs, fontWeight: FontWeight.w700, color: Colors.white)),
                    const SizedBox(height: 14),
                    Text(l10n.updateRequiredMessage, textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: tpFont, fontSize: 14, height: 1.5, color: Colors.white.withOpacity(0.75))),
                    const SizedBox(height: 10),
                    Text(l10n.homeVersionLine('${_currentAppVersion}', '${_versionRequired ?? "-"}'),
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: tpFont, fontSize: 12, color: Colors.white.withOpacity(0.55))),
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      child: GestureDetector(
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.updateOpenStore)));
                        },
                        child: _gradientButton(label: l10n.updateNow),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════
  // MODALS
  // ═══════════════════════════════════════════════════════════

  void _showComingSoonModal(BuildContext context, String title) {
    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.75),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
            decoration: _dialogDecoration(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _dialogIcon(Icons.schedule_rounded),
                const SizedBox(height: 20),
                Text(title, textAlign: TextAlign.center,
                    style: const TextStyle(fontFamily: tpTitleFont, fontSize: 20 * tpTitleFs, fontWeight: FontWeight.w700, color: Colors.white)),
                const SizedBox(height: 10),
                Text(l10n.featureComingSoon, textAlign: TextAlign.center,
                    style: TextStyle(fontFamily: tpFont, fontSize: 13, height: 1.45, color: Colors.white.withOpacity(0.75))),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: _gradientButton(label: l10n.close),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showShopMaintenanceModal(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.75),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
            decoration: _dialogDecoration(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _dialogIcon(Icons.build_rounded),
                const SizedBox(height: 20),
                Text(l10n.comingSoon, textAlign: TextAlign.center,
                    style: const TextStyle(fontFamily: tpTitleFont, fontSize: 20 * tpTitleFs, fontWeight: FontWeight.w700, color: Colors.white)),
                const SizedBox(height: 10),
                Text(l10n.shopUnderMaintenance, textAlign: TextAlign.center,
                    style: TextStyle(fontFamily: tpFont, fontSize: 13, height: 1.45, color: Colors.white.withOpacity(0.75))),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: _gradientButton(label: l10n.close),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showSupportUnavailableModal(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.75),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
            decoration: _dialogDecoration(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _dialogIcon(Icons.support_agent),
                const SizedBox(height: 20),
                Text(l10n.supportUnavailableTitle, textAlign: TextAlign.center,
                    style: const TextStyle(fontFamily: tpTitleFont, fontSize: 20 * tpTitleFs, fontWeight: FontWeight.w700, color: Colors.white)),
                const SizedBox(height: 10),
                Text(l10n.supportUnavailableMessage, textAlign: TextAlign.center,
                    style: TextStyle(fontFamily: tpFont, fontSize: 13, height: 1.45, color: Colors.white.withOpacity(0.75))),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: _gradientButton(label: l10n.close),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showLoginDialog({String? message}) {
    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.75),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
            decoration: _dialogDecoration(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _dialogIcon(Icons.lock_outline_rounded),
                const SizedBox(height: 20),
                Text(l10n.loginRequired, textAlign: TextAlign.center,
                    style: const TextStyle(fontFamily: tpTitleFont, fontSize: 20 * tpTitleFs, fontWeight: FontWeight.w700, color: Colors.white)),
                const SizedBox(height: 10),
                Text(message ?? l10n.loginToAccessQuiz, textAlign: TextAlign.center,
                    style: TextStyle(fontFamily: tpFont, fontSize: 13, height: 1.45, color: Colors.white.withOpacity(0.75))),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                      Navigator.pushNamed(context, '/login');
                    },
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        gradient: const LinearGradient(colors: [Color(0xFFD11A2A), _redAccent]),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.login_rounded, color: Colors.white, size: 18),
                          const SizedBox(width: 8),
                          Text(l10n.login, style: const TextStyle(fontFamily: tpFont, fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: _glassButton(label: l10n.cancel),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.75),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
            decoration: _dialogDecoration(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _dialogIcon(Icons.logout_rounded),
                const SizedBox(height: 20),
                Text(l10n.logout, textAlign: TextAlign.center,
                    style: const TextStyle(fontFamily: tpTitleFont, fontSize: 20 * tpTitleFs, fontWeight: FontWeight.w700, color: Colors.white)),
                const SizedBox(height: 10),
                Text(l10n.logoutConfirmation, textAlign: TextAlign.center,
                    style: TextStyle(fontFamily: tpFont, fontSize: 13, height: 1.45, color: Colors.white.withOpacity(0.75))),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: _glassButton(label: l10n.cancel),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: GestureDetector(
                        onTap: () async {
                          try {
                            await http.post(
                              Uri.parse("https://ticketing.ma/api/customer/logout"),
                              headers: {"Authorization": "Bearer ${widget.token}", "Content-Type": "application/json"},
                            ).timeout(kApiTimeout);
                          } catch (_) {}
                          final prefs = await SharedPreferences.getInstance();
                          await clearPrefsKeepingDeviceSettings(prefs);
                          // Déconnexion → on relance l'app depuis l'écran de chargement (loading.dart)
                          if (mounted) {
                            Navigator.of(context, rootNavigator: true).pushNamedAndRemoveUntil('/', (r) => false);
                          }
                        },
                        child: _gradientButton(label: l10n.logout),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ═══════════════════════════════════════════════════════════
  // UI HELPERS
  // ═══════════════════════════════════════════════════════════

  /// Image d'arrière-plan depuis les assets, plein cadre
  Widget _assetBg(String path, {Alignment alignment = Alignment.center}) {
    return Positioned.fill(
      child: Image.asset(
        path,
        fit: BoxFit.cover,
        alignment: alignment,
        errorBuilder: (_, __, ___) => Container(color: _bgMid),
      ),
    );
  }

  BoxDecoration _dialogDecoration() {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(24),
      gradient: const LinearGradient(
        begin: Alignment.topLeft, end: Alignment.bottomRight,
        colors: [Color(0xFF5E0A13), Color(0xFF2E0409)],
      ),
      border: Border.all(color: Colors.white.withOpacity(0.16)),
      boxShadow: const [BoxShadow(color: Color(0x80000000), blurRadius: 40, offset: Offset(0, 20))],
    );
  }

  Widget _dialogIcon(IconData icon) {
    return Container(
      width: 68, height: 68,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(0.12),
        border: Border.all(color: Colors.white.withOpacity(0.25)),
      ),
      child: Icon(icon, color: Colors.white, size: 34),
    );
  }

  Widget _glassButton({required String label}) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white.withOpacity(0.08),
        border: Border.all(color: Colors.white.withOpacity(0.18)),
      ),
      child: Center(
        child: Text(label, style: TextStyle(fontFamily: tpFont, fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white.withOpacity(0.9))),
      ),
    );
  }

  Widget _gradientButton({required String label}) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(colors: [Color(0xFFD11A2A), _redAccent]),
      ),
      child: Center(
        child: Text(label, style: const TextStyle(fontFamily: tpFont, fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
      ),
    );
  }

  void _showLanguageMenu(BuildContext context) {
    final languages = [
      {'code': 'fr', 'countryCode': 'FR', 'name': l10n.french},
      {'code': 'ar', 'countryCode': 'MA', 'name': l10n.arabic},
      {'code': 'en', 'countryCode': 'GB', 'name': l10n.english},
    ];
    showModalBottomSheet(
      context: context,
      backgroundColor: _bgMid,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: languages.map((lang) {
            final selected = widget.currentLocale == lang['code'];
            return ListTile(
              leading: SizedBox(width: 32, height: 22, child: CountryFlag.fromCountryCode(lang['countryCode'] as String)),
              title: Text(lang['name'] as String,
                  style: TextStyle(color: Colors.white, fontFamily: tpFont, fontWeight: selected ? FontWeight.bold : FontWeight.normal)),
              trailing: selected ? const Icon(Icons.check, color: Colors.white) : null,
              onTap: () {
                Navigator.pop(context);
                if (lang['code'] != widget.currentLocale) {
                  _saveLanguagePreference(lang['code'] as String);
                  widget.setLanguage(lang['code'] as String);
                }
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════
  // BUILD
  // ═══════════════════════════════════════════════════════════

  @override
  Widget build(BuildContext context) {
    // L'accueil s'affiche directement (squelettes sur les événements et le solde)
    // Rien n'est affiché tant que maintenance / mise à jour n'ont pas été vérifiées
    if (!_initialOrgCheckDone) {
      return const Scaffold(
        backgroundColor: _bgBot,
        body: Center(child: SizedBox(width: 26, height: 26, child: CircularProgressIndicator(strokeWidth: 2.4, color: Colors.white))),
      );
    }
    if (_isUnderMaintenance) return _buildMaintenanceFullScreen();
    if (_isUpdateRequired) return _buildUpdateFullScreen();
    return _buildHome();
  }

  // Double retour pour quitter l'appli depuis l'accueil
  DateTime? _lastBack;

  void _onBack() {
    final now = DateTime.now();
    if (_lastBack != null && now.difference(_lastBack!) < const Duration(seconds: 2)) {
      SystemNavigator.pop();
      return;
    }
    _lastBack = now;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(l10n.hmPressAgainToExit, style: const TextStyle(fontFamily: tpFont, fontWeight: FontWeight.w600)),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 140),
        backgroundColor: const Color(0xF0280409),
      ));
  }

  /// Glisser vers le bas : recharge événements, actualités, réglages et solde
  Future<void> _refreshHome() async {
    await Future.wait([
      _fetchOrganizationData().catchError((_) => null),
      _fetchHomeEvents(),
      if (isLoggedIn) _fetchOrganizationSettings().catchError((_) {}),
      if (isLoggedIn) _loadWalletBalance().catchError((_) {}),
    ]);
    if (mounted) setState(() {});
  }

  /// Aucun événement en vente → actualités en haut de l'accueil
  bool get _actusOnTop => !_eventsLoading && _homeEvents.isEmpty && _hasAnyActu;

  /// Aucun match en vente : l'actualité occupe le héros (en-tête par-dessus)
  Widget _buildActuHero(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    final items = _actuItems;
    return SizedBox(
      height: 540 + top,
      child: Stack(children: [
        Positioned.fill(
          child: _ActuSwiper(
            key: ValueKey('hero-${items.map((e) => '${e['title']}|${e['url']}').join('#')}'),
            items: items,
            hero: true,
            topInset: top,
            onSeeAll: () => _handleNewsTap(context),
            onVisit: _openUrl,
          ),
        ),
        Positioned(left: 20, right: 20, top: top + 16, child: _buildHeader(context)),
      ]),
    );
  }

  /// En-tête seul (sans héros match) quand les actualités passent en haut
  Widget _buildCompactTop(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, top + 16, 20, 0),
      child: _buildHeader(context),
    );
  }

  Widget _buildHome() {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _onBack();
      },
      child: _buildHomeScaffold(),
    );
  }

  Widget _buildHomeScaffold() {
    return Scaffold(
      backgroundColor: _bgBot,
      body: Stack(
        children: [
          // Fond radial + gradient vertical
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter, end: Alignment.bottomCenter,
                colors: [_bgTop, _bgMid, _bgBot],
                stops: [0.0, 0.52, 1.0],
              ),
            ),
          ),
          Positioned(
            top: -140, left: 0, right: 0,
            child: Center(
              child: Container(
                width: 520, height: 520,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [const Color(0xFFC8172A).withOpacity(0.55), const Color(0xFFC8172A).withOpacity(0.0)],
                    stops: const [0.0, 0.62],
                  ),
                ),
              ),
            ),
          ),
          RefreshIndicator(
            onRefresh: _refreshHome,
            color: Colors.white,
            backgroundColor: const Color(0xFFA8161F),
            displacement: MediaQuery.of(context).padding.top + 60,
            child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 150),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Match en vente → héros match ; sinon → actualités en héros
                if (_actusOnTop) _buildActuHero(context) else _buildHero(context),
                // Sous le bloc match (noir jusqu'à 20 px sous les boutons) : fondu noir → couleur de la page
                if (!_actusOnTop && !_eventsLoading)
                  const SizedBox(
                    height: _kSectionGap,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0xFF000000), Color(0x00000000)],
                        ),
                      ),
                    ),
                  ),
                Padding(
                  padding: EdgeInsets.fromLTRB(16, !_actusOnTop && !_eventsLoading ? 0 : _kSectionGap, 16, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (!_walletUnavailable) ...[
                        _buildWalletCard(context),
                        const SizedBox(height: _kSectionGap),
                      ],
                      if (_hasAnyActu && !_actusOnTop) ...[
                        _buildActuSwiper(),
                        const SizedBox(height: _kSectionGap),
                      ],
                      _buildGridCards(context),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ),
          Positioned(
            left: 16, right: 16, bottom: 60,
            child: CustomBottomNavigation(
              currentIndex: 2,
              onTap: (index) {
                switch (index) {
                  case 0:
                    Navigator.pushNamed(context, '/events', arguments: {
                      'token': widget.token, 'organizationId': widget.organizationId,
                    });
                    break;
                  case 1:
                    _handleStoreTap(context);
                    break;
                  case 2:
                    break;
                  case 3:
                    if (isLoggedIn) {
                      Navigator.pushNamed(context, '/editProfile', arguments: {
                        'token': widget.token,
                        'toggleTheme': widget.toggleTheme,
                        'setLanguage': widget.setLanguage,
                        'isDarkMode': widget.isDarkMode,
                        'currentLocale': widget.currentLocale,
                      });
                    } else {
                      Navigator.pushNamed(context, '/login');
                    }
                    break;
                }
              },
              token: widget.token,
              organizationId: widget.organizationId,
            ),
          ),
          if (isLoading)
            Container(
              color: Colors.black.withOpacity(0.3),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(primary)),
                      const SizedBox(height: 16),
                      Text(l10n.loading, style: TextStyle(color: Colors.grey[700], fontSize: 14)),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────────────────
  // HEADER — logo + "Wydad AC" + langue + assistant + déconnexion
  // ───────────────────────────────────────────────────────────
  // ───────────────────────────────────────────────────────────
  // EN-TÊTE (posé sur le héros) : blason · Wydad AC · langue · assistant · déconnexion
  // ───────────────────────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    Widget sq({required Widget child, required VoidCallback onTap, bool strong = false}) => GestureDetector(
          onTap: onTap,
          child: Container(
            width: 36,
            height: 36,
            // Même fond que « Voir tout »
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(9),
              border: Border.all(color: Colors.white.withOpacity(0.45)),
              color: _ink.withOpacity(0.55),
            ),
            child: child,
          ),
        );
    final fullName = '$userName $userLastName'.trim();
    final row = Row(
      children: [
        // Blason
        Container(
          width: 34,
          height: 43,
          decoration: const BoxDecoration(
            boxShadow: [BoxShadow(color: Color(0x80000000), blurRadius: 8, offset: Offset(0, 3))],
          ),
          child: Image.asset('assets/wac_crest.png', fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const Icon(Icons.shield, color: Colors.white, size: 30)),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            // À côté du logo : Bonjour Nom, puis l'e-mail (titre « WYDAD AC » retiré)
            if (isLoggedIn && fullName.isNotEmpty)
              Text(l10n.homeHelloX(fullName),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontFamily: 'Inter', fontSize: 10, fontWeight: FontWeight.w600, color: Colors.white, height: 1.2)),
            if (isLoggedIn && userEmail.isNotEmpty)
              Text(userEmail,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontFamily: 'Inter', fontSize: 9, color: Colors.white.withOpacity(0.65), height: 1.2)),
          ]),
        ),
        // Notifications (cloche + compteur), à gauche du menu
        if (isLoggedIn) ...[
          // Notifications (cloche + compteur de non lues)
          ValueListenableBuilder<int>(
            valueListenable: NotifStore.unread,
            builder: (_, n, __) => Stack(clipBehavior: Clip.none, children: [
              sq(
                onTap: () async {
                  await Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsPage()));
                  NotifStore.load();
                },
                child: Icon(n > 0 ? Icons.notifications_active_outlined : Icons.notifications_none_rounded,
                    color: Colors.white, size: 20),
              ),
              if (n > 0)
                Positioned(
                  top: -5,
                  right: -5,
                  child: Container(
                    constraints: const BoxConstraints(minWidth: 18),
                    height: 18,
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6112A),
                      borderRadius: BorderRadius.circular(9),
                      border: Border.all(color: Colors.white, width: 1.5),
                    ),
                    child: Text(n > 99 ? '99+' : '$n',
                        style: const TextStyle(
                            fontFamily: tpFont, fontSize: 10, fontWeight: FontWeight.w800, color: Colors.white, height: 1)),
                  ),
                ),
            ]),
          ),
          const SizedBox(width: 8),
        ],
        // Menu : Mon profil · Assistance · Changer de langue · Déconnexion
        sq(
          onTap: () => _showHomeMenu(context),
          child: const Icon(Icons.menu_rounded, color: Colors.white, size: 21),
        ),
      ],
    );
    return row;
  }

  /// Menu de l'en-tête (remplace les boutons langue / assistant / déconnexion)
  void _showHomeMenu(BuildContext context) {
    Widget item(IconData icon, String label, VoidCallback onTap, {String? trailing, bool red = false}) => InkWell(
          onTap: () {
            Navigator.pop(context);
            onTap();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
            child: Row(children: [
              Icon(icon, size: 21, color: red ? const Color(0xFFFF8A80) : Colors.white),
              const SizedBox(width: 14),
              Expanded(
                child: Text(label,
                    style: TextStyle(
                        fontFamily: tpFont,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: red ? const Color(0xFFFF8A80) : Colors.white)),
              ),
              if (trailing != null)
                Text(trailing,
                    style: TextStyle(fontFamily: tpFont, fontSize: 12.5, fontWeight: FontWeight.w800, color: Colors.white.withOpacity(0.6))),
              if (!red) Icon(Icons.chevron_right_rounded, color: Colors.white.withOpacity(0.4), size: 20),
            ]),
          ),
        );
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A0207),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
      builder: (ctx) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.only(top: 10, bottom: 12),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(2)),
            ),
            if (isLoggedIn)
              item(Icons.person_outline_rounded, l10n.myProfile, () {
                Navigator.pushNamed(context, '/editProfile', arguments: {
                  'token': widget.token,
                  'toggleTheme': widget.toggleTheme,
                  'setLanguage': widget.setLanguage,
                  'isDarkMode': widget.isDarkMode,
                  'currentLocale': widget.currentLocale,
                });
              }),
            if (isLoggedIn)
              item(Icons.support_agent_rounded, l10n.hmAssistance, () {
                if (_isSupportActivated) {
                  Navigator.pushNamed(context, '/chatbot', arguments: {
                    'token': widget.token,
                    'organizationId': widget.organizationId,
                  });
                } else {
                  _showSupportUnavailableModal(context);
                }
              }),
            item(Icons.translate_rounded, l10n.hmChangeLanguage, () => _showLanguageMenu(context),
                trailing: widget.currentLocale.toUpperCase()),
            if (!isLoggedIn)
              item(Icons.login_rounded, l10n.loginLink, () => Navigator.pushNamed(context, '/login')),
            if (isLoggedIn) ...[
              Divider(color: Colors.white.withOpacity(0.08), height: 12, indent: 22, endIndent: 22),
              item(Icons.power_settings_new_rounded, l10n.logout, () => _showLogoutConfirmation(context), red: true),
            ],
          ]),
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────────────────
  // HÉROS plein écran (prochains matchs) + en-tête par-dessus
  // ───────────────────────────────────────────────────────────
  Widget _buildHero(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    // Hauteur dictée par le héros (affiche pleine largeur) ; fixe pendant le chargement
    return Stack(children: [
        _eventsLoading
              ? SizedBox(height: 540 + top, child: _HeroSkeleton(topInset: top))
              : _HomeHero(
            key: ValueKey(_homeEvents.map((e) => e['id']).join('-')),
            events: _homeEvents,
            topInset: top,
            onOpen: _openEvent,
            onMyTickets: _openMyTickets,
            showMyTickets: isLoggedIn, // « Mes tickets » seulement si connecté
            onAll: _openAllEvents,
          ),
        Positioned(left: 20, right: 20, top: top + 16, child: _buildHeader(context)),
      ]);
  }

  // ───────────────────────────────────────────────────────────
  // SWIPER ACTUS (boutons "Voir les actualités" + "Visiter la page")
  // ───────────────────────────────────────────────────────────
  Widget _buildActuSwiper() {
    final items = _actuItems;
    return _ActuSwiper(
      key: ValueKey(items.map((e) => '${e['title']}|${e['url']}').join('#')),
      items: items,
      onSeeAll: () => _handleNewsTap(context),
      onVisit: _openUrl,
    );
  }

  /// Ouvre l'URL de l'actu dans une WebView intégrée
  void _openUrl(String rawUrl) => AppUrlWebViewPage.open(context, rawUrl, title: l10n.homeNews);


  // ───────────────────────────────────────────────────────────
  // WALLET CARD — fond assets/wydadpay.jpg
  // ───────────────────────────────────────────────────────────
  Widget _buildWalletCard(BuildContext context) {
    return GestureDetector(
      onTap: () => _handleWalletTap(context),
      child: Container(
        height: 118,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: const Color(0xFF0A0203),
          border: Border.all(color: Colors.white.withOpacity(0.08)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset('assets/home_wallet.jpg',
                    fit: BoxFit.cover,
                    alignment: const Alignment(-1, -0.2),
                    errorBuilder: (_, __, ___) => const SizedBox()),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerRight,
                      end: Alignment.centerLeft,
                      colors: [
                        const Color(0xFF0A0203).withOpacity(0.94),
                        const Color(0xFF0A0203).withOpacity(0.82),
                        const Color(0xFF0A0203).withOpacity(0.25),
                        const Color(0xFF0A0203).withOpacity(0.0),
                      ],
                      stops: const [0.0, 0.38, 0.60, 0.74],
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 18,
                top: 13,
                bottom: 13,
                width: 158,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('WYDAD PAY',
                        style: TextStyle(
                            fontFamily: "Unbounded",
                            fontSize: 13,
                            fontStyle: FontStyle.italic,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1,
                            color: Colors.white.withOpacity(0.78))),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          if (_walletLoading)
                            const _SkeletonBox(width: 110, height: 32, radius: 6)
                          else if (!_hasWallet)
                            // Pas encore de portefeuille : invitation à le créer plutôt qu'un solde à 0
                            Text(l10n.homeCreateWallet, style: _dStyle(17).copyWith(height: 1))
                          else ...[
                            Text(
                              _walletBalance.toStringAsFixed(2).replaceAll('.', ','),
                              style: _dStyle(36).copyWith(height: 1),
                            ),
                            const SizedBox(width: 5),
                            Text('MAD', style: _dStyle(17).copyWith(height: 1)),
                          ],
                          const SizedBox(width: 4),
                          const Icon(Icons.chevron_right_rounded, color: Colors.white, size: 18),
                        ],
                      ),
                    ),
                    Text(l10n.homeWalletTagline,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontFamily: tpFont,
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                            fontStyle: FontStyle.italic,
                            color: Colors.white.withOpacity(0.85))),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleWalletTap(BuildContext context) async {
    if (!isLoggedIn) { Navigator.pushNamed(context, '/login'); return; }
    // Section Wallet désactivée (enable_baas_wallet = false) → « Bientôt disponible »
    if (!(await TpPayConfig.quick()).walletSectionOpen) {
      if (mounted) showComingSoonDialog(context, l10n.wallet);
      return;
    }
    if (!mounted) return;
    await Navigator.pushNamed(context, '/wallet', arguments: {
      'token': widget.token, 'organizationId': widget.organizationId,
    });
    _loadWalletBalance();
  }

  // ───────────────────────────────────────────────────────────
  // GRILLE : Ticketplace / Store / Fan Zone
  // ───────────────────────────────────────────────────────────
  Widget _buildGridCards(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildTicketplaceCard(context)),
            const SizedBox(width: 12),
            Expanded(child: _buildStoreCard(context)),
          ],
        ),
        const SizedBox(height: _kSectionGap),
        _buildHighlightsBanner(),
        const SizedBox(height: _kSectionGap),
        _buildBrandBanner(),
        const SizedBox(height: _kSectionGap),
        _buildFanZoneCard(context),
        const SizedBox(height: _kSectionGap),
        _buildWinnersBanner(),
      ],
    );
  }

  /// Bannière Winners 2005 (après la Fan Zone) → chants sur Spotify, YouTube, Apple Music, Deezer
  Widget _buildWinnersBanner() {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WinnersPage())),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: AspectRatio(
          aspectRatio: 2172 / 724,
          // Image seule, sans texte ni bouton
          child: Image.asset('assets/banniereWinners.jpg', fit: BoxFit.cover, semanticLabel: l10n.wnBanner),
        ),
      ),
    );
  }

  /// Espace entre les sections de l'accueil
  static const double _kSectionGap = 30;

  /// Bannière « Actualités » (assets/actus.png) → page des news
  Widget _buildNewsBanner() {
    return GestureDetector(
      onTap: () => _handleNewsTap(context),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: AspectRatio(
          aspectRatio: 2172 / 724,
          child: Image.asset('assets/actus.png',
              fit: BoxFit.cover,
              semanticLabel: l10n.homeNews,
              errorBuilder: (_, __, ___) => Image.asset('assets/placeholder.jpg', fit: BoxFit.cover)),
        ),
      ),
    );
  }

  /// Vidéos du WAC dans l'app : lecteur intégré (sans commentaires ni suggestions YouTube),
  /// la dernière vidéo publiée démarre tout de suite, la liste des récentes en dessous
  void _openHighlights() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => WinnersPage.wac(title: l10n.hmHighlightsTitle)));
  }

  Widget _buildHighlightsBanner() {
    return GestureDetector(
      onTap: _openHighlights,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: AspectRatio(
          aspectRatio: 1670 / 941,
          child: Image.asset('assets/banneryoutube.png',
              fit: BoxFit.cover,
              semanticLabel: l10n.hmHighlightsTitle,
              errorBuilder: (_, __, ___) => Image.asset('assets/placeholder.jpg', fit: BoxFit.cover)),
        ),
      ),
    );
  }

  Widget _buildTicketplaceCard(BuildContext context) {
    return GestureDetector(
      onTap: () => _handleTicketplaceTap(context),
      child: Container(
        height: 196,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: _bgMid,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              Positioned.fill(
                child: _KenBurns(
                  duration: const Duration(seconds: 9),
                  child: Image.asset('assets/home_ticketplace.jpg',
                      fit: BoxFit.cover,
                      alignment: const Alignment(0, -0.44),
                      errorBuilder: (_, __, ___) => const SizedBox()),
                ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [_ink, _ink.withOpacity(0.55), _ink.withOpacity(0.0)],
                      stops: const [0.22, 0.46, 0.72],
                    ),
                  ),
                ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [_ink.withOpacity(0.55), _ink.withOpacity(0.0)],
                      stops: const [0.0, 0.26],
                    ),
                  ),
                ),
              ),
              // Liseré blanc en haut
              Positioned(left: 0, right: 0, top: 0, child: Container(height: 4, color: Colors.white)),
              Positioned(
                left: 12,
                right: 12,
                top: 14,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(children: [
                      Container(
                          width: 7, height: 7, decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white)),
                      const SizedBox(width: 6),
                      Text(l10n.home24OffersCaps,
                          style: const TextStyle(
                              fontFamily: tpFont, fontSize: 11, fontWeight: FontWeight.w800, color: Colors.white)),
                    ]),
                    const Icon(Icons.swap_horiz_rounded, color: Colors.white, size: 20),
                  ],
                ),
              ),
              Positioned(
                left: 12,
                right: 12,
                bottom: 14,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 30,
                      decoration: BoxDecoration(
                        color: _ink.withOpacity(0.7),
                        border: const Border(left: BorderSide(color: Colors.white, width: 3)),
                      ),
                      child: ClipRect(child: _buildTickerPrices()),
                    ),
                    const SizedBox(height: 8),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text('TICKETPLACE', style: _dStyle(28)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTickerPrices() {
    final items = [
      [l10n.homeStand, '90 MAD'],
      [l10n.homePitch, '70 MAD'],
      ['VIP', '600 MAD'],
    ];
    return _TickerColumn(items: items);
  }

  // Store → redirige directement vers /boutique
  Widget _buildStoreCard(BuildContext context) {
    return GestureDetector(
      onTap: () => _handleStoreTap(context),
      child: Container(
        height: 196,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: const Color(0xFFF3EEEC),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                height: 124,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    const _CrossfadeCycle(images: [
                      ['assets/home_store_1.jpg', 0.0, -0.08],
                      ['assets/home_store_2.jpg', 0.04, -0.36],
                      ['assets/home_store_3.jpg', 0.0, -0.36],
                    ]),
                    // Liseré tifo
                    Positioned(
                      left: 0,
                      top: 0,
                      bottom: 0,
                      width: 6,
                      child: Container(
                        color: const Color(0xFFD11A2A),
                        child: const CustomPaint(painter: _StripesPainter()),
                      ),
                    ),
                    Positioned(
                      left: 6,
                      bottom: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                        color: _redAccent,
                        child: Text(l10n.homeNew2627,
                            style: const TextStyle(
                                fontFamily: tpFont,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.8,
                                color: Colors.white)),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 14,
                right: 12,
                top: 137,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('STORE', style: _dStyle(28, color: _wacRed)),
                    const SizedBox(height: 3),
                    Text(l10n.homeKappaJerseys,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontFamily: tpFont, fontSize: 12, height: 1.25, color: _wacRed)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFanZoneCard(BuildContext context) {
    final cardWidth = MediaQuery.of(context).size.width - 32;
    return GestureDetector(
      onTap: () => _handleFanZoneTap(context),
      child: Container(
        height: 150,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), color: Colors.white),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              Positioned(
                left: 18,
                top: 0,
                bottom: 0,
                width: 170,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                      color: _wacRed,
                      child: Text(l10n.homeVipTicketCaps,
                          style: const TextStyle(
                              fontFamily: tpFont,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.6,
                              color: Colors.white)),
                    ),
                    const SizedBox(height: 8),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text('FAN ZONE', style: _dStyle(34, color: _wacRed)),
                    ),
                    const SizedBox(height: 6),
                    Text(l10n.homeQuizVoteCaps,
                        style: const TextStyle(
                            fontFamily: tpFont,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.4,
                            color: _wacRed)),
                  ],
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                bottom: 0,
                width: cardWidth * 0.46,
                child: ClipPath(
                  clipper: _FanZoneClip(),
                  child: Stack(fit: StackFit.expand, children: [
                    _KenBurns(
                      duration: const Duration(seconds: 9),
                      child: Image.asset('assets/home_fanzone.jpg',
                          fit: BoxFit.cover,
                          alignment: const Alignment(-0.2, 0.24),
                          errorBuilder: (_, __, ___) => Container(color: _redAccent)),
                    ),
                    const Opacity(opacity: 0.45, child: CustomPaint(painter: _StripesPainter())),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────────────────
  // BANNIÈRE WAC BRAND 170px
  // ───────────────────────────────────────────────────────────
  Widget _buildBrandBanner() {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => const _WacBrandWebViewPage()));
      },
      child: Container(
        height: 170,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), color: const Color(0xFF050505)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              Positioned(
                right: -10,
                top: 0,
                width: 230,
                height: 170,
                child: Image.asset('assets/home_wacbrand.jpg',
                    fit: BoxFit.cover,
                    alignment: const Alignment(0, -0.6),
                    errorBuilder: (_, __, ___) => const SizedBox()),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [const Color(0xFF050505), const Color(0xFF050505).withOpacity(0.0)],
                      stops: const [0.42, 0.75],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 16,
                top: 39,
                width: 190,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text('WAC BRAND', style: _dStyle(38, color: _wacRed)),
                    ),
                    const SizedBox(height: 6),
                    Text(l10n.homeBrandText,
                        style: TextStyle(fontFamily: tpFont, fontSize: 12, color: Colors.white.withOpacity(0.75))),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}

// ═══════════════════════════════════════════════════════════
// WIDGETS ANNEXES
// ═══════════════════════════════════════════════════════════

// ─── Squelettes de chargement (bloc qui « respire ») ───
class _SkeletonBox extends StatefulWidget {
  final double? width;
  final double height;
  final double radius;
  const _SkeletonBox({this.width, required this.height, this.radius = 8});
  @override
  State<_SkeletonBox> createState() => _SkeletonBoxState();
}

class _SkeletonBoxState extends State<_SkeletonBox> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..repeat(reverse: true);
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: _c,
        builder: (_, __) => Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.radius),
            color: Colors.white.withOpacity(0.08 + 0.10 * Curves.easeInOut.transform(_c.value)),
          ),
        ),
      );
}

/// Squelette du héros (partie événements) : mêmes emplacements que le contenu réel
class _HeroSkeleton extends StatelessWidget {
  final double topInset;
  const _HeroSkeleton({required this.topInset});
  @override
  Widget build(BuildContext context) => Stack(fit: StackFit.expand, children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF5A0A14), Color(0xFF3A050C), Color(0x002A040B)],
              stops: [0, 0.6, 1],
            ),
          ),
        ),
        Positioned(left: 20, top: topInset + 76, child: const _SkeletonBox(width: 120, height: 24, radius: 4)),
        Positioned(
          left: 20,
          right: 20,
          bottom: 26,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: const [
            _SkeletonBox(width: 150, height: 11, radius: 3),
            SizedBox(height: 10),
            _SkeletonBox(width: 260, height: 40, radius: 6),
            SizedBox(height: 10),
            _SkeletonBox(width: 220, height: 13, radius: 4),
            SizedBox(height: 16),
            Row(children: [
              _SkeletonBox(width: 140, height: 50, radius: 10),
              SizedBox(width: 10),
              _SkeletonBox(width: 130, height: 50, radius: 10),
            ]),
          ]),
        ),
        const Center(
          child: SizedBox(width: 26, height: 26, child: CircularProgressIndicator(strokeWidth: 2.4, color: Colors.white)),
        ),
      ]);
}

// ─── Titres « display » du prototype : Barlow Condensed italique ───
const _wacRed = Color(0xFFE3202F);

TextStyle _dStyle(double size, {Color color = Colors.white}) => TextStyle(
      fontFamily: 'BarlowCondensed',
      fontStyle: FontStyle.italic,
      fontWeight: FontWeight.w900,
      fontSize: size,
      height: 0.9,
      color: color,
    );

/// Effet Ken Burns (zoom lent aller-retour), désactivé si l'utilisateur réduit les animations.
class _KenBurns extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final double zoom;
  const _KenBurns({required this.child, this.duration = const Duration(seconds: 14), this.zoom = 0.08});

  @override
  State<_KenBurns> createState() => _KenBurnsState();
}

class _KenBurnsState extends State<_KenBurns> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: widget.duration);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.of(context).disableAnimations) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: _c,
        builder: (_, child) => Transform.scale(
          scale: 1.0 + widget.zoom * Curves.easeInOut.transform(_c.value),
          alignment: const Alignment(0, -0.4),
          child: child,
        ),
        child: SizedBox.expand(child: widget.child),
      );
}

/// Rayures diagonales du « tifo » (blanc 8 %)
class _StripesPainter extends CustomPainter {
  const _StripesPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = const Color(0x14FFFFFF)
      ..strokeWidth = 12;
    const step = 24.0;
    final h = size.height;
    for (double x = -h; x < size.width + h; x += step) {
      canvas.drawLine(Offset(x, h), Offset(x + h * 0.577, 0), p);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Images qui s'enchaînent en fondu (carte Store) : [chemin, alignX, alignY]
class _CrossfadeCycle extends StatefulWidget {
  final List<List<Object>> images;
  const _CrossfadeCycle({required this.images});
  @override
  State<_CrossfadeCycle> createState() => _CrossfadeCycleState();
}

class _CrossfadeCycleState extends State<_CrossfadeCycle> {
  int _i = 0;
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 4), (_) {
      if (mounted) setState(() => _i = (_i + 1) % widget.images.length);
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(fit: StackFit.expand, children: [
        for (var k = 0; k < widget.images.length; k++)
          AnimatedOpacity(
            opacity: k == _i ? 1 : 0,
            duration: const Duration(milliseconds: 900),
            child: _KenBurns(
              duration: const Duration(seconds: 9),
              child: Image.asset(
                widget.images[k][0] as String,
                fit: BoxFit.cover,
                alignment: Alignment((widget.images[k][1] as num).toDouble(), (widget.images[k][2] as num).toDouble()),
                errorBuilder: (_, __, ___) => Container(color: _redAccent),
              ),
            ),
          ),
      ]);
}

// ═══════════════════════════════════════════════════════════
// HÉROS : prochains matchs (API) en plein écran, défilement auto 6 s
// ═══════════════════════════════════════════════════════════
class _HomeHero extends StatefulWidget {
  final List<Map<String, dynamic>> events;
  final double topInset;
  final void Function(Map<String, dynamic> event) onOpen;
  final void Function(Map<String, dynamic> event) onMyTickets;
  final bool showMyTickets;
  final VoidCallback onAll;

  const _HomeHero({
    Key? key,
    required this.events,
    required this.topInset,
    required this.onOpen,
    required this.onMyTickets,
    this.showMyTickets = true,
    required this.onAll,
  }) : super(key: key);

  @override
  State<_HomeHero> createState() => _HomeHeroState();
}

class _HomeHeroState extends State<_HomeHero> {
  final PageController _controller = PageController();
  Timer? _timer;
  int _page = 0;

  /// Proportions (largeur / hauteur) des affiches, lues sur les images elles-mêmes
  final Map<String, double> _ratios = {};
  final List<(ImageStream, ImageStreamListener)> _streams = [];

  /// Hauteurs fixes autour de l'affiche
  static const double _topZone = 64 + 40; // boutons du haut + badge / « Voir tout »
  static const double _bottomZone = 106; // date · lieu + boutons + 20 px

  @override
  void initState() {
    super.initState();
    _startAutoPlay();
    for (final e in widget.events) {
      final url = tpEventImage(e);
      if (url == null || _ratios.containsKey(url)) continue;
      final st = NetworkImage(url).resolve(ImageConfiguration.empty);
      final l = ImageStreamListener((info, _) {
        if (mounted) setState(() => _ratios[url] = info.image.width / info.image.height);
      }, onError: (_, __) {});
      st.addListener(l);
      _streams.add((st, l));
    }
  }

  /// Affiche la plus haute du carrousel → toutes tiennent en pleine largeur sans être rognées
  double get _minRatio {
    final known = _ratios.values.where((r) => r > 0);
    return known.isEmpty ? 1.2 : known.reduce((a, b) => a < b ? a : b);
  }

  void _startAutoPlay() {
    _timer?.cancel();
    if (widget.events.length < 2) return;
    _timer = Timer.periodic(const Duration(seconds: 6), (_) {
      if (!mounted || !_controller.hasClients) return;
      _controller.animateToPage((_page + 1) % widget.events.length,
          duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
    });
  }

  @override
  void dispose() {
    for (final (st, l) in _streams) {
      st.removeListener(l);
    }
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  /// Compétition / journée si l'API la fournit
  String _comp(Map e) {
    for (final k in ['competition', 'competition_name', 'championship', 'category_name', 'journee', 'round']) {
      final v = e[k];
      if (v is Map && (v['name'] ?? '').toString().isNotEmpty) return v['name'].toString().toUpperCase();
      if (v != null && v is! Map && v.toString().trim().isNotEmpty) return v.toString().toUpperCase();
    }
    return '';
  }

  Widget _slide(Map<String, dynamic>? e) {
    final img = e == null ? null : tpEventImage(e);
    final date = e == null ? null : DateTime.tryParse(e['date']?.toString() ?? '');
    final isClosed = e != null && (e['is_closed'] == true || e['is_closed'] == 1);
    final isPast = date != null && DateTime.now().isAfter(date);
    final saleOpen = e != null && !isClosed && !isPast && e['disable_ticket'] != 1;
    final ended = e != null && tkEventEnded(e['date']); // terminé : ni « Découvrir » ni « Mes tickets »
    final comp = e == null ? '' : _comp(e);
    final title = e == null ? 'Wydad AC' : (e['name'] ?? '').toString();
    final venue = e == null ? '' : ((e['address'] ?? '').toString().trim().isNotEmpty ? e['address'].toString() : l10n.stadiumName);
    final meta = e == null ? '' : [if (date != null) tpEventDate(e['date']), venue].where((s) => s.isNotEmpty).join(' · ');

    // Mise en page : [en-tête + badge / Voir tout] · affiche entière (titre seul dessus) · date, lieu, boutons
    return GestureDetector(
      onTap: ended ? null : () => e == null ? widget.onAll() : widget.onOpen(e),
      child: DecoratedBox(
        // Noir plein derrière l'en-tête, l'affiche et les boutons, jusqu'à 20 px sous « Réserver / Mes tickets »
        // (le fondu vers la page se fait juste en dessous du bloc, voir _buildHero)
        decoration: const BoxDecoration(color: Color(0xFF000000)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          // Zone des boutons du haut (blason, cloche, menu) + badge de vente / « Voir tout »
          SizedBox(height: widget.topInset + 64),
          SizedBox(
            height: 40,
            child: Align(
              alignment: AlignmentDirectional.topStart,
              child: e == null
                  ? const SizedBox.shrink()
                  : Padding(
                      padding: const EdgeInsetsDirectional.only(start: 20),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        color: Colors.white.withOpacity(0.10),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          Container(
                            width: 7,
                            height: 7,
                            decoration: BoxDecoration(shape: BoxShape.circle, color: saleOpen ? Colors.white : Colors.grey),
                          ),
                          const SizedBox(width: 7),
                          Text(ended ? l10n.hmEventEndedCaps : saleOpen ? l10n.homeSaleOpenCaps : l10n.homeSaleClosedCaps,
                              style: const TextStyle(
                                  fontFamily: tpFont, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.1, color: Colors.white)),
                        ]),
                      ),
                    ),
            ),
          ),
          // Affiche de l'événement en entier (jamais rognée) ; seul le titre est posé dessus
          Expanded(
            child: _EventPoster(
              url: img,
              title: title.toUpperCase(),
            ),
          ),
          // Sous l'affiche : compétition, date · lieu, boutons
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 20), // 20 px sous les boutons
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              if (comp.isNotEmpty || meta.isNotEmpty)
                Text([comp, meta].where((s) => s.isNotEmpty).join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontFamily: tpFont, fontSize: 13, color: Colors.white.withOpacity(0.9))),
              const SizedBox(height: 12),
              // Terminé : place des boutons conservée
              if (ended) const SizedBox(height: 42),
              if (!ended)
                Row(children: [
                  // « Réserver » animé : reflet qui traverse le bouton + flèche qui avance, effet d'appui
                  Expanded(
                      child: _BookButton(
                    label: e == null ? l10n.homeSeeAll : l10n.hmBook,
                    onTap: () => e == null ? widget.onAll() : widget.onOpen(e),
                  )),
                  if (e != null && widget.showMyTickets) ...[
                    const SizedBox(width: 10),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => widget.onMyTickets(e),
                        child: Container(
                          height: 42,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white.withOpacity(0.06),
                            border: Border.all(color: Colors.white.withOpacity(0.45)),
                          ),
                          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                            const Icon(Icons.confirmation_num_outlined, color: Colors.white, size: 18),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(l10n.myTickets,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      fontFamily: tpFont, fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white)),
                            ),
                          ]),
                        ),
                      ),
                    ),
                  ],
                ]),
            ]),
          ),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final n = widget.events.length;
    final posterH = MediaQuery.of(context).size.width / _minRatio;
    return SizedBox(
      height: widget.topInset + _topZone + posterH + _bottomZone,
      child: Stack(children: [
      Positioned.fill(
        child: n == 0
            ? _slide(null)
            : Listener(
                onPointerDown: (_) => _timer?.cancel(),
                onPointerUp: (_) => _startAutoPlay(),
                child: PageView.builder(
                  controller: _controller,
                  itemCount: n,
                  onPageChanged: (i) => setState(() => _page = i),
                  itemBuilder: (_, i) => _slide(widget.events[i]),
                ),
              ),
      ),
      // « Voir tout » → liste des événements
      Positioned(
        right: 20,
        top: widget.topInset + 70,
        child: GestureDetector(
          onTap: widget.onAll,
          child: Container(
            height: 32,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(9),
              color: Colors.black.withOpacity(0.35),
              border: Border.all(color: Colors.white.withOpacity(0.3)),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Text(l10n.homeSeeAll,
                  style: TextStyle(fontFamily: tpFont, fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white.withOpacity(0.9))),
              const SizedBox(width: 4),
              const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 14),
            ]),
          ),
        ),
      ),
      if (n > 1)
        Positioned(
          left: 0,
          right: 0,
          bottom: 8,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(n, (i) {
              final active = i == _page;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.only(left: 5),
                width: active ? 22 : 8,
                height: 4,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2), color: active ? Colors.white : Colors.white.withOpacity(0.4)),
              );
            }),
          ),
        ),
    ]),
    );
  }
}

// ═══════════════════════════════════════════════════════════
// ACTUS (API) : swiper (glisser gauche/droite), défilement auto 6 s
// avec barres de progression, boutons « Voir l'actualité » et « Voir tout ».
// ═══════════════════════════════════════════════════════════
class _ActuSwiper extends StatefulWidget {
  final List<Map<String, String>> items;
  final VoidCallback onSeeAll;
  final void Function(String url) onVisit;
  /// true : actualités en héros de l'accueil (aucun match en vente)
  final bool hero;
  final double topInset;

  const _ActuSwiper({
    Key? key,
    required this.items,
    required this.onSeeAll,
    required this.onVisit,
    this.hero = false,
    this.topInset = 0,
  }) : super(key: key);

  @override
  State<_ActuSwiper> createState() => _ActuSwiperState();
}

class _ActuSwiperState extends State<_ActuSwiper> with SingleTickerProviderStateMixin {
  final PageController _pc = PageController();
  late final AnimationController _p = AnimationController(vsync: this, duration: const Duration(seconds: 6))
    ..addStatusListener((s) {
      if (s == AnimationStatus.completed) _go(1);
    });
  int _i = 0;

  @override
  void initState() {
    super.initState();
    if (widget.items.length > 1) _p.forward();
  }

  /// Actu suivante (+1) ou précédente (-1)
  void _go(int d) {
    final n = widget.items.length;
    if (!mounted || !_pc.hasClients || n < 2) return;
    final t = (_i + d) % n;
    final k = t < 0 ? t + n : t;
    if ((d > 0 && k == 0) || (d < 0 && k == n - 1)) {
      _pc.jumpToPage(k);
    } else {
      _pc.animateToPage(k, duration: const Duration(milliseconds: 450), curve: Curves.easeInOut);
    }
  }

  void _onPage(int i) {
    setState(() => _i = i);
    if (widget.items.length > 1) _p.forward(from: 0);
  }

  @override
  void dispose() {
    _p.dispose();
    _pc.dispose();
    super.dispose();
  }

  Widget _image(int k) {
    // Bannière : actus.png plein cadre, comme les images des autres actus
    if (_isBanner(k)) return Image.asset('assets/actus.png', fit: BoxFit.cover);
    final img = widget.items[k]['image'] ?? '';
    final fallback = Image.asset('assets/home_actu_${k % 2 + 1}.jpg', fit: BoxFit.cover);
    return img.isEmpty ? fallback : _netImage(img, fallback: fallback);
  }

  bool _isBanner(int k) => widget.items[k]['type'] == 'banner';

  String _url(int k) => widget.items.isEmpty ? '' : (widget.items[k]['url'] ?? '').trim();

  /// « Découvrir » visible : actu avec buttonurl, ou bannière actus.png
  bool _hasDiscover(int k) => _isBanner(k) || _url(k).isNotEmpty;

  /// Bannière → page des actualités ; actu → son lien (aucune action sans lien)
  void _open(int k) {
    if (_isBanner(k)) {
      widget.onSeeAll();
      return;
    }
    final url = _url(k);
    if (url.isNotEmpty) widget.onVisit(url);
  }

  /// Titre de la bannière actus.png, selon la langue de l'app
  String get _bannerTitle {
    switch (l10n.localeName) {
      case 'ar':
        return 'كل أخبار الوداد';
      case 'en':
        return 'All the Wydad news';
      default:
        return "Toute l'actualité du Wydad";
    }
  }

  Widget _discover(int k) => GestureDetector(
        onTap: () => _open(k),
        child: Container(
          height: widget.hero ? 42 : 36,
          padding: EdgeInsets.symmetric(horizontal: widget.hero ? 22 : 14),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Text(l10n.hmDiscover,
                style: TextStyle(
                    fontFamily: tpFont, fontSize: widget.hero ? 15 : 13, fontWeight: FontWeight.w800, color: _redAccent)),
            const SizedBox(width: 8),
            Icon(Icons.arrow_forward_rounded, color: _redAccent, size: widget.hero ? 16 : 14),
          ]),
        ),
      );

  Widget _slide(int k) {
    final hero = widget.hero;
    final title = (_isBanner(k) ? _bannerTitle : (widget.items[k]['title'] ?? '')).toUpperCase();
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _open(k),
      child: Stack(fit: StackFit.expand, children: [
        _KenBurns(duration: const Duration(seconds: 9), child: _image(k)),
        if (hero)
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xF0000000), Color(0x99000000), Color(0x33120104), Color(0x8C3A050C), Color(0xF223030A), Color(0xFF23030A)],
                stops: [0, .18, .38, .62, .9, 1],
              ),
            ),
          )
        else ...[
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [Color(0xF00B0103), Color(0xCC0B0103), Color(0x330B0103), Color(0x000B0103)],
                stops: [0, .42, .72, .85],
              ),
            ),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [Color(0x8C0B0103), Color(0x000B0103)],
                stops: [0, .45],
              ),
            ),
          ),
        ],
        // Rubrique + titre + « Découvrir »
        Positioned(
          left: hero ? 20 : 16,
          right: hero ? 20 : null,
          bottom: hero ? 24 : 16,
          width: hero ? null : MediaQuery.of(context).size.width * 0.55,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            if (!hero) ...[
              Text(l10n.homeNews.toUpperCase(),
                  style: TextStyle(
                      fontFamily: tpFont, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.4, color: Colors.white.withOpacity(0.85))),
              const SizedBox(height: 6),
            ],
            Text(title, maxLines: hero ? 3 : 3, overflow: TextOverflow.ellipsis, style: _dStyle(hero ? 46 : 24).copyWith(height: 0.95)),
            // « Découvrir » seulement si l'actu a un buttonurl
            if (_hasDiscover(k)) ...[
              SizedBox(height: hero ? 18 : 10),
              _discover(k),
            ],
          ]),
        ),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.items;
    final n = items.length;
    final hero = widget.hero;
    final barsTop = hero ? widget.topInset + 72 : 12.0;
    final body = Stack(children: [
      Positioned.fill(
        child: Listener(
          onPointerDown: (_) => _p.stop(),
          onPointerUp: (_) {
            if (n > 1) _p.forward();
          },
          child: PageView.builder(
            controller: _pc,
            itemCount: n,
            onPageChanged: _onPage,
            itemBuilder: (_, k) => _slide(k),
          ),
        ),
      ),
      // Barres de progression
      if (n > 1)
        Positioned(
          left: hero ? 20 : 16,
          right: hero ? 20 : 16,
          top: barsTop,
          child: IgnorePointer(
            child: Row(children: [
              for (var k = 0; k < n; k++) ...[
                if (k > 0) const SizedBox(width: 4),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: Container(
                      height: 3,
                      color: Colors.white.withOpacity(0.3),
                      alignment: Alignment.centerLeft,
                      child: AnimatedBuilder(
                        animation: _p,
                        builder: (_, __) => FractionallySizedBox(
                          widthFactor: k < _i ? 1 : (k == _i ? _p.value : 0),
                          child: Container(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ]),
          ),
        ),
      // Héros : libellé « ACTUALITÉS » sous les barres (ouvre la page des actualités)
      if (hero)
        Positioned(
          left: 20,
          top: barsTop + 14,
          child: GestureDetector(
            onTap: widget.onSeeAll,
            child: Row(children: [
              const Icon(Icons.article_outlined, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Text(l10n.homeNews.toUpperCase(),
                  style: const TextStyle(
                      fontFamily: tpFont, fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: 1.6, color: Colors.white)),
            ]),
          ),
        ),
      // Zones de tap : actu précédente / suivante (comme la maquette)
      if (n > 1) ...[
        Positioned(
          left: 0,
          top: hero ? barsTop + 40 : 24,
          bottom: hero ? 140 : 70,
          width: MediaQuery.of(context).size.width * 0.26,
          child: GestureDetector(behavior: HitTestBehavior.translucent, onTap: () => _go(-1)),
        ),
        Positioned(
          right: 0,
          top: hero ? barsTop + 40 : 24,
          bottom: hero ? 140 : 70,
          width: MediaQuery.of(context).size.width * 0.26,
          child: GestureDetector(behavior: HitTestBehavior.translucent, onTap: () => _go(1)),
        ),
      ],
    ]);
    if (hero) return ColoredBox(color: _ink, child: body);
    return Container(
      height: 214,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), color: _ink),
      child: ClipRRect(borderRadius: BorderRadius.circular(16), child: body),
    );
  }
}

/// Image réseau : placeholder.jpg pendant le chargement, [fallback] (ou placeholder) en cas d'erreur.
Widget _netImage(String url, {Alignment alignment = Alignment.center, Widget? fallback}) {
  Widget ph() => Image.asset('assets/placeholder.jpg', fit: BoxFit.cover, alignment: Alignment.center);
  return Image.network(
    url,
    fit: BoxFit.cover,
    alignment: alignment,
    loadingBuilder: (_, child, progress) => progress == null ? child : ph(),
    errorBuilder: (_, __, ___) => fallback ?? ph(),
  );
}

// Prix qui défilent (carte Ticketplace)
class _TickerColumn extends StatefulWidget {
  final List<List<String>> items;
  const _TickerColumn({required this.items});

  @override
  State<_TickerColumn> createState() => _TickerColumnState();
}

class _TickerColumnState extends State<_TickerColumn> {
  int _index = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 2500), (_) {
      if (mounted) setState(() => _index = (_index + 1) % widget.items.length);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        switchInCurve: const Cubic(0.6, 0, 0.2, 1),
        transitionBuilder: (child, animation) => SlideTransition(
          position: Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero).animate(animation),
          child: child,
        ),
        child: Row(
          key: ValueKey(_index),
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(widget.items[_index][0],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontFamily: tpFont, fontSize: 11, color: Colors.white)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Text(widget.items[_index][1].toUpperCase(), style: _dStyle(17)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Clip polygon pour la Fan Zone : (22% 0, 100% 0, 100% 100%, 0 100%)
class _FanZoneClip extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(size.width * 0.22, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

// ─────────────────────────────────────────────────────────────
// WEBVIEW WAC BRAND (utilisé uniquement par la bannière WAC Brand)
// ─────────────────────────────────────────────────────────────
class _WacBrandWebViewPage extends StatefulWidget {
  const _WacBrandWebViewPage({Key? key}) : super(key: key);

  @override
  State<_WacBrandWebViewPage> createState() => _WacBrandWebViewPageState();
}

class _WacBrandWebViewPageState extends State<_WacBrandWebViewPage> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(_bgBot)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) { if (mounted) setState(() => _isLoading = true); },
          onPageFinished: (_) { if (mounted) setState(() => _isLoading = false); },
        ),
      )
      ..loadRequest(Uri.parse('https://wacofficialbrand.com'));
  }


  /// Retour : page précédente du site si possible, sinon on quitte la WebView
  Future<bool> _handleBack() async {
    if (await _controller.canGoBack()) {
      await _controller.goBack();
      return false; // on reste dans la WebView
    }
    return true; // plus d'historique → on ferme
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _handleBack,
      child: Scaffold(
        backgroundColor: _bgBot,
        appBar: AppBar(
          backgroundColor: _bgMid,
          foregroundColor: Colors.white,
          // Flèche : même comportement que le bouton retour du téléphone
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () async {
              if (await _handleBack() && mounted) Navigator.pop(context);
            },
          ),
          title: const Text('WAC Brand',
              style: TextStyle(fontFamily: tpFont, fontWeight: FontWeight.w900)),
          actions: [
            // Croix : quitter directement la WebView
            IconButton(
              icon: const Icon(Icons.close),
              tooltip: l10n.homeClose,
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
        body: Stack(
          children: [
            WebViewWidget(controller: _controller),
            if (_isLoading)
              const Center(child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(_redAccent))),
          ],
        ),
      ),
    );
  }
}


/// Bouton « Réserver » de l'accueil : reflet lumineux toutes les ~3 s, flèche qui avance,
/// léger rétrécissement à l'appui
class _BookButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _BookButton({required this.label, required this.onTap});
  @override
  State<_BookButton> createState() => _BookButtonState();
}

class _BookButtonState extends State<_BookButton> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 2800))..repeat();
  bool _down = false;

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _down = true),
      onTapCancel: () => setState(() => _down = false),
      onTapUp: (_) => setState(() => _down = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _down ? 0.95 : 1,
        duration: const Duration(milliseconds: 120),
        child: AnimatedBuilder(
          animation: _c,
          builder: (_, __) {
            final t = _c.value;
            // Reflet : traverse le bouton pendant les 40 premiers % du cycle
            final sweep = (t / 0.4).clamp(0.0, 1.0);
            // Flèche : petit aller-retour pendant le reflet
            final nudge = t < 0.4 ? math.sin(sweep * math.pi) * 5 : 0.0;
            return Container(
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.25 * math.sin(sweep * math.pi)),
                    blurRadius: 14,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Stack(children: [
                  if (t < 0.4)
                    Positioned.fill(
                      child: FractionalTranslation(
                        translation: Offset(-1.2 + sweep * 2.4, 0),
                        child: Transform(
                          transform: Matrix4.skewX(-0.35),
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: [
                                _redAccent.withOpacity(0),
                                _redAccent.withOpacity(0.16),
                                _redAccent.withOpacity(0),
                              ]),
                            ),
                          ),
                        ),
                      ),
                    ),
                  Center(
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Text(widget.label,
                          style: const TextStyle(
                              fontFamily: tpFont, fontSize: 15, fontWeight: FontWeight.w800, color: _redAccent)),
                      const SizedBox(width: 8),
                      Transform.translate(
                        offset: Offset(nudge, 0),
                        child: const Icon(Icons.arrow_forward_rounded, color: _redAccent, size: 16),
                      ),
                    ]),
                  ),
                ]),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
// Affiche d'un événement affichée EN ENTIER (proportions réelles de l'image, sans rognage),
// le plus grand possible dans la place disponible. Dégradés noirs en haut et en bas de l'affiche
// pour la fondre dans le fond noir ; seul le titre de l'événement est posé dessus.
// ═══════════════════════════════════════════════════════════
class _EventPoster extends StatefulWidget {
  final String? url;
  final String title;
  const _EventPoster({required this.url, required this.title});
  @override
  State<_EventPoster> createState() => _EventPosterState();
}

class _EventPosterState extends State<_EventPoster> {
  static const _fallback = AssetImage('assets/home_hero.jpg');
  late ImageProvider _img = widget.url != null ? NetworkImage(widget.url!) : _fallback;
  double? _ratio;
  ImageStream? _stream;
  ImageStreamListener? _listener;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _resolve();
  }

  void _resolve() {
    _stop();
    final s = _img.resolve(createLocalImageConfiguration(context));
    _listener = ImageStreamListener((info, _) {
      if (!mounted) return;
      final r = info.image.width / info.image.height;
      if (_ratio != r) setState(() => _ratio = r);
    }, onError: (_, __) {
      // Image introuvable → visuel par défaut du club
      if (!mounted || _img == _fallback) return;
      setState(() {
        _img = _fallback;
        _ratio = null;
      });
      _resolve();
    });
    s.addListener(_listener!);
    _stream = s;
  }

  void _stop() {
    if (_stream != null && _listener != null) _stream!.removeListener(_listener!);
  }

  @override
  void dispose() {
    _stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ratio = _ratio;
    if (ratio == null) {
      // Chargement : bloc sombre aux proportions d'une affiche paysage
      return const Center(
        child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: _SkeletonBox(width: double.infinity, height: 190, radius: 12)),
      );
    }
    return LayoutBuilder(builder: (_, c) {
      // Toujours 100 % de la largeur ; hauteur selon les proportions de l'image
      var w = c.maxWidth;
      var h = w / ratio;
      if (h > c.maxHeight + 0.5) {
        // garde-fou (texte agrandi…) : on réduit plutôt que de rogner
        h = c.maxHeight;
        w = h * ratio;
      }
      return Center(
        child: SizedBox(
          width: w,
          height: h,
          child: Stack(fit: StackFit.expand, children: [
            Image(image: _img, fit: BoxFit.fill, gaplessPlayback: true),
            // Dégradé noir en haut (transition avec la zone des boutons)
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF000000), Color(0x00000000), Color(0x00000000), Color(0xB3000000), Color(0xFF000000)],
                  stops: [0, .18, .55, .85, 1],
                ),
              ),
            ),
            // Affiche plus étroite que l'écran : bords fondus dans le noir
            if (w < c.maxWidth - 1)
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF000000), Color(0x00000000), Color(0x00000000), Color(0xFF000000)],
                    stops: [0, .12, .88, 1],
                  ),
                ),
              ),
            // Seul le titre est sur l'image
            Positioned(
              left: 16,
              right: 16,
              bottom: 10,
              child: Text(widget.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: _dStyle(36).copyWith(shadows: const [Shadow(color: Color(0x99000000), blurRadius: 14, offset: Offset(0, 2))])),
            ),
          ]),
        ),
      );
    });
  }
}
