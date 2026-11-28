// A1 — Ticketplace (maquette finale vTp) : filtre sport, héros, garanties, « Matchs en revente »
import 'package:flutter/material.dart';
import 'ticketplace_service.dart';
import 'tp_ui.dart';
import 'event_listings_screen.dart';
import '/bottomnavigation.dart';
import '../l10n/l10n_global.dart';
import '../wallet/wallet_page.dart' show wpPager;

class TicketplaceEventsScreen extends StatefulWidget {
  final String token;
  final String? currentOrganizationId;

  const TicketplaceEventsScreen({
    Key? key,
    required this.token,
    this.currentOrganizationId,
  }) : super(key: key);

  @override
  State<TicketplaceEventsScreen> createState() => _TicketplaceEventsScreenState();
}

class _TicketplaceEventsScreenState extends State<TicketplaceEventsScreen> {
  List<Map<String, dynamic>> _events = [];
  bool _loading = true;
  final _matchsKey = GlobalKey();

  // Pagination : 5 matchs par page
  static const int _perPage = 5;
  int _pg = 1;

  @override
  void initState() {
    super.initState();
    tpSport.addListener(_onSport);
    _load();
  }

  @override
  void dispose() {
    tpSport.removeListener(_onSport);
    super.dispose();
  }

  void _onSport() {
    if (mounted) setState(() => _pg = 1);
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    List<Map<String, dynamic>> list = [];
    try {
      list = await TicketplaceService.getEvents(token: widget.token).timeout(const Duration(seconds: 13));
    } catch (_) {}
    if (mounted) {
      setState(() {
        _events = list;
        _loading = false;
      });
    }
  }

  void _goToBilletterie() {
    Navigator.pushReplacementNamed(context, '/events', arguments: {
      'token': widget.token,
      'organizationId': widget.currentOrganizationId,
    });
  }

  void _scrollToOffers() {
    final ctx = _matchsKey.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(ctx, duration: const Duration(milliseconds: 400), curve: Curves.easeOut);
    }
  }

  void _openAnnonces() {
    Navigator.pushNamed(context, '/mesAnnonces', arguments: {'token': widget.token}).then((_) => _load());
  }

  void _openOffers(Map<String, dynamic> e) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EventListingsScreen(
          token: widget.token,
          eventId: tpInt(e['id']),
          eventName: e['name']?.toString() ?? '',
          event: e,
          currentOrganizationId: widget.currentOrganizationId,
        ),
      ),
    ).then((_) => _load());
  }

  int _pages(List list) => (list.length / _perPage).ceil();

  List<Map<String, dynamic>> _slice(List<Map<String, dynamic>> list) {
    final pages = _pages(list);
    final p = _pg.clamp(1, pages < 1 ? 1 : pages);
    final start = (p - 1) * _perPage;
    return list.sublist(start, (start + _perPage).clamp(0, list.length));
  }

  @override
  Widget build(BuildContext context) {
    final list = _events.where(tpSportMatch).toList();
    return Scaffold(
      backgroundColor: tpBg3,
      body: Stack(children: [
        const Positioned.fill(child: TpBackground()),
        SafeArea(
          bottom: false,
          child: RefreshIndicator(
            color: tpBrand,
            onRefresh: _load,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 150),
              children: [
                const TpEventsHeader(),
                TpSegTabs(ticketplace: true, onBilletterie: _goToBilletterie),
                _hero(),
                _guarantees(),
                // Section matchs (.sec)
                Padding(
                  key: _matchsKey,
                  padding: const EdgeInsets.fromLTRB(20, 22, 20, 10),
                  child: Row(children: [
                    Expanded(child: Text(l10n.tpMatchesOnResale, style: tpTitleText(size: 16))),
                    if (!_loading) Text(l10n.tpNMatches('${list.length}'), style: tpText(size: 12, color: tpMuted)),
                  ]),
                ),
                if (_loading)
                  const Padding(
                    padding: EdgeInsets.only(top: 40),
                    child: Center(child: CircularProgressIndicator(color: Colors.white)),
                  )
                else if (list.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                        _events.isEmpty
                            ? l10n.tpNoMatchOnResale
                            : l10n.tpNoMatchTypeOnResale,
                        style: tpText(size: 14, color: tpMuted, h: 1.5)),
                  )
                else ...[
                  for (final e in _slice(list))
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                      child: _MatchCard(event: e, onOffers: () => _openOffers(e)),
                    ),
                  if (_pages(list) > 1)
                    ...wpPager(_pg.clamp(1, _pages(list)), _pages(list), list.length,
                        (p) => setState(() => _pg = p),
                        perPage: _perPage, range: l10n.tpMatchesRange),
                ],
              ],
            ),
          ),
        ),
        Positioned(
          left: 16,
          right: 16,
          bottom: 60,
          child: CustomBottomNavigation(
            currentIndex: 0,
            onTap: (index) {
              switch (index) {
                case 0:
                  _goToBilletterie();
                  break;
                case 1:
                  Navigator.pushNamed(context, '/boutique', arguments: {
                    'token': widget.token,
                    'organizationId': widget.currentOrganizationId,
                  });
                  break;
                case 2:
                  Navigator.pushReplacementNamed(context, '/acceuil', arguments: {
                    'token': widget.token,
                    'organizationId': widget.currentOrganizationId,
                  });
                  break;
                case 3:
                  Navigator.pushNamed(context, '/editProfile', arguments: {
                    'token': widget.token,
                    'toggleTheme': () {},
                    'setLanguage': (String s) {},
                    'isDarkMode': false,
                    'currentLocale': 'fr',
                  });
                  break;
              }
            },
            token: widget.token,
            organizationId: widget.currentOrganizationId,
          ),
        ),
      ]),
    );
  }

  // ─── Héros (.tph) ───
  Widget _hero() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          begin: Alignment(-0.6, -1),
          end: Alignment(0.6, 1),
          colors: [Color(0xFFD11A2A), Color(0xFFA8161F), Color(0xFF7A0D17)],
          stops: [0.0, 0.5, 1.0],
        ),
      ),
      child: Stack(clipBehavior: Clip.none, children: [
        // Mains levées (assets/hands.png, blanc transparent) à droite
        Positioned(
          right: -22,
          top: -18,
          bottom: -18,
          child: IgnorePointer(
            child: Opacity(
              opacity: 0.22,
              child: Image.asset('assets/hands.png', fit: BoxFit.fitHeight),
            ),
          ),
        ),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.shield_outlined, size: 14, color: Color(0xD9FFFFFF)),
            const SizedBox(width: 6),
            Text(l10n.tpOfficialResale, style: tpText(size: 12, w: FontWeight.w700, color: const Color(0xD9FFFFFF))),
          ]),
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 270),
            child: Text(l10n.tpHeroTitle, style: tpTitleText(size: 20)),
          ),
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 260),
            child: Text(l10n.tpHeroText,
                style: tpText(size: 13, color: tpMuted, h: 1.45)),
          ),
          const SizedBox(height: 14),
          Wrap(spacing: 10, runSpacing: 10, children: [
            TpWhiteBtn(label: l10n.tpSeeOffersDown, height: 42, fontSize: 14, onTap: _scrollToOffers),
            TpOutlineBtn(label: l10n.tpMyListings, onTap: _openAnnonces),
          ]),
        ]),
      ]),
    );
  }

  // ─── Garanties compactes (.guar2) ───
  Widget _guarantees() {
    Widget g(IconData i, String t) => Expanded(
          child: Column(children: [
            Icon(i, size: 15, color: Colors.white),
            const SizedBox(height: 5),
            Text(t, textAlign: TextAlign.center, style: tpText(size: 11, w: FontWeight.w700, h: 1.2)),
          ]),
        );
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 14, 16, 0),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      decoration: BoxDecoration(color: const Color(0x0DFFFFFF), borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        g(Icons.shield_outlined, l10n.tpCheckedTickets),
        g(Icons.swap_horiz_rounded, l10n.tpSecureTransfer),
        g(Icons.account_balance_wallet_outlined, l10n.tpProtectedPayment),
      ]),
    );
  }
}

