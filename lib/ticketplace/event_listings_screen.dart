// A2 — Offres d'un match (maquette finale vOffers) :
// barre fixe « Filtres · Tri · N offres », puces de catégorie avec compteurs,
// lignes compactes (.orow), pagination par 10, feuilles « Filtrer et trier » / « Détails de l'offre »
import 'package:flutter/material.dart';
import 'ticketplace_service.dart';
import 'tp_ui.dart';
import 'pay_config.dart';
import 'buy_listing_screen.dart';
import '../l10n/l10n_global.dart';

class EventListingsScreen extends StatefulWidget {
  final String token;
  final int eventId;
  final String eventName;
  final Map<String, dynamic>? event;
  final String? currentOrganizationId;

  const EventListingsScreen({
    Key? key,
    required this.token,
    required this.eventId,
    required this.eventName,
    this.event,
    this.currentOrganizationId,
  }) : super(key: key);

  @override
  State<EventListingsScreen> createState() => _EventListingsScreenState();
}

class _EventListingsScreenState extends State<EventListingsScreen> {
  static const int perPage = 10;

  Map<String, dynamic>? _data;
  bool _loading = true;

  // Filtres (maquette : sort, cat, qty, max)
  String _sort = 'recent';
  int? _cat; // ticket_id
  int _qty = 0; // 0 = tous
  double _max = 1e9; // budget max (offre entière)
  int _page = 1;

  static Map<String, String> get _sortLabels => {
    'recent': l10n.tpSortRecent,
    'asc': l10n.tpSortPriceAsc,
    'desc': l10n.tpSortPriceDesc,
  };

  @override
  void initState() {
    super.initState();
    _load();
    // Frais acheteur (resale_buyer_fee_percentage) à jour
    TpPayConfig.load().then((_) {
      if (mounted) setState(() {});
    });
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    Map<String, dynamic>? d;
    try {
      // L'API pagine (limit/offset, 15 par défaut) : on récupère toutes les offres
      // par lots de 100, puis filtres, compteurs et pages de 10 se font côté app.
      const batch = 100;
      final all = <dynamic>[];
      var offset = 0;
      while (true) {
        final page = await TicketplaceService.getEventListings(
          token: widget.token,
          eventId: widget.eventId,
          sortBy: 'latest',
          limit: batch,
          offset: offset,
        ).timeout(const Duration(seconds: 13));
        if (page == null) break;
        d ??= page;
        final items = (page['listings'] as List?) ?? const [];
        all.addAll(items);
        final total = tpInt(page['total']);
        offset += items.length;
        if (items.isEmpty || items.length < batch || (total > 0 && offset >= total) || offset >= 2000) break;
      }
      if (d != null) d = {...d, 'listings': all};
    } catch (_) {}
    if (mounted) {
      setState(() {
        _data = d;
        _loading = false;
      });
    }
  }

  Map<String, dynamic> get _event {
    final fromApi = _data?['event'];
    return {
      if (fromApi is Map) ...Map<String, dynamic>.from(fromApi),
      if (widget.event != null) ...widget.event!,
    };
  }

  List<Map<String, dynamic>> get _all =>
      (_data?['listings'] as List? ?? []).whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList();

  List<Map<String, dynamic>> get _tickets =>
      (_data?['tickets'] as List? ?? []).whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList();

  // resale_price = prix total du lot (doc API)
  static double offerTotal(Map l) => tpNum(l['resale_price']);
  static int offerN(Map l) => tpInt(l['tickets_count']) > 0 ? tpInt(l['tickets_count']) : 1;
  static double offerUnit(Map l) => offerTotal(l) / offerN(l);
  static double buyerFee(Map l) => l['buyer_fee'] != null ? tpNum(l['buyer_fee']) : offerTotal(l) * tpBuyFee;
  static double buyerTotal(Map l) =>
      l['total_buyer_amount'] != null ? tpNum(l['total_buyer_amount']) : offerTotal(l) + buyerFee(l);
  static int ticketIdOf(Map l) => tpInt(l['ticket_id'] ?? l['ticket']?['id']);

  int _countCat(int? cat) => _all.where((o) => cat == null || ticketIdOf(o) == cat).length;

