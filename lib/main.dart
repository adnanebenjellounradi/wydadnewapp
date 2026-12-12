import 'wallet/wallet_lock.dart';
import 'push/push_service.dart';
import 'net_guard.dart';
import 'ticketplace/pay_config.dart';
import 'nav_home.dart';
import 'dart:io';

import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';
import 'screen_guard.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/l10n_global.dart';
import 'authentification/profile_pages.dart';
import 'ticketplace/tp_ui.dart' show tpFont, tpTitleFont;

import 'AcheterTicketInEvent.dart';
import 'loading.dart';
import 'wallet/wallet_page.dart';
import 'wallet/wallet_add_beneficiary_page.dart';
import 'wallet/wallet_service.dart';
import 'wallet/wallet_recharge_page.dart';
import 'wallet/wallet_recharge_method_page.dart';
import 'wallet/wallet_recharge_rib_page.dart';
import 'wallet/wallet_recharge_cash_page.dart';
import 'wallet/wallet_transfer_page.dart';
import 'wallet/wallet_withdraw_page.dart';
import 'wallet/wallet_withdraw_bank_page.dart';
import 'wallet/wallet_withdraw_cash_page.dart';
import 'wallet/wallet_history_page.dart';
import 'wallet/wallet_all_services_page.dart';
import 'wallet/wallet_account_page.dart';
import 'wallet/wallet_change_account_page.dart';
import 'presentation_page.dart';
import 'chatbot_page.dart';
import 'authentification/login.dart';
import 'acceuil.dart';
import 'events.dart';
import 'boutique.dart';
import 'mesCommandes.dart';
import 'tickets.dart';
import 'singleTicket.dart';
import 'authentification/inscription.dart';
import 'ordersofoneevent.dart';
import 'successPayment.dart';
import 'failPayment.dart';
import 'cmi_payment_boutique.dart';
import 'success_payment_boutique.dart';
import 'authentification/editProfile.dart';
import 'rateplayers.dart';
import 'formation.dart';
import 'wydadQuizz.dart';
import 'fanzone.dart';
import 'news_page.dart';
import 'l10n/app_localizations.dart';
import 'bottomnavigation.dart';
import 'ticketplace/ticketplace_events_screen.dart';
import 'ticketplace/my_listings_screen.dart';
import 'ticketplace/event_listings_screen.dart';
import 'ticketplace/buy_listing_screen.dart';
import 'ticketplace/publish_resale_screen.dart';