// ─── Carte match (.mc) ───
class _MatchCard extends StatelessWidget {
  final Map<String, dynamic> event;
  final VoidCallback onOffers;
  const _MatchCard({required this.event, required this.onOffers});

  @override
  Widget build(BuildContext context) {
    final img = tpEventImage(event);
    final close = tpCloseShort(event['date']);
    final venue = (event['address'] ?? '').toString();

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: tpCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: tpLine),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Container(
            height: 80,
            width: 108,
            color: const Color(0xFF3A050C),
            child: img != null
                ? Image.network(img,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(Icons.sports_soccer, color: Color(0x80FFFFFF)))
                : const Icon(Icons.sports_soccer, color: Color(0x80FFFFFF)),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: GestureDetector(
            onTap: onOffers,
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(event['name']?.toString() ?? '',
                    maxLines: 1, overflow: TextOverflow.ellipsis, style: tpTitleText(size: 16)),
                const SizedBox(height: 6),
                _meta(Icons.calendar_today_outlined, tpEventDate(event['date']), const Color(0xCCFFFFFF)),
                if (close.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  _meta(Icons.schedule_rounded, l10n.tpResaleUntil('${close}'), tpGold),
                ],
                if (venue.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(venue, maxLines: 1, overflow: TextOverflow.ellipsis, style: tpText(size: 12, color: tpMuted)),
                ],
              ]),
            ),
          ),
        ),
      ]),
      // « Voir les offres » : pleine largeur de la carte, jaune, bien visible
      const SizedBox(height: 12),
      GestureDetector(
        onTap: onOffers,
        child: Container(
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFF961020),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: const Color(0xFF961020).withOpacity(0.35), blurRadius: 14, offset: const Offset(0, 4))],
          ),
          alignment: Alignment.center,
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.local_offer_rounded, color: Colors.white, size: 19),
            const SizedBox(width: 8),
            Text(l10n.tpSeeOffers, style: tpText(size: 15.5, w: FontWeight.w800, color: Colors.white)),
            const SizedBox(width: 6),
            const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 19),
          ]),
        ),
      ),
      ]),
    );
  }

  Widget _meta(IconData i, String t, Color c) => Row(children: [
        Icon(i, size: 13, color: c),
        const SizedBox(width: 6),
        Expanded(child: Text(t, maxLines: 1, overflow: TextOverflow.ellipsis, style: tpText(size: 12, color: c))),
      ]);
}