  List<Map<String, dynamic>> get _filtered {
    final L = _all
        .where((o) =>
            (_cat == null || ticketIdOf(o) == _cat) &&
            offerTotal(o) <= _max &&
            (_qty == 0 || offerN(o) == _qty))
        .toList();
    if (_sort == 'asc') {
      L.sort((a, b) => offerTotal(a).compareTo(offerTotal(b)));
    } else if (_sort == 'desc') {
      L.sort((a, b) => offerTotal(b).compareTo(offerTotal(a)));
    } else {
      L.sort((a, b) {
        final da = tpParseDate(a['created_at']) ?? DateTime(2000);
        final db = tpParseDate(b['created_at']) ?? DateTime(2000);
        return db.compareTo(da);
      });
    }
    return L;
  }

  int get _activeFilters => (_qty != 0 ? 1 : 0) + (_max < 1e9 ? 1 : 0) + (_cat != null ? 1 : 0);

  void _reset() => setState(() {
        _sort = 'recent';
        _cat = null;
        _qty = 0;
        _max = 1e9;
        _page = 1;
      });

  Future<void> _buy(Map<String, dynamic> l) async {
    final r = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BuyListingScreen(
          token: widget.token,
          listingId: tpInt(l['id']),
          currentOrganizationId: widget.currentOrganizationId,
          listing: l,
          event: _event,
        ),
      ),
    );
    if (!mounted) return;
    if (r == 'toTp') {
      Navigator.pop(context);
    } else {
      _load();
    }
  }

  // ─── Feuille : Filtrer et trier ───
  Future<void> _openFilters() async {
    await showTpSheet(context, builder: (ctx) {
      return StatefulBuilder(builder: (ctx, setS) {
        void apply(VoidCallback f) {
          f();
          _page = 1;
          setS(() {});
          setState(() {});
        }

        Widget group(String label, List<Widget> chips) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 18),
                TpLab(label),
                const SizedBox(height: 12),
                Wrap(spacing: 8, runSpacing: 8, children: chips),
              ],
            );

        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
          TpTitle(l10n.tpFilterSort, size: 18),
          group(l10n.tpSortByCaps, [
            for (final e in _sortLabels.entries)
              TpChip(label: e.value, on: _sort == e.key, onTap: () => apply(() => _sort = e.key)),
          ]),
          group(l10n.tpCategoryCaps, [
            TpChip(label: l10n.tpAllFem, on: _cat == null, onTap: () => apply(() => _cat = null)),
            for (final t in _tickets)
              TpChip(
                label: t['name']?.toString() ?? '',
                on: _cat == tpInt(t['id']),
                onTap: () => apply(() => _cat = tpInt(t['id'])),
              ),
          ]),
          group(l10n.tpTicketCountCaps, [
            for (final q in const [0, 1, 2, 3, 4])
              TpChip(label: q == 0 ? l10n.tpAllMasc : '$q', on: _qty == q, onTap: () => apply(() => _qty = q)),
          ]),
          group(l10n.tpMaxBudgetCaps, [
            for (final m in const [1e9, 100.0, 200.0, 400.0])
              TpChip(
                label: m >= 1e9 ? l10n.tpNoLimit : '${m.toStringAsFixed(0)} MAD',
                on: _max == m,
                onTap: () => apply(() => _max = m),
              ),
          ]),
          const SizedBox(height: 20),
          TpCta(label: l10n.tpShowNOffers('${_filtered.length}'), onTap: () => Navigator.pop(ctx)),
          TpCta2(label: l10n.tpReset, onTap: () => apply(_resetValues)),
        ]);
      });
    });
  }

  void _resetValues() {
    _sort = 'recent';
    _cat = null;
    _qty = 0;
    _max = 1e9;
  }

  // ─── Feuille : Détails de l'offre ───
  void _openInfo(Map<String, dynamic> l) {
    final gate = (l['zone'] ?? l['gate'] ?? '').toString();
    showTpSheet(context, builder: (ctx) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        TpTitle(l10n.tpOfferDetails, size: 18),
        TpRecap(rows: [
          TpKv(l10n.tpMatch, widget.eventName),
          TpKv(l10n.tpCategory, l['ticket_name']?.toString() ?? ''),
          if (gate.isNotEmpty) TpKv(l10n.tpAccess, gate),
          TpKv(l10n.tpTicketCount, '${offerN(l)}'),
          TpKv(l10n.tpSeller, l10n.tpSellerVerified('${l['seller_name'] ?? l10n.tpSupporter}')),
          TpKv(l10n.tpOfferPrice, tpMad(offerTotal(l))),
          TpKv(l10n.tpServiceFeeX(tpBuyFeeLabel), tpMad(buyerFee(l))),
        ], total: TpKv(l10n.tpTotalAmount, tpMad(buyerTotal(l)))),
        TpInfo(l10n.tpWholeOfferNote,
            icon: Icons.shield_outlined),
        const SizedBox(height: 16),
        TpCta(
          label: l10n.tpBuy,
          onTap: () {
            Navigator.pop(ctx);
            _buy(l);
          },
        ),
      ]);
    });
  }

  // ═══════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    final ev = _event;
    final L = _filtered;
    final pages = (L.length / perPage).ceil().clamp(1, 9999);
    final pg = _page.clamp(1, pages);
    final P = L.skip((pg - 1) * perPage).take(perPage).toList();
    final venue = (ev['address'] ?? ev['stadium'] ?? '').toString();
    final close = tpCloseLong(ev['date']);
    final dateStr = ev['date'] != null ? tpEventDate(ev['date']) : '';

    return TpScaffold(
      body: RefreshIndicator(
        color: tpBrand,
        onRefresh: _load,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const TpHeader(title: 'Ticketplace'),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    TpTitle(widget.eventName.isNotEmpty ? widget.eventName : (ev['name']?.toString() ?? '')),
                    if (dateStr.isNotEmpty || venue.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text([if (dateStr.isNotEmpty) dateStr, if (venue.isNotEmpty) venue].join(' · '),
                            style: tpText(size: 13, color: const Color(0xCCFFFFFF))),
                      ),
                    if (close.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Row(children: [
                          const Icon(Icons.schedule_rounded, size: 14, color: tpGold),
                          const SizedBox(width: 6),
                          Expanded(
                              child: Text(l10n.tpResaleOpenUntil('${close}'),
                                  style: tpText(size: 12.5, color: tpGold))),
                        ]),
                      ),
                  ]),
                ),
              ]),
            ),
            // Barre fixe (.fbar)
            SliverPersistentHeader(
              pinned: true,
              delegate: _FbarDelegate(child: _fbar(L.length)),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  if (_loading)
                    const Padding(
                      padding: EdgeInsets.only(top: 40),
                      child: Center(child: CircularProgressIndicator(color: Colors.white)),
                    )
                  else if (L.isEmpty) ...[
                    Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: Text(_all.isEmpty ? l10n.tpNoOfferForMatch : l10n.tpNoOfferFilters,
                          style: tpText(size: 14, color: tpMuted, h: 1.5)),
                    ),
                    if (_all.isNotEmpty) Align(alignment: Alignment.centerLeft, child: TpLink(label: l10n.tpResetFilters, onTap: _reset)),
                  ] else ...[
                    for (final o in P) _offerRow(o),
                    if (pages > 1) ..._pager(pg, pages, L.length),
                  ],
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fbar(int count) {
    Widget fbtn(IconData i, String label, {int badge = 0}) => GestureDetector(
          onTap: _openFilters,
          child: Container(
            height: 34,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0x0FFFFFFF),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0x38FFFFFF)),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(i, size: 15, color: Colors.white),
              const SizedBox(width: 6),
              Text(label, style: tpText(size: 12.5, w: FontWeight.w700)),
              if (badge > 0) ...[
                const SizedBox(width: 6),
                Container(
                  constraints: const BoxConstraints(minWidth: 18),
                  height: 18,
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(9)),
                  alignment: Alignment.center,
                  child: Text('$badge', style: tpText(size: 11, w: FontWeight.w800, color: tpBrand)),
                ),
              ],
            ]),
          ),
        );

    final cats = <List<Object?>>[
      [null, l10n.tpAllFem, _countCat(null)],
      for (final t in _tickets) [tpInt(t['id']), t['name']?.toString() ?? '', _countCat(tpInt(t['id']))],
    ].where((x) => (x[2] as int) > 0).toList();

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF2A040C), Color(0xFF22030A)],
        ),
        border: Border(bottom: BorderSide(color: Color(0x14FFFFFF))),
      ),
      padding: const EdgeInsets.only(top: 10, bottom: 8),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(children: [
            fbtn(Icons.tune_rounded, l10n.tpFilters, badge: _activeFilters),
            const SizedBox(width: 8),
            fbtn(Icons.swap_vert_rounded, _sortLabels[_sort]!),
            const Spacer(),
            Text(count > 1 ? l10n.tpNOffers('${count}') : l10n.tpNOffer('${count}'), style: tpText(size: 12, color: tpMuted)),
          ]),
        ),
        SizedBox(
          height: 46,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
            children: [
              for (final c in cats)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: _cchip(c[1] as String, c[2] as int, _cat == c[0], () => setState(() {
                        _cat = c[0] as int?;
                        _page = 1;
                      })),
                ),
            ],
          ),
        ),
      ]),
    );
  }

  Widget _cchip(String label, int n, bool on, VoidCallback onTap) => GestureDetector(
        onTap: onTap,
        child: Container(
          height: 36,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: on ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: on ? Colors.white : const Color(0x38FFFFFF)),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Text(label, style: tpText(size: 13, w: FontWeight.w700, color: on ? tpBrand : Colors.white)),
            const SizedBox(width: 4),
            Text('$n',
                style: tpText(size: 13, w: FontWeight.w600, color: (on ? tpBrand : Colors.white).withOpacity(0.6))),
          ]),
        ),
      );

  // ─── Ligne d'offre (.orow) ───
  Widget _offerRow(Map<String, dynamic> l) {
    final n = offerN(l);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0x12FFFFFF)))),
      child: Row(children: [
        Expanded(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _openInfo(l),
            child: Row(children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(color: const Color(0x1AFFFFFF), borderRadius: BorderRadius.circular(10)),
                alignment: Alignment.center,
                child: Text('×$n', style: tpTitleText(size: 14)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l['ticket_name']?.toString() ?? '',
                      maxLines: 1, overflow: TextOverflow.ellipsis, style: tpText(size: 14, w: FontWeight.w800)),
                  const SizedBox(height: 2),
                  Text(l10n.tpBySeller('${l['seller_name'] ?? l10n.tpASupporter}'),
                      maxLines: 1, overflow: TextOverflow.ellipsis, style: tpText(size: 11.5, color: tpMuted)),
                ]),
              ),
              const SizedBox(width: 8),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text(tpMad(offerTotal(l)),
                    style: tpText(size: 14, w: FontWeight.w800)
                        .copyWith(decoration: TextDecoration.underline, decorationColor: Colors.white)),
                const SizedBox(height: 2),
                Text(n > 1 ? l10n.tpPerTicket('${tpMad(offerUnit(l))}') : l10n.tpOneTicket, style: tpText(size: 11, color: tpMuted)),
              ]),
            ]),
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: () => _buy(l),
          child: Container(
            height: 32,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(9)),
            alignment: Alignment.center,
            child: Text(l10n.tpBuy, style: tpText(size: 12.5, w: FontWeight.w800, color: tpBrand)),
          ),
        ),
      ]),
    );
  }

  // ─── Pagination (.pager) ───
  List<Widget> _pager(int pg, int pages, int total) {
    final nums = <Object>[];
    for (var k = 1; k <= pages; k++) {
      if (k == 1 || k == pages || (k - pg).abs() <= 1) {
        nums.add(k);
      } else if (nums.isEmpty || nums.last != '…') {
        nums.add('…');
      }
    }
    Widget btn(String label, {bool on = false, VoidCallback? onTap}) => GestureDetector(
          onTap: onTap,
          child: Opacity(
            opacity: onTap == null && !on ? 0.3 : 1,
            child: Container(
              constraints: const BoxConstraints(minWidth: 36),
              height: 36,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: on ? Colors.white : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: on ? Colors.white : const Color(0x2EFFFFFF)),
              ),
              alignment: Alignment.center,
              child: Text(label, style: tpText(size: 13.5, w: FontWeight.w700, color: on ? tpBrand : Colors.white)),
            ),
          ),
        );
    void go(int p) => setState(() => _page = p);
    return [
      const SizedBox(height: 18),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        btn('‹', onTap: pg > 1 ? () => go(pg - 1) : null),
        for (final k in nums)
          k is int
              ? btn('$k', on: k == pg, onTap: k == pg ? null : () => go(k))
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Text('…', style: tpText(color: tpMuted)),
                ),
        btn('›', onTap: pg < pages ? () => go(pg + 1) : null),
      ]),
      const SizedBox(height: 8),
      Center(
        child: Text(l10n.tpOffersRange('${(pg - 1) * perPage + 1}', '${(pg * perPage).clamp(0, total)}', '${total}'),
            style: tpText(size: 12, color: tpMuted)),
      ),
    ];
  }
}

class _FbarDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;
  _FbarDelegate({required this.child});
  @override
  double get minExtent => 118;
  @override
  double get maxExtent => 118;
  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) =>
      Container(
        margin: const EdgeInsets.only(top: 14),
        child: OverflowBox(alignment: Alignment.topCenter, maxHeight: 104, child: child),
      );
  @override
  bool shouldRebuild(covariant _FbarDelegate oldDelegate) => true;
}
