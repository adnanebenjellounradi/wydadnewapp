import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'l10n/app_localizations.dart';
import 'bottomnavigation.dart';

// ─── Config ───────────────────────────────────────────────────
const String _kMediaBase = 'https://quizzbackoff.ma';
const String _kPartenairesUrl = 'https://quizzbackoff.ma/api/public/partenaires';
const Duration _kApiTimeout = Duration(seconds: 13);
const String _kViewPrefKey = 'store_view_mode';

// ─── Palette (maquette Store) ─────────────────────────────────
const _bgTop = Color(0xFF4A0710);
const _bgMid = Color(0xFF23030A);
const _bgBot = Color(0xFF120104);
const _gold = Color(0xFFFEE15A);
const _redAccent = Color(0xFFA8161F);

String _mediaUrl(String? path) {
  if (path == null || path.trim().isEmpty) return '';
  final s = path.trim();
  if (s.startsWith('http://') || s.startsWith('https://')) return s;
  return '$_kMediaBase$s';
}

/// Une entrée du Store : boutique officielle (fixe) ou partenaire (API)
class _StoreItem {
  final String nom;
  final String tier; // sous-titre affiché dans le panneau
  final String url;

  // Visuels : asset local (boutiques officielles) ou URL réseau (partenaires)
  final String bannerAsset;
  final String bannerUrl;
  final String logoAsset;
  final String logoUrl;
  final Color logoBg;
  final bool logoFill; // logo plein cadre (ex : Kappa sur fond rouge)

  const _StoreItem({
    required this.nom,
    required this.tier,
    this.url = '',
    this.bannerAsset = '',
    this.bannerUrl = '',
    this.logoAsset = '',
    this.logoUrl = '',
    this.logoBg = Colors.white,
    this.logoFill = false,
  });

  factory _StoreItem.fromPartenaireJson(Map<String, dynamic> j) {
    final aLaUne = j['partenairealaune'] == true || j['partenairealaune'] == 1;
    return _StoreItem(
      nom: (j['nompartenaire'] ?? '').toString().trim(),
      tier: aLaUne ? 'Partenaire principal' : 'Partenaire officiel',
      url: (j['urlsitepartenaire'] ?? '').toString().trim(),
      bannerUrl: _mediaUrl(j['imagepartenaire']?.toString()),
      logoUrl: _mediaUrl(j['logopartenaire']?.toString()),
    );
  }

  bool get hasBanner => bannerAsset.isNotEmpty || bannerUrl.isNotEmpty;
  bool get hasLogo => logoAsset.isNotEmpty || logoUrl.isNotEmpty;
  bool get hasUrl => url.isNotEmpty;

  String get fullUrl {
    if (url.isEmpty) return '';
    return (url.startsWith('http://') || url.startsWith('https://')) ? url : 'https://$url';
  }

  String get host => fullUrl
      .replaceFirst(RegExp(r'^https?://'), '')
      .replaceFirst(RegExp(r'/.*$'), '');
}

/// Boutiques officielles du club (section WAC STORES, fixe dans l'app)
const List<_StoreItem> _wacStores = [
  _StoreItem(
    nom: 'WAC Brand',
    tier: 'Marque officielle',
    url: 'https://wacofficialbrand.com',
    bannerAsset: 'assets/wacbrandbanner.jpg',
    logoAsset: 'assets/wacbrandlogo.png',
    logoBg: Colors.white,
  ),
  _StoreItem(
    nom: 'Kappa',
    tier: 'Équipementier officiel · Official WAC Store',
    url: 'https://kappastore.com',
    bannerAsset: 'assets/kappabanner.jpg',
    logoAsset: 'assets/kappabrandlogo.png',
    logoBg: Color(0xFFE30D17),
    logoFill: true,
  ),
];

enum _StoreView { banners, icons }

class BoutiquePage extends StatefulWidget {
  final String token;
  final String? organizationId;
  final VoidCallback toggleTheme;
  final VoidCallback toggleLanguage;
  final bool isDarkMode;
  final String currentLocale;

  BoutiquePage({
    Key? key,
    required this.token,
    this.organizationId,
    required this.toggleTheme,
    required this.toggleLanguage,
    required this.isDarkMode,
    required this.currentLocale,
  }) : super(key: key);

