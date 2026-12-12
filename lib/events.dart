import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'transfertHistory.dart';
import 'l10n/app_localizations.dart';
import 'bottomnavigation.dart';
import 'ticketplace/tp_ui.dart';
import 'l10n/l10n_global.dart';
import 'wallet/wallet_page.dart' show wpPager;
import 'sale_closed_dialog.dart';
import 'ticketplace/pay_config.dart';
import 'tp_dialog.dart';

// ─── Palette (maquette Ticketplace) ───────────────────────────
const _bg1 = Color(0xFF4A0710);
const _bg2 = Color(0xFF23030A);
const _bg3 = Color(0xFF120104);
const _card = Color(0xFF1A0207);
const _line = Color(0x17FFFFFF); // rgba(255,255,255,.09)
const _brand = Color(0xFFA8161F);
const _muted = Color(0x9EFFFFFF); // .62
const _faint = Color(0x73FFFFFF); // .45
const _font = 'Inter'; // texte (maquette)
const _title = 'Unbounded'; // titres (maquette)

class EventsPage extends StatefulWidget {
  final String? token;
  final String? currentOrganizationId;

  EventsPage({Key? key, this.token, this.currentOrganizationId}) : super(key: key);

  @override
  _EventsPageState createState() => _EventsPageState();
}

class _EventsPageState extends State<EventsPage> {
  List<Map<String, dynamic>> events = [];
  int offset = 0;
  int limit = 7;

  // Pagination : 5 matchs par page et par section
  static const int _perPage = 5;
  int _upPg = 1;
  int _pastPg = 1;
  bool isLoading = false;
  String? userEmail;

  AppLocalizations get l10n => AppLocalizations.of(context)!;
  bool get _isLoggedIn => widget.token != null && widget.token!.isNotEmpty;

  @override
  void initState() {
    super.initState();
    tpSport.addListener(_onSport);
    fetchEvents();
    _loadUserEmail();
  }

  @override
  void dispose() {
    tpSport.removeListener(_onSport);
    super.dispose();
  }

  void _onSport() {
    if (mounted) setState(() { _upPg = 1; _pastPg = 1; });
  }