/// Échelle de toute l'interface (tailles + polices). 0.9 = −10 %. 1.0 = taille d'origine.
const double kUiScale = 0.9;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (Platform.isAndroid) {
    WebViewPlatform.instance = AndroidWebViewPlatform();
  } else if (Platform.isIOS) {
    WebViewPlatform.instance = WebKitWebViewPlatform();
  }
  await initializeDateFormatting('fr_FR', null);
  // Notifications push (FCM) : jeton, écouteurs, liste des notifs ; ignoré si Firebase n'est pas configuré
  await PushService.init();
  // Réglages de paiement / Wallet (enable_baas_wallet) : prêts avant le premier écran
  await TpPayConfig.init();
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDarkMode = false;
  String currentLocale = 'fr';

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isDarkMode = prefs.getBool('isDarkMode') ?? false;
      currentLocale = prefs.getString('locale') ?? 'fr';
    });
  }

  void toggleTheme() async {
    setState(() {
      isDarkMode = !isDarkMode;
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', isDarkMode);
  }

  void setLanguage(String newLocale) async {
    if (newLocale == currentLocale) return;
    setState(() {
      currentLocale = newLocale;
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('locale', currentLocale);
  }

  /// Transition entre pages : glissement latéral (style iOS) sur toutes les plateformes.
  /// La transition Android par défaut (« fade forwards ») peint un fond blanc
  /// (colorScheme.surface) pendant l'animation → flash blanc entre deux pages sombres.
  static const _pageTransitions = PageTransitionsTheme(builders: {
    TargetPlatform.android: CupertinoPageTransitionsBuilder(),
    TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
    TargetPlatform.windows: CupertinoPageTransitionsBuilder(),
    TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
    TargetPlatform.linux: CupertinoPageTransitionsBuilder(),
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData lightTheme = ThemeData(
      pageTransitionsTheme: _pageTransitions,
      fontFamily: tpFont,
      brightness: Brightness.light,
      scaffoldBackgroundColor: Colors.white,
      primaryColor: const Color(0xFFE41E26),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Color(0xFFE41E26)),
        titleTextStyle: TextStyle(
          color: Color(0xFFE41E26),
          fontFamily: tpTitleFont,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardColor: Colors.white.withOpacity(0.95),
      textTheme: _wydadTextTheme(ThemeData.light().textTheme.apply(
        fontFamily: tpFont,
        bodyColor: Colors.black,
        displayColor: Colors.black,
      )),
      colorScheme: const ColorScheme.light(
        primary: Color(0xFFE41E26),
        surface: Colors.white,
        onSurface: Colors.black,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFFE41E26),
        unselectedItemColor: Colors.grey[600],
        selectedLabelStyle:
        const TextStyle(fontFamily: tpFont, fontWeight: FontWeight.w600),
        unselectedLabelStyle: const TextStyle(fontFamily: tpFont),
      ),
    );

    final ThemeData darkTheme = ThemeData(
      pageTransitionsTheme: _pageTransitions,
      fontFamily: tpFont,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: Colors.black,
      primaryColor: const Color(0xFFE41E26),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.black,
        iconTheme: IconThemeData(color: Color(0xFFE41E26)),
        titleTextStyle: TextStyle(
          color: Color(0xFFE41E26),
          fontFamily: tpTitleFont,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardColor: Colors.grey[800]!.withOpacity(0.95),
      textTheme: _wydadTextTheme(ThemeData.dark().textTheme.apply(
        fontFamily: tpFont,
        bodyColor: Colors.white,
        displayColor: Colors.white,
      )),
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFFE41E26),
        surface: Colors.black,
        onSurface: Colors.white,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.black,
        selectedItemColor: const Color(0xFFE41E26),
        unselectedItemColor: Colors.grey[400],
        selectedLabelStyle:
        const TextStyle(fontFamily: tpFont, fontWeight: FontWeight.w600),
        unselectedLabelStyle: const TextStyle(fontFamily: tpFont),
      ),
    );

    return SecureApp(
      child: MaterialApp(
        navigatorKey: appNavigatorKey, // ouverture des notifications depuis un clic sur une notif push
        title: 'WydadTicketing',
        locale: Locale(currentLocale),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        debugShowCheckedModeBanner: false,
        theme: isDarkMode ? darkTheme : lightTheme,
        builder: (context, child) {
          // Traductions accessibles partout via `l10n` (l10n/l10n_global.dart)
          setGlobalL10n(AppLocalizations.of(context));
          // Taille de texte système plafonnée : évite les « RenderFlex overflowed »
          final mq = MediaQuery.of(context);
          final scale = (mq.textScaler.scale(10) / 10).clamp(0.9, 1.1);
          final base = mq.copyWith(textScaler: TextScaler.linear(scale));
          // Sans connexion internet : modal après un clic puis retour à l'accueil (net_guard.dart)
          final app = NetGuard.wrap(child ?? const SizedBox.shrink());
          if (kUiScale == 1.0) return MediaQuery(data: base, child: app);

          // Échelle globale : l'app est dessinée comme sur un écran plus large
          // (largeur / kUiScale) puis réduite → tailles, marges et polices × kUiScale.
          const s = kUiScale;
          final scaled = base.copyWith(
            size: mq.size / s,
            padding: mq.padding / s,
            viewPadding: mq.viewPadding / s,
            viewInsets: mq.viewInsets / s,
            systemGestureInsets: mq.systemGestureInsets / s,
            devicePixelRatio: mq.devicePixelRatio * s,
          );
          return SizedBox.expand(
            child: FittedBox(
              fit: BoxFit.fill,
              alignment: Alignment.topLeft,
              child: SizedBox(
                width: mq.size.width / s,
                height: mq.size.height / s,
                child: MediaQuery(data: scaled, child: app),
              ),
            ),
          );
        },
        initialRoute: '/',
        onGenerateRoute: (settings) {
          final args = settings.arguments as Map<String, dynamic>? ?? {};

          switch (settings.name) {
          // ═══════════════════════════════════════════════════════
          // ENTRY POINTS
          // ═══════════════════════════════════════════════════════
            case '/':
              return MaterialPageRoute(builder: (_) => LoadingPage());

            case '/presentation':
              return MaterialPageRoute(
                builder: (_) => const PresentationPage(),
              );

            case '/inscription':
              return MaterialPageRoute(builder: (_) => InscriptionPage());

            case '/login':
              return MaterialPageRoute(
                builder: (_) => Theme(
                  data: lightTheme,
                  child: LoginPage(),
                ),
              );

          // ═══════════════════════════════════════════════════════
          // WALLET
          // ═══════════════════════════════════════════════════════
            case '/wallet':
              return MaterialPageRoute(
                settings: settings,
                builder: (_) => BackToHome(
                  token: args['token'] as String? ?? '',
                  organizationId: args['organizationId']?.toString(),
                  // Verrou empreinte / Face ID / code avant d'afficher le wallet
                  child: WalletLockGate(
                    child: WalletPage(
                      token: args['token'] as String? ?? '',
                      organizationId: args['organizationId']?.toString(),
                    ),
                  ),
                ),
              );
            case '/walletAddBeneficiary':
              return MaterialPageRoute(
                builder: (_) => WalletAddBeneficiaryPage(
                  token: args['token'] as String? ?? '',
                  defaultPhone: args['phone']?.toString(),
                ),
              );
            case '/walletRechargeMethod':
              return MaterialPageRoute(
                builder: (_) => WalletRechargeMethodPage(
                    token: args['token'] as String? ?? ''),
              );
            case '/walletRecharge':
              return MaterialPageRoute(
                builder: (_) =>
                    WalletRechargePage(token: args['token'] as String? ?? ''),
              );
            case '/walletRechargeRib':
              return MaterialPageRoute(
                builder: (_) => WalletRechargeRibPage(
                    token: args['token'] as String? ?? ''),
              );
            case '/walletRechargeCash':
              return MaterialPageRoute(
                builder: (_) => WalletRechargeCashPage(
                    token: args['token'] as String? ?? ''),
              );
            case '/walletTransfer':
              return MaterialPageRoute(
                builder: (_) =>
                    WalletTransferPage(token: args['token'] as String? ?? ''),
              );
            case '/walletWithdraw':
              return MaterialPageRoute(
                builder: (_) =>
                    WalletWithdrawPage(token: args['token'] as String? ?? ''),
              );
            case '/walletWithdrawBank':
              return MaterialPageRoute(
                builder: (_) => WalletWithdrawBankPage(
                    token: args['token'] as String? ?? ''),
              );
            case '/walletWithdrawCash':
              return MaterialPageRoute(
                builder: (_) => WalletWithdrawCashPage(
                    token: args['token'] as String? ?? ''),
              );
            case '/walletHistory':
              return MaterialPageRoute(
                builder: (_) =>
                    WalletHistoryPage(token: args['token'] as String? ?? ''),
              );
            case '/walletTxDetail':
              return MaterialPageRoute(
                builder: (_) => WalletHistoryPage(
                  token: args['token'] as String? ?? '',
                  tx: args['tx'] is Map ? Map<String, dynamic>.from(args['tx'] as Map) : null,
                ),
              );
            case '/walletAllServices':
              return MaterialPageRoute(
                builder: (_) => WalletAllServicesPage(
                    token: args['token'] as String? ?? ''),
              );
            case '/walletAccount':
              return MaterialPageRoute(
                builder: (_) =>
                    WalletAccountPage(token: args['token'] as String? ?? ''),
              );
            case '/walletChangeAccount':
              return MaterialPageRoute(
                builder: (_) => WalletChangeAccountPage(
                    token: args['token'] as String? ?? ''),
              );
            case '/walletChangePin':
              return MaterialPageRoute(
                builder: (_) => WalletAccountPage(
                    token: args['token'] as String? ?? '', changePin: true),
              );

          // ═══════════════════════════════════════════════════════
          // MAIN APP
          // ═══════════════════════════════════════════════════════
            case '/home':
            case '/events':
            case '/boutique':
            case '/acceuil':
            case '/editProfile':
              final token = args['token'] as String? ?? '';
              final organizationId = args['organizationId']?.toString();
              final initialIndex = _getInitialIndex(settings.name);

              return MaterialPageRoute(
                settings: settings,
                builder: (_) => HomePage(
                  token: token,
                  organizationId: organizationId,
                  toggleTheme: toggleTheme,
                  setLanguage: setLanguage,
                  isDarkMode: isDarkMode,
                  currentLocale: currentLocale,
                  initialIndex: initialIndex,
                ),
              );

            // ═══════════════════════════════════════════════════════
            // PROFIL (maquette WAC-Profil) — P1 = '/editProfile'
            // ═══════════════════════════════════════════════════════
            case '/profileQr':
            case '/profileInfos':
            case '/profileChangePassword':
            case '/profileSecurity':
              final pToken = args['token'] as String? ?? '';
              final pProfile = args['profile'] is Map ? Map<String, dynamic>.from(args['profile'] as Map) : null;
              return MaterialPageRoute(
                builder: (_) => PfLoader(
                  token: pToken,
                  profile: pProfile,
                  builder: (p) => switch (settings.name) {
                    '/profileQr' => PfQrPage(token: pToken, profile: p),
                    '/profileSecurity' => PfSecurityPage(token: pToken, profile: p),
                    '/profileChangePassword' => PfInfosPage(token: pToken, profile: p, focusPassword: true),
                    _ => PfInfosPage(token: pToken, profile: p),
                  },
                ),
              );
            case '/profileNotifications':
              return MaterialPageRoute(builder: (_) => const PfNotificationsPage());
            case '/profileHelp':
              return MaterialPageRoute(builder: (_) => PfHelpPage(organizationId: args['organizationId']?.toString(), token: args['token']?.toString()));
            case '/alreadyConnected':
              return MaterialPageRoute(builder: (_) => PfAlreadyConnectedPage(serverMessage: args['message']?.toString()));
            case '/sessionEnded':
              return MaterialPageRoute(builder: (_) => const PfSessionEndedPage());
            case '/profileTerms':
              return MaterialPageRoute(builder: (_) => const PfTermsPage());

            case '/tickets':
              return MaterialPageRoute(
                builder: (_) => TicketsPage(
                  token: args['token'] ?? '',
                  orderId: args['orderId'] ?? '',
                  currentOrganizationId: args['organizationId'],
                ),
              );

            case '/singleTicket':
              return MaterialPageRoute(
                builder: (_) => SingleTicketPage(
                  token: args['token'] ?? '',
                  orderId: args['orderId'] ?? 0,
                  currentOrganizationId: args['organizationId'],
                  ticket: args['ticket'] ?? {},
                  event: args['event'] ?? {},
                  isTransferable: args['isTransferable'] ?? 0,
                  isQrCode: args['isQrCode'] ?? 0,
                  transferStatus: args['transferStatus'] ?? 0,
                  userEmail: args['userEmail'],
                  isSender: args['isSender'] ?? false,
                  senderEmail: args['senderEmail'],
                  orderData: args['orderData'],
                  category: args['category'] ?? '',
                ),
              );

            case '/ordersOfOneEvent':
              return MaterialPageRoute(
                builder: (_) => OrdersOfOneEventPage(
                  eventId: args["eventId"] ?? 0,
                  token: args['token'] ?? '',
                  currentOrganizationId: args['organizationId'],
                ),
              );

            case '/acheterTicketInEvent':
              return MaterialPageRoute(
                builder: (_) => AcheterTicketInEventPage(
                  token: args['token'] ?? '',
                  eventId: args['eventId'] ?? 0,
                  currentOrganizationId: args['organizationId'],
                ),
              );

            case '/successPayment':
              return MaterialPageRoute(
                builder: (_) => SuccessPaymentPage(
                  token: args['token'] ?? '',
                  order: args['order'] ?? {},
                  eventId: args['eventId'] ?? 0,
                  currentOrganizationId: args['organizationId'],
                ),
              );

            case '/failPayment':
              return MaterialPageRoute(
                builder: (_) => FailPaymentPage(
                  token: args['token'] ?? '',
                  eventId: args['eventId'] ?? 0,
                  currentOrganizationId: args['organizationId'],
                ),
              );

            case '/chatbot':
              return MaterialPageRoute(
                builder: (_) => ChatbotPage(
                  organizationId: args['organizationId']?.toString(),
                ),
              );

            case '/cmiPaymentBoutique':
              return MaterialPageRoute(
                builder: (_) => CMIPaymentWebViewBoutique(
                  amount: (args['amount'] is int
                      ? (args['amount'] as int).toDouble()
                      : args['amount'] as double? ?? 0.0),
                  orderData: args['orderData'] ?? {},
                  orderNumber: args['orderNumber'] ?? '',
                ),
              );

            case '/successPaymentBoutique':
              return MaterialPageRoute(
                builder: (_) => SuccessPaymentBoutiquePage(),
              );

            case '/mesCommandes':
              return MaterialPageRoute(
                builder: (_) => MesCommandesPage(
                  token: args['token'] ?? '',
                ),
              );

            case '/ticketplace':
              return MaterialPageRoute(
                builder: (_) => TicketplaceEventsScreen(
                  token: args['token'] ?? '',
                ),
              );

            case '/mesAnnonces':
              return MaterialPageRoute(
                builder: (_) => MyListingsScreen(
                  token: args['token'] ?? '',
                ),
              );

            case '/ticketplaceListings':
              return MaterialPageRoute(
                builder: (_) => EventListingsScreen(
                  token: args['token'] ?? '',
                  eventId: args['eventId'] ?? 0,
                  eventName: args['eventName'] ?? '',
                ),
              );

            case '/ticketplaceBuy':
              return MaterialPageRoute(
                builder: (_) => BuyListingScreen(
                  token: args['token'] ?? '',
                  listingId: args['listingId'] ?? 0,
                  currentOrganizationId: args['organizationId']?.toString(),
                ),
              );

            case '/ticketplacePublish':
              return MaterialPageRoute(
                builder: (_) => PublishResaleScreen(
                  token: args['token'] ?? '',
                  orderChildIds: List<int>.from(args['orderChildIds'] ?? []),
                  originalPrice: (args['originalPrice'] ?? 0).toDouble(),
                  matchName: args['matchName'] ?? '',
                ),
              );

            case '/ratePlayers':
              return MaterialPageRoute(
                builder: (_) => PlayerRatingPage(
                  token: args['token'] ?? '',
                  eventId: args['eventId']?.toString(),
                  organizationId: args['organizationId']?.toString(),
                  eventData: args['eventData'],
                ),
              );

            case '/news':
              return MaterialPageRoute(
                builder: (_) => WydadNewsPage(
                  token: args['token'],
                  currentOrganizationId: args['organizationId'],
                  facebookPageId: args['facebookPageId']?.toString(),
                  facebookPageToken: args['facebookPageToken']?.toString(),
                  graphApiVersion: args['graphApiVersion']?.toString(),
                ),
              );

            case '/fanzone':
              return MaterialPageRoute(
                builder: (_) => FanZonePage(
                  token: args['token']?.toString(),
                  organizationId: args['organizationId']?.toString(),
                ),
              );

            case '/wydadQuiz':
              return MaterialPageRoute(
                builder: (_) => WydadQuizPage(
                  token: args['token'],
                  currentOrganizationId: args['organizationId'],
                  userName: args['userName'] ?? l10n.mnPlayer,
                ),
              );

            case '/formation':
              return MaterialPageRoute(
                builder: (_) => FootballFormationPage(
                  token: args['token'] as String?,
                  eventId: args['eventId'] as String?,
                  organizationId: args['organizationId'] as String?,
                  eventData: args['eventData'] as Map<String, dynamic>?,
                ),
              );

            default:
              return null;
          }
        },
      ),
    );
  }

  int _getInitialIndex(String? routeName) {
    switch (routeName) {
      case '/events':
        return 0;
      case '/boutique':
        return 1;
      case '/acceuil':
      case '/home':
        return 2;
      case '/editProfile':
        return 3;
      case '/mesCommandes':
        return 2;
      default:
        return 2;
    }
  }
}

// ─────────────────────────────────────────────────────────────
// HomePage — SANS bottomNavigationBar (gérée par chaque page)
// ─────────────────────────────────────────────────────────────
class HomePage extends StatefulWidget {
  final String token;
  final String? organizationId;
  final VoidCallback toggleTheme;
  final Function(String) setLanguage;
  final bool isDarkMode;
  final String currentLocale;
  final int initialIndex;

  const HomePage({
    Key? key,
    required this.token,
    this.organizationId,
    required this.toggleTheme,
    required this.setLanguage,
    required this.isDarkMode,
    required this.currentLocale,
    this.initialIndex = 0,
  }) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late int _currentIndex;
  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _initPages();
  }

  void _initPages() {
    _pages = [
      EventsPage(
        token: widget.token,
        currentOrganizationId: widget.organizationId,
      ),
      BoutiquePage(
        token: widget.token,
        organizationId: widget.organizationId,
        toggleTheme: widget.toggleTheme,
        toggleLanguage: () {},
        isDarkMode: widget.isDarkMode,
        currentLocale: widget.currentLocale,
      ),
      AcceuilPage(
        token: widget.token,
        organizationId: widget.organizationId,
        toggleTheme: widget.toggleTheme,
        setLanguage: widget.setLanguage,
        isDarkMode: widget.isDarkMode,
        currentLocale: widget.currentLocale,
      ),
      EditProfilePage(
        token: widget.token,
        toggleTheme: widget.toggleTheme,
        setLanguage: widget.setLanguage,
        isDarkMode: widget.isDarkMode,
        currentLocale: widget.currentLocale,
      ),
    ];
  }

  @override
  void didUpdateWidget(HomePage oldWidget) {
    super.didUpdateWidget(oldWidget);
    // ✅ Mise à jour de _currentIndex si initialIndex change
    if (widget.initialIndex != oldWidget.initialIndex) {
      _currentIndex = widget.initialIndex;
    }
    if (widget.currentLocale != oldWidget.currentLocale ||
        widget.isDarkMode != oldWidget.isDarkMode) {
      _initPages();
    }
    setState(() {});
  }

  // Navigation interne déclenchée par les pages enfants
  void _navigateTo(int index) {
    if (index == _currentIndex) return;
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Événements, Boutique, Profil : le retour ramène toujours à l'accueil
      body: _currentIndex == 2
          ? _pages[_currentIndex]
          : BackToHome(token: widget.token, organizationId: widget.organizationId, child: _pages[_currentIndex]),
      // ⚠️ PLUS de bottomNavigationBar ici.
      // Chaque page (acceuil, events, boutique, profile) affiche
      // sa propre CustomBottomNavigation en Positioned overlay.
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Sécurisation app
// ─────────────────────────────────────────────────────────────
class SecureApp extends StatefulWidget {
  final Widget child;
  const SecureApp({required this.child});

  @override
  _SecureAppState createState() => _SecureAppState();
}

class _SecureAppState extends State<SecureApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // _initializeSecurity(); // décommenter si tu veux activer la protection
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _initializeSecurity() async {
    try {
      if (Platform.isAndroid) {
        await ScreenGuard.preventScreenshotOn();
      } else if (Platform.isIOS) {
        await ScreenGuard.preventScreenshotOn();
        await ScreenGuard.protectDataLeakageWithBlur();
      }
    } catch (e) {
      debugPrint("Erreur d'initialisation de sécurité : $e");
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (Platform.isIOS) {
      switch (state) {
        case AppLifecycleState.inactive:
        case AppLifecycleState.paused:
          _toggleBlur(true);
          break;
        case AppLifecycleState.resumed:
          _toggleBlur(false);
          break;
        default:
          break;
      }
    }
  }

  Future<void> _toggleBlur(bool enable) async {
    try {
      if (enable) {
        await ScreenGuard.protectDataLeakageWithBlur();
      } else {
        await ScreenGuard.protectDataLeakageWithBlurOff();
      }
    } catch (e) {
      debugPrint("Erreur lors du changement de flou : $e");
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// Inter partout, Unbounded pour les titres (display / headline / title)
TextTheme _wydadTextTheme(TextTheme t) {
  TextStyle? u(TextStyle? x) => x?.copyWith(fontFamily: tpTitleFont, fontWeight: FontWeight.w700);
  return t.copyWith(
    displayLarge: u(t.displayLarge),
    displayMedium: u(t.displayMedium),
    displaySmall: u(t.displaySmall),
    headlineLarge: u(t.headlineLarge),
    headlineMedium: u(t.headlineMedium),
    headlineSmall: u(t.headlineSmall),
    titleLarge: u(t.titleLarge),
  );
}