  @override
  _BoutiquePageState createState() => _BoutiquePageState();
}

class _BoutiquePageState extends State<BoutiquePage> {
  List<_StoreItem> _partenaires = [];
  bool _partenairesLoading = true;
  bool _partenairesError = false;
  _StoreView _view = _StoreView.banners;

  AppLocalizations get l10n => AppLocalizations.of(context)!;

  @override
  void initState() {
    super.initState();
    _loadViewPreference();
    _fetchPartenaires();
  }

  // ═══════════════════════════════════════════════════════════
  // DONNÉES
  // ═══════════════════════════════════════════════════════════

  Future<void> _loadViewPreference() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_kViewPrefKey);
    if (!mounted || saved == null) return;
    setState(() => _view = saved == 'icons' ? _StoreView.icons : _StoreView.banners);
  }

  Future<void> _setView(_StoreView v) async {
    if (_view == v) return;
    setState(() => _view = v);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kViewPrefKey, v == _StoreView.icons ? 'icons' : 'banners');
  }

  /// Partenaires depuis le back-office (déjà triés : à la une d'abord, puis par nom)
  Future<void> _fetchPartenaires() async {
    setState(() {
      _partenairesLoading = true;
      _partenairesError = false;
    });
    try {
      final response = await http
          .get(Uri.parse(_kPartenairesUrl), headers: {'Accept': 'application/json'})
          .timeout(_kApiTimeout);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true && data['data'] is List) {
          final list = (data['data'] as List)
              .whereType<Map>()
              .map((e) => _StoreItem.fromPartenaireJson(Map<String, dynamic>.from(e)))
              .where((p) => p.nom.isNotEmpty || p.hasBanner || p.hasLogo)
              .toList();
          if (!mounted) return;
          setState(() {
            _partenaires = list;
            _partenairesLoading = false;
          });
          return;
        }
      }
      throw Exception('HTTP ${response.statusCode}');
    } catch (e) {
      debugPrint('Erreur chargement partenaires : $e');
      if (!mounted) return;
      setState(() {
        _partenairesLoading = false;
        _partenairesError = true;
      });
    }
  }

  // ═══════════════════════════════════════════════════════════
  // NAVIGATION
  // ═══════════════════════════════════════════════════════════

  void _goHome() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacementNamed(context, '/acceuil', arguments: {
        'token': widget.token,
        'organizationId': widget.organizationId,
      });
    }
  }

  /// Toutes les entrées (WAC Brand, Kappa, partenaires) ouvrent leur site
  /// après le panneau de confirmation.
  void _onItemTap(_StoreItem item) => _showSiteSheet(item);

  void _openSite(_StoreItem item) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => _SiteWebViewPage(url: item.fullUrl, title: item.nom)),
    );
  }

  void _showLoginDialog() {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.75),
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: Container(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF5E0A13), Color(0xFF2E0409)],
            ),
            border: Border.all(color: Colors.white.withOpacity(0.16)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.lock_outline_rounded, color: Colors.white, size: 40),
              const SizedBox(height: 16),
              Text(l10n.loginRequired,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontFamily: 'urbanist', fontSize: 20, fontWeight: FontWeight.w900, color: Colors.white)),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _redAccent,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: () {
                    Navigator.pop(ctx);
                    Navigator.pushNamed(context, '/login');
                  },
                  child: Text(l10n.login,
                      style: const TextStyle(fontFamily: 'urbanist', fontWeight: FontWeight.w700, color: Colors.white)),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(l10n.cancel, style: TextStyle(color: Colors.white.withOpacity(0.7))),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Panneau « Vous allez quitter l'application WAC pour ouvrir le site de… »
  void _showSiteSheet(_StoreItem item) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: const Color(0xFF080002).withOpacity(0.62),
      isScrollControlled: true,
      builder: (ctx) => Container(
        padding: EdgeInsets.fromLTRB(20, 10, 20, 28 + MediaQuery.of(ctx).padding.bottom),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF3A060D), Color(0xFF1A0206)],
          ),
          border: Border(top: BorderSide(color: Colors.white.withOpacity(0.14))),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 18),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Row(
              children: [
                _LogoTile(item: item, size: 64, radius: 14),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.nom,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontFamily: 'urbanist', fontSize: 17, fontWeight: FontWeight.w700, color: Colors.white)),
                      const SizedBox(height: 3),
                      Text(item.tier,
                          style: TextStyle(
                              fontFamily: 'urbanist', fontSize: 12.5, color: Colors.white.withOpacity(0.6))),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              item.hasUrl
                  ? 'Vous allez quitter l\'application WAC pour ouvrir le site de ${item.nom}.'
                  : 'Le site de ${item.nom} n\'est pas encore disponible.',
              style: TextStyle(
                  fontFamily: 'urbanist', fontSize: 14, height: 1.55, color: Colors.white.withOpacity(0.85)),
            ),
            if (item.hasUrl) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  border: Border.symmetric(
                    horizontal: BorderSide(color: Colors.white.withOpacity(0.08)),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.language, size: 16, color: Colors.white.withOpacity(0.6)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(item.host,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontFamily: 'urbanist', fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    Navigator.pop(ctx);
                    _openSite(item);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text('Ouvrir le site',
                          style: TextStyle(
                              fontFamily: 'urbanist', fontSize: 15, fontWeight: FontWeight.w700, color: _redAccent)),
                      SizedBox(width: 8),
                      Icon(Icons.open_in_new, size: 15, color: _redAccent),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 8),
            SizedBox(
              height: 40,
              child: TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text('Rester sur l\'application',
                    style: TextStyle(
                        fontFamily: 'urbanist',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white.withOpacity(0.6))),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════
  // BUILD
  // ═══════════════════════════════════════════════════════════

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgBot,
      body: Stack(
        children: [
          _backgroundDecor(),
          SafeArea(
            bottom: false,
            child: RefreshIndicator(
              color: _redAccent,
              onRefresh: _fetchPartenaires,
              child: ListView(
                padding: const EdgeInsets.only(bottom: 124),
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  _buildHeader(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                    child: Text(
                      'Bienvenue dans le Store du Wydad. Retrouvez les boutiques officielles du club et les offres de nos partenaires.',
                      style: TextStyle(
                          fontFamily: 'urbanist', fontSize: 14, height: 1.55, color: Colors.white.withOpacity(0.6)),
                    ),
                  ),

                  // ── WAC STORES (fixe) ──
                  _buildGroupTitle('WAC STORES'),
                  _buildItems(_wacStores),

                  // ── NOS PARTENAIRES (API) ──
                  ..._buildPartenairesSection(),
                ],
              ),
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 40,
            child: CustomBottomNavigation(
              currentIndex: 1,
              onTap: (index) {
                switch (index) {
                  case 0:
                    Navigator.pushReplacementNamed(context, '/events', arguments: {
                      'token': widget.token,
                      'organizationId': widget.organizationId,
                    });
                    break;
                  case 1:
                    break;
                  case 2:
                    Navigator.pushReplacementNamed(context, '/acceuil', arguments: {
                      'token': widget.token,
                      'organizationId': widget.organizationId,
                    });
                    break;
                  case 3:
                    if (widget.token.isNotEmpty) {
                      Navigator.pushNamed(context, '/editProfile', arguments: {
                        'token': widget.token,
                        'toggleTheme': widget.toggleTheme,
                        'setLanguage': widget.toggleLanguage,
                        'isDarkMode': widget.isDarkMode,
                        'currentLocale': widget.currentLocale,
                      });
                    } else {
                      _showLoginDialog();
                    }
                    break;
                }
              },
              token: widget.token,
              organizationId: widget.organizationId,
            ),
          ),
        ],
      ),
    );
  }

  Widget _backgroundDecor() {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [_bgTop, _bgMid, _bgBot],
              stops: [0.0, 0.3, 1.0],
            ),
          ),
        ),
        Positioned(
          top: -140,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              width: 520,
              height: 520,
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
      ],
    );
  }

  // ─── Header : retour + « Store » + choix d'affichage ───
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: SizedBox(
        height: 44,
        child: Row(
          children: [
            GestureDetector(
              onTap: _goHome,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white.withOpacity(0.06),
                  border: Border.all(color: Colors.white.withOpacity(0.12)),
                ),
                child: const Icon(Icons.chevron_left, color: Colors.white, size: 22),
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Store',
                style: TextStyle(
                  fontFamily: 'urbanist',
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                  color: Colors.white,
                ),
              ),
            ),
            _buildViewSwitch(),
          ],
        ),
      ),
    );
  }

  Widget _buildViewSwitch() {
    Widget btn(_StoreView v, IconData icon, String tooltip) {
      final active = _view == v;
      return Tooltip(
        message: tooltip,
        child: GestureDetector(
          onTap: () => _setView(v),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 34,
            height: 30,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: active ? Colors.white.withOpacity(0.12) : Colors.transparent,
            ),
            child: Icon(icon, size: 17, color: active ? _gold : Colors.white.withOpacity(0.55)),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(11),
        color: Colors.white.withOpacity(0.07),
        border: Border.all(color: Colors.white.withOpacity(0.10)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          btn(_StoreView.icons, Icons.grid_view_rounded, 'Affichage en icônes'),
          const SizedBox(width: 2),
          btn(_StoreView.banners, Icons.view_agenda_outlined, 'Affichage en bannières'),
        ],
      ),
    );
  }

  Widget _buildGroupTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
      child: Text(title,
          style: TextStyle(
            fontFamily: 'urbanist',
            fontSize: 14,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.6,
            color: Colors.white.withOpacity(0.78),
          )),
    );
  }

  Widget _buildItems(List<_StoreItem> items) =>
      _view == _StoreView.banners ? _buildBanners(items) : _buildIcons(items);

  /// Section NOS PARTENAIRES : chargement / erreur / liste
  List<Widget> _buildPartenairesSection() {
    if (_partenairesLoading) {
      return [
        _buildGroupTitle('NOS PARTENAIRES'),
        const Padding(
          padding: EdgeInsets.only(top: 30),
          child: Center(child: CircularProgressIndicator(color: _redAccent)),
        ),
      ];
    }
    if (_partenairesError) {
      return [
        _buildGroupTitle('NOS PARTENAIRES'),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
          child: Row(
            children: [
              Expanded(
                child: Text('Impossible de charger les partenaires.',
                    style: TextStyle(fontFamily: 'urbanist', fontSize: 13, color: Colors.white.withOpacity(0.6))),
              ),
              TextButton.icon(
                onPressed: _fetchPartenaires,
                icon: const Icon(Icons.refresh, color: _gold, size: 18),
                label: Text(l10n.retry,
                    style: const TextStyle(fontFamily: 'urbanist', fontWeight: FontWeight.w700, color: _gold)),
              ),
            ],
          ),
        ),
      ];
    }
    // Aucun partenaire → la section n'est pas affichée
    if (_partenaires.isEmpty) return [];
    return [
      _buildGroupTitle('NOS PARTENAIRES'),
      _buildItems(_partenaires),
    ];
  }

  // ─── Affichage bannières : pleine largeur, empilées ───
  Widget _buildBanners(List<_StoreItem> list) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Column(
        children: [
          for (final item in list)
            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: _PressScale(
                onTap: () => _onItemTap(item),
                child: Semantics(
                  button: true,
                  label: item.nom,
                  child: AspectRatio(
                    aspectRatio: 2.12,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: const [
                          BoxShadow(color: Color(0x73000000), blurRadius: 28, offset: Offset(0, 12)),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: _bannerImage(item),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _bannerImage(_StoreItem item) {
    if (item.bannerAsset.isNotEmpty) {
      return Image.asset(item.bannerAsset,
          fit: BoxFit.cover, errorBuilder: (_, __, ___) => _bannerFallback(item));
    }
    if (item.bannerUrl.isNotEmpty) {
      return Image.network(item.bannerUrl,
          fit: BoxFit.cover, errorBuilder: (_, __, ___) => _bannerFallback(item));
    }
    return _bannerFallback(item);
  }

  /// Bannière de secours si pas d'image : logo + nom sur fond dégradé
  Widget _bannerFallback(_StoreItem item) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF5E0A13), Color(0xFF2E0409)],
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          _LogoTile(item: item, size: 72, radius: 16),
          const SizedBox(width: 16),
          Expanded(
            child: Text(item.nom,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    fontFamily: 'urbanist', fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // ─── Affichage icônes : grille 3 colonnes façon écran d'apps ───
  Widget _buildIcons(List<_StoreItem> list) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          const columns = 3;
          const gap = 12.0;
          final cellWidth = (constraints.maxWidth - gap * (columns - 1)) / columns;
          final tile = cellWidth.clamp(0.0, 96.0);
          return Wrap(
            spacing: gap,
            runSpacing: 26,
            children: [
              for (final item in list)
                SizedBox(
                  width: cellWidth,
                  child: _PressScale(
                    onTap: () => _onItemTap(item),
                    child: Semantics(
                      button: true,
                      label: item.nom,
                      child: Column(
                        children: [
                          _LogoTile(item: item, size: tile, radius: 24, shadow: true),
                          const SizedBox(height: 10),
                          Text(
                            item.nom,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'urbanist',
                              fontSize: 12.5,
                              fontWeight: FontWeight.w500,
                              color: Colors.white.withOpacity(0.88),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
// WIDGETS ANNEXES
// ═══════════════════════════════════════════════════════════

/// Tuile carrée avec le logo (fond propre à chaque marque)
class _LogoTile extends StatelessWidget {
  final _StoreItem item;
  final double size;
  final double radius;
  final bool shadow;

  const _LogoTile({
    required this.item,
    required this.size,
    required this.radius,
    this.shadow = false,
  });

  @override
  Widget build(BuildContext context) {
    final initial = item.nom.isNotEmpty ? item.nom[0].toUpperCase() : '?';
    final fallback = Center(
      child: Text(initial,
          style: TextStyle(
              fontFamily: 'urbanist', fontSize: size * 0.4, fontWeight: FontWeight.w900, color: _redAccent)),
    );

    Widget image;
    if (item.logoAsset.isNotEmpty) {
      image = Image.asset(item.logoAsset,
          fit: item.logoFill ? BoxFit.cover : BoxFit.contain, errorBuilder: (_, __, ___) => fallback);
    } else if (item.logoUrl.isNotEmpty) {
      image = Image.network(item.logoUrl,
          fit: item.logoFill ? BoxFit.cover : BoxFit.contain, errorBuilder: (_, __, ___) => fallback);
    } else {
      image = fallback;
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: item.logoBg,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: shadow
            ? const [BoxShadow(color: Color(0x59000000), blurRadius: 20, offset: Offset(0, 8))]
            : null,
      ),
      clipBehavior: Clip.antiAlias,
      // Logo plein cadre (Kappa) : pas de marge ; sinon logo centré avec marge
      padding: item.logoFill
          ? EdgeInsets.zero
          : EdgeInsets.symmetric(horizontal: size * 0.13, vertical: size * 0.19),
      child: SizedBox.expand(child: image),
    );
  }
}

/// Léger effet d'enfoncement au toucher
class _PressScale extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  const _PressScale({required this.child, required this.onTap});

  @override
  State<_PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<_PressScale> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _down = true),
      onTapCancel: () => setState(() => _down = false),
      onTapUp: (_) => setState(() => _down = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _down ? 0.985 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: widget.child,
      ),
    );
  }
}

/// WebView pour le site d'une marque / d'un partenaire.
/// Le bouton retour du téléphone navigue dans l'historique du site ;
/// on ne quitte la WebView que s'il n'y a plus de page précédente.
class _SiteWebViewPage extends StatefulWidget {
  final String url;
  final String title;
  const _SiteWebViewPage({required this.url, required this.title});

  @override
  State<_SiteWebViewPage> createState() => _SiteWebViewPageState();
}

class _SiteWebViewPageState extends State<_SiteWebViewPage> {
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
          onPageStarted: (_) {
            if (mounted) setState(() => _isLoading = true);
          },
          onPageFinished: (_) {
            if (mounted) setState(() => _isLoading = false);
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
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
          title: Text(widget.title,
              style: const TextStyle(fontFamily: 'urbanist', fontWeight: FontWeight.w900)),
          actions: [
            // Croix : quitter directement la WebView
            IconButton(
              icon: const Icon(Icons.close),
              tooltip: 'Fermer',
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
        body: Stack(
          children: [
            WebViewWidget(controller: _controller),
            if (_isLoading)
              const Center(child: CircularProgressIndicator(color: _redAccent)),
          ],
        ),
      ),
    );
  }
}