  Future<void> _loadUserEmail() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => userEmail = prefs.getString('userEmail'));
  }

  // ═══════════════════════════════════════════════════════════
  // DONNÉES
  // ═══════════════════════════════════════════════════════════

  Future<void> fetchEvents() async {
    setState(() => isLoading = true);
    try {
      final response = await http.get(
        Uri.parse(
            "https://ticketing.ma/api/customer/events?offset=$offset&limit=$limit&organization_id=20"),
        headers: _isLoggedIn
            ? {"Authorization": "Bearer ${widget.token}", "Content-Type": "application/json"}
            : {"Content-Type": "application/json"},
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data["success"] == true && mounted) {
          setState(() {
            events = (data["data"] as List)
                .whereType<Map>()
                .map((e) => Map<String, dynamic>.from(e))
                .where((e) => DateTime.tryParse(e["date"]?.toString() ?? '') != null)
                .toList();
          });
        }
      }
    } catch (e) {
      print("Error fetching events: $e");
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  DateTime _date(Map<String, dynamic> e) => DateTime.parse(e["date"].toString()).toLocal();

  bool isEventOngoing(Map<String, dynamic> e) {
    final start = _date(e);
    final now = DateTime.now();
    return now.isAfter(start) && now.isBefore(start.add(const Duration(hours: 2)));
  }

  /// Prochains matchs (y compris en cours), du plus proche au plus lointain
  List<Map<String, dynamic>> get _upcoming {
    final limitDate = DateTime.now().subtract(const Duration(hours: 2));
    return events.where((e) => _date(e).isAfter(limitDate) && tpSportMatch(e)).toList()
      ..sort((a, b) => _date(a).compareTo(_date(b)));
  }

  /// Matchs passés, du plus récent au plus ancien
  List<Map<String, dynamic>> get _past {
    final limitDate = DateTime.now().subtract(const Duration(hours: 2));
    return events.where((e) => !_date(e).isAfter(limitDate) && tpSportMatch(e)).toList()
      ..sort((a, b) => _date(b).compareTo(_date(a)));
  }

  bool _saleOpen(Map<String, dynamic> e) {
    final isClosed = e["is_closed"] == true || e["is_closed"] == 1;
    return !isClosed && DateTime.now().isBefore(_date(e)) && e["disable_ticket"] != 1;
  }

  // ═══════════════════════════════════════════════════════════
  // NAVIGATION
  // ═══════════════════════════════════════════════════════════

  void _requireLogin(VoidCallback action) {
    if (_isLoggedIn) {
      action();
    } else {
      _showLoginDialog();
    }
  }

  /// Vente fermée → modal « Vente fermée » ; sinon page d'achat
  void _openReserve(Map<String, dynamic> e) {
    if (!_saleOpen(e)) {
      showSaleClosedDialog(context);
      return;
    }
    _doReserve(e);
  }

  void _doReserve(Map<String, dynamic> e) => _requireLogin(() {
    Navigator.pushNamed(context, '/acheterTicketInEvent', arguments: {
      "token": widget.token,
      "eventId": e["id"],
      "organizationId": widget.currentOrganizationId,
    });
  });

  void _openMyTickets(Map<String, dynamic> e) => _requireLogin(() {
    Navigator.pushNamed(context, '/ordersOfOneEvent', arguments: {
      "token": widget.token,
      "eventId": e["id"],
      "organizationId": widget.currentOrganizationId,
      "date_qr_code": e["date_qr_code"] ?? '',
    });
  });

  void _openTransfers(Map<String, dynamic> e) => _requireLogin(() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TransferHistoryPage(
          token: widget.token!,
          userEmail: userEmail ?? '',
          eventId: e["id"],
        ),
      ),
    );
  });

  void _openVote(Map<String, dynamic> e) => _requireLogin(() {
    Navigator.pushNamed(context, '/ratePlayers', arguments: {
      "token": widget.token,
      "eventId": e["id"].toString(),
      "organizationId": widget.currentOrganizationId,
      "eventData": e,
    });
  });

  void _openTicketplace() => _requireLogin(() async {
    // Ticketplace fermée si la revente OU le wallet est désactivé (organization-setting)
    final cfg = await TpPayConfig.quick();
    if (!mounted) return;
    if (!cfg.ticketplaceOpen) {
      showComingSoonDialog(context, l10n.ticketplaceLabel);
      return;
    }
    Navigator.pushNamed(context, '/ticketplace', arguments: {'token': widget.token});
  });

  void _handleBoutiqueTap(BuildContext context) {
    Navigator.pushNamed(context, '/boutique', arguments: {
      'token': widget.token ?? '',
      'organizationId': widget.currentOrganizationId,
    });
  }

  void _showLoginDialog() {
    showDialog(
      context: context,
      barrierColor: const Color(0x9E080002),
      builder: (ctx) => Dialog(
        backgroundColor: const Color(0xFF1E0208),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.lock_outline_rounded, size: 26, color: Colors.white),
              ),
              const SizedBox(height: 18),
              Text(l10n.loginRequired,
                  style: const TextStyle(
                      fontFamily: _font, fontSize: 19 * tpFs, fontWeight: FontWeight.w800, color: Colors.white)),
              const SizedBox(height: 10),
              Text(l10n.loginToAccess,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontFamily: _font, fontSize: 14 * tpFs, height: 1.45, color: _muted)),
              const SizedBox(height: 22),
              _WhiteButton(
                label: l10n.login,
                height: 50,
                expand: true,
                onTap: () {
                  Navigator.of(ctx).pop();
                  Navigator.pushNamed(context, '/login');
                },
              ),
              const SizedBox(height: 6),
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: Text(l10n.cancel,
                    style: const TextStyle(
                        fontFamily: _font, fontSize: 14 * tpFs, fontWeight: FontWeight.w600, color: Colors.white70)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════
  // BUILD
  // ═══════════════════════════════════════════════════════════

  @override
  Widget build(BuildContext context) {
    final upcoming = _upcoming;
    final past = _past;

    return Scaffold(
      backgroundColor: const Color(0xFF0B0103),
      body: Stack(
        children: [
          const _Background(),
          SafeArea(
            bottom: false,
            child: RefreshIndicator(
              color: _brand,
              onRefresh: fetchEvents,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.only(bottom: 150),
                children: [
                  // En-tête « Événements » + filtre par type d'événement (maquette B1)
                  const TpEventsHeader(),
                  // Onglets Billetterie / Ticketplace
                  _SegmentTabs(onTicketplace: _openTicketplace),

                  if (isLoading)
                    const Padding(
                      padding: EdgeInsets.only(top: 80),
                      child: Center(child: CircularProgressIndicator(color: Colors.white)),
                    )
                  else if (events.isEmpty)
                    _emptyState()
                  else ...[
                      if (upcoming.isEmpty && past.isEmpty)
                        Padding(
                          padding: EdgeInsets.fromLTRB(20, 24, 20, 0),
                          child: Text(l10n.btNoMatchType,
                              style: TextStyle(fontFamily: _font, fontSize: 14 * tpFs, height: 1.5, color: _muted)),
                        ),
                      if (upcoming.isNotEmpty) ...[
                        _sectionTitle(l10n.btUpcomingMatches, upcoming.length),
                        ..._paged(upcoming, _upPg, (p) => setState(() => _upPg = p)),
                      ],
                      if (past.isNotEmpty) ...[
                        _sectionTitle(l10n.btPastMatches, past.length),
                        ..._paged(past, _pastPg, (p) => setState(() => _pastPg = p)),
                      ],
                    ],
                ],
              ),
            ),
          ),
          // Barre de navigation
          Positioned(
            left: 16,
            right: 16,
            bottom: 60,
            child: CustomBottomNavigation(
              currentIndex: 0,
              onTap: (index) {
                switch (index) {
                  case 0:
                    break;
                  case 1:
                    _handleBoutiqueTap(context);
                    break;
                  case 2:
                    Navigator.pushReplacementNamed(context, '/acceuil', arguments: {
                      'token': widget.token ?? '',
                      'organizationId': widget.currentOrganizationId,
                    });
                    break;
                  case 3:
                    if (_isLoggedIn) {
                      Navigator.pushNamed(context, '/editProfile', arguments: {
                        'token': widget.token,
                        'toggleTheme': () {},
                        'setLanguage': (String) {},
                        'isDarkMode': false,
                        'currentLocale': 'fr',
                      });
                    } else {
                      _showLoginDialog();
                    }
                    break;
                }
              },
              token: widget.token ?? '',
              organizationId: widget.currentOrganizationId,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title, int count) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Expanded(
            child: Text(title,
                style: const TextStyle(
                    fontFamily: _title, fontSize: 16 * tpTitleFs, fontWeight: FontWeight.w700, color: Colors.white)),
          ),
          Text('$count ${count > 1 ? 'matchs' : 'match'}',
              style: const TextStyle(fontFamily: _font, fontSize: 12 * tpFs, color: _muted)),
        ],
      ),
    );
  }

  /// Une page de cartes (5 max) + le pager si plusieurs pages
  List<Widget> _paged(List<Map<String, dynamic>> list, int pg, void Function(int) go) {
    final pages = (list.length / _perPage).ceil();
    final p = pg.clamp(1, pages < 1 ? 1 : pages);
    final start = (p - 1) * _perPage;
    final slice = list.sublist(start, (start + _perPage).clamp(0, list.length));
    return [
      ..._cards(slice),
      if (pages > 1) ...[
        ...wpPager(p, pages, list.length, go, perPage: _perPage, range: l10n.tpMatchesRange),
        const SizedBox(height: 6),
      ],
    ];
  }

  List<Widget> _cards(List<Map<String, dynamic>> list) {
    return [
      for (final e in list)
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
          child: _matchCard(e),
        ),
    ];
  }

  /// Carte de match (.mc) : image + Réserver à gauche, infos + liens à droite
  Widget _matchCard(Map<String, dynamic> e) {
    final name = e["name"]?.toString() ?? '';
    final image = e["image"]?.toString() ?? '';
    final date = _date(e);
    final open = _saleOpen(e);

    String dateLabel;
    try {
      final d = DateFormat("EEE dd/MM/yyyy · HH:mm", 'fr').format(date);
      dateLabel = d[0].toUpperCase() + d.substring(1);
    } catch (_) {
      dateLabel = DateFormat("dd/MM/yyyy · HH:mm").format(date);
    }

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _line),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Colonne gauche : image + Réserver
          SizedBox(
            width: 108,
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    height: 80,
                    width: double.infinity,
                    color: const Color(0xFF3A050C),
                    child: image.isNotEmpty
                        ? Image.network(image,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const SizedBox.shrink())
                        : null,
                  ),
                ),
                const SizedBox(height: 8),
                _WhiteButton(
                  label: open ? l10n.btBook : l10n.btClosed,
                  height: 36,
                  expand: true,
                  enabled: open,
                  tapWhenDisabled: true,
                  onTap: () => _openReserve(e),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Colonne droite : infos + actions
          Expanded(
            child: SizedBox(
              height: 124,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 2),
                  Text(name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontFamily: _title, fontSize: 16 * tpTitleFs, fontWeight: FontWeight.w700, letterSpacing: -0.16, color: Colors.white)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today_outlined, size: 13, color: Color(0xCCFFFFFF)),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(dateLabel,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontFamily: _font, fontSize: 12 * tpFs, color: Color(0xCCFFFFFF))),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(l10n.stadiumName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontFamily: _font, fontSize: 12 * tpFs, color: _muted)),
                  const Spacer(),
                  // Actions
                  SizedBox(
                    height: 36,
                    child: Row(
                      children: [
                        Flexible(
                          child: _LinkButton(
                            icon: Icons.confirmation_number_outlined,
                            label: l10n.myTickets,
                            onTap: () => _openMyTickets(e),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Flexible(
                          child: isEventOngoing(e) && e["enable_vote_player"] == 1
                              ? _LinkButton(
                                  icon: Icons.star_rounded,
                                  label: l10n.vote,
                                  color: const Color(0xFFFFC107),
                                  onTap: () => _openVote(e),
                                )
                              : _LinkButton(
                                  icon: Icons.swap_horiz,
                                  label: l10n.btTransfers,
                                  onTap: () => _openTransfers(e),
                                ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 60, 32, 0),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.08),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.event_busy, color: Colors.white70, size: 26),
          ),
          const SizedBox(height: 14),
          Text(l10n.noEventsAvailable,
              textAlign: TextAlign.center,
              style: const TextStyle(fontFamily: _font, fontSize: 14 * tpFs, color: _muted)),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
// WIDGETS
// ═══════════════════════════════════════════════════════════

/// Fond : halo rouge + dégradé vertical
class _Background extends StatelessWidget {
  const _Background();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [_bg1, _bg2, _bg3],
              stops: [0.0, 0.52, 1.0],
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
}

/// Onglets Billetterie / Ticketplace (.seg)
class _SegmentTabs extends StatelessWidget {
  final VoidCallback onTicketplace;
  const _SegmentTabs({required this.onTicketplace});

  @override
  Widget build(BuildContext context) {
    Widget tab(String label, bool on, VoidCallback? onTap) {
      return Expanded(
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: on ? Colors.white.withOpacity(0.12) : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(label,
                style: TextStyle(
                  fontFamily: _font,
                  fontSize: 14 * tpFs,
                  fontWeight: on ? FontWeight.w700 : FontWeight.w500,
                  color: on ? Colors.white : Colors.white.withOpacity(0.6),
                )),
          ),
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      height: 38,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          tab(l10n.tpTicketing, true, null),
          tab('Ticketplace', false, onTicketplace),
        ],
      ),
    );
  }
}

/// Bouton blanc (.wbtn / .cta)
class _WhiteButton extends StatelessWidget {
  final String label;
  final double height;
  final bool expand;
  final bool enabled;
  /// Désactivé (gris) mais cliquable (ex. « Fermé » → modal)
  final bool tapWhenDisabled;
  final VoidCallback onTap;

  const _WhiteButton({
    required this.label,
    required this.onTap,
    this.height = 36,
    this.expand = false,
    this.enabled = true,
    this.tapWhenDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled || tapWhenDisabled ? onTap : null,
      child: Container(
        height: height,
        width: expand ? double.infinity : null,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: enabled ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: enabled ? null : Border.all(color: Colors.white.withOpacity(0.2)),
        ),
        child: Text(label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: _font,
              fontSize: height > 40 ? 15 : 13,
              fontWeight: FontWeight.w800,
              color: enabled ? _brand : Colors.white.withOpacity(0.4),
            )),
      ),
    );
  }
}

/// Lien texte avec icône (.lk)
class _LinkButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  const _LinkButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 4),
            Flexible(
              child: Text(label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontFamily: _font, fontSize: 11 * tpFs, fontWeight: FontWeight.w700, color: color)),
            ),
          ],
        ),
      ),
    );
  }
}
