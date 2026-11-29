// M1–M4 — Mes annonces (maquette vAnnonces + feuilles Modifier le prix / Retirer)
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'ticketplace_service.dart';
import 'tp_ui.dart';
import '../l10n/l10n_global.dart';
import '../wallet/wallet_page.dart' show wpPager;

// Statuts API (my-listings) : 0 Disponible | 1 Vendu | 2 Annulé | 3 Réservé | 4 Expiré
class ListingStatus {
  static const int available = 0;
  static const int sold = 1;
  static const int cancelled = 2;
  static const int reserved = 3;
  static const int expired = 4;
}

class MyListingsScreen extends StatefulWidget {
  final String token;
  const MyListingsScreen({Key? key, required this.token}) : super(key: key);

  @override
  State<MyListingsScreen> createState() => _MyListingsScreenState();
}

class _MyListingsScreenState extends State<MyListingsScreen> {
  List<Map<String, dynamic>> _listings = [];
  bool _loading = true;
  String _tab = 'cur';
  int _page = 1;
  static const int _perPage = 5;
  String _toast = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (!mounted) return;
    setState(() => _loading = true);
    List<Map<String, dynamic>> l = [];
    try {
      l = await TicketplaceService.getMyListings(token: widget.token).timeout(const Duration(seconds: 13));
    } catch (_) {}
    if (mounted) {
      setState(() {
        _listings = l;
        _loading = false;
      });
    }
  }

  List<Map<String, dynamic>> get _cur => _listings.where((l) => tpListingActive(l)).toList();
  List<Map<String, dynamic>> get _doneL => _listings.where((l) => !tpListingActive(l)).toList();

  String _d(dynamic raw) {
    final d = _parse(raw);
    return d == null ? '' : DateFormat('dd/MM/yyyy').format(d.toLocal());
  }

  /// Date API tolérante : ISO, « yyyy-MM-dd HH:mm:ss », « dd/MM/yyyy », timestamp (s ou ms)
  DateTime? _parse(dynamic raw) {
    if (raw == null) return null;
    if (raw is num) {
      final v = raw.toInt();
      return DateTime.fromMillisecondsSinceEpoch(v < 100000000000 ? v * 1000 : v);
    }
    final s = raw.toString().trim();
    if (s.isEmpty || s == 'null') return null;
    final iso = tpParseDate(s);
    if (iso != null) return iso;
    final m = RegExp(r'^(\d{1,2})[/-](\d{1,2})[/-](\d{4})').firstMatch(s);
    if (m != null) return DateTime(int.parse(m[3]!), int.parse(m[2]!), int.parse(m[1]!));
    final n = int.tryParse(s);
    return n == null ? null : _parse(n);
  }

  /// Première date trouvée parmi les clés (racine de l'annonce, puis commande/achat imbriqués)
  String _firstDate(Map<String, dynamic> l, List<String> keys) {
    final scopes = <dynamic>[l, l['order'], l['purchase'], l['buyer_order'], l['transaction'], l['resale']];
    for (final k in keys) {
      for (final sc in scopes) {
        if (sc is Map) {
          final v = _d(sc[k]);
          if (v.isNotEmpty) return v;
        }
      }
    }
    return '';
  }

  /// « Vendue le 28/11/2026 », ou juste le statut seul si l'API ne donne aucune date
  String _withDate(String Function(String) fmt, String d) => d.isEmpty ? '' : fmt(d);

  Future<void> _edit(Map<String, dynamic> l) async {
    final v = await tpEditListingPrice(context,
        token: widget.token, listing: l, title: l['event']?['name']?.toString() ?? '');
    if (v != null && mounted) {
      setState(() => _toast = l10n.tpNewPriceSaved('${tpMad(v)}'));
      _load();
    }
  }

  Future<void> _cancel(Map<String, dynamic> l) async {
    final ok = await tpCancelListing(context, token: widget.token, listing: l);
    if (ok && mounted) {
      setState(() {
        _toast = l10n.tpOfferRemoved;
      });
      _load();
    }
  }

  void _openOrder(Map<String, dynamic> l) {
    Navigator.pushNamed(context, '/ordersOfOneEvent', arguments: {
      'token': widget.token,
      'eventId': tpListingEventId(l),
    }).then((_) => _load());
  }

  @override
  Widget build(BuildContext context) {
    final cur = _cur, done = _doneL;
    final L = _tab == 'cur' ? cur : done;
    // Pagination : 5 annonces par page
    final pages = (L.length / _perPage).ceil().clamp(1, 9999);
    final pg = _page.clamp(1, pages);
    final P = L.skip((pg - 1) * _perPage).take(_perPage).toList();

    return TpScaffold(
      body: RefreshIndicator(
        color: tpBrand,
        onRefresh: _load,
        child: ListView(
          controller: _scroll,
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 100), // bas : 40 + 60 px
          children: [
            const TpHeader(title: 'Ticketplace'),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                TpTitle(l10n.tpMyListings, size: 24),
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(l10n.tpMyListingsSub,
                      style: tpText(size: 13, color: tpMuted)),
                ),
                // Onglets (.tabs2)
                Container(
                  margin: const EdgeInsets.only(top: 16),
                  decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0x14FFFFFF)))),
                  child: Row(children: [
                    _tabBtn('cur', l10n.tpActiveN('${cur.length}')),
                    const SizedBox(width: 22),
                    _tabBtn('done', l10n.tpEndedN('${done.length}')),
                  ]),
                ),
                if (_toast.isNotEmpty) TpToast(_toast),
                if (_loading)
                  const Padding(
                    padding: EdgeInsets.only(top: 40),
                    child: Center(child: CircularProgressIndicator(color: Colors.white)),
                  )
                else if (L.isEmpty)
                  _empty()
                else
                ...[
                  for (final l in P) _card(l),
                  if (pages > 1)
                    ...wpPager(pg, pages, L.length, _goPage, perPage: _perPage, range: l10n.tpOffersRange),
                ],
              ]),
            ),
          ],
        ),
      ),
    );
  }

  final _scroll = ScrollController();

  void _goPage(int p) {
    setState(() => _page = p);
    if (_scroll.hasClients) {
      _scroll.animateTo(0, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  Widget _tabBtn(String id, String label) {
    final on = _tab == id;
    return GestureDetector(
      onTap: () => setState(() {
        _tab = id;
        _page = 1;
        _toast = '';
      }),
      child: Container(
        padding: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: on ? Colors.white : Colors.transparent, width: 2)),
        ),
        child: Text(label, style: tpText(size: 14, w: FontWeight.w700, color: on ? Colors.white : const Color(0x80FFFFFF))),
      ),
    );
  }

  Widget _empty() {
    return Padding(
      padding: const EdgeInsets.only(top: 30),
      child: Column(children: [
        const TpTile(Icons.confirmation_number_outlined, size: 56),
        const SizedBox(height: 10),
        Text(_tab == 'cur' ? l10n.tpNoActiveListing : l10n.tpNoEndedListing,
            style: tpText(size: 16, w: FontWeight.w800)),
        const SizedBox(height: 6),
        Text(l10n.tpHowToResell,
            textAlign: TextAlign.center, style: tpText(size: 13.5, color: tpMuted, h: 1.5)),
        const SizedBox(height: 12),
        TpWhiteBtn(
          label: l10n.tpGoToTicketing,
          height: 42,
          fontSize: 14,
          onTap: () => Navigator.pushReplacementNamed(context, '/events', arguments: {'token': widget.token}),
        ),
      ]),
    );
  }

  // ─── Carte annonce (.ann) ───
  Widget _card(Map<String, dynamic> l) {
    final s = tpListingStatus(l);
    final ev = l['event']?['name']?.toString() ?? '';
    final cat = l['ticket']?['name']?.toString() ?? l['ticket_name']?.toString() ?? '';
    final n = tpListingCount(l);

    String st;
    Color stc;
    String date;
    switch (s) {
      case ListingStatus.reserved:
        st = l10n.tpReserved;
        stc = Colors.white;
        date = _withDate(l10n.tpListedOn, _firstDate(l, const ['created_at', 'listed_at']));
        break;
      case ListingStatus.sold:
        st = l10n.tpSoldPaid;
        stc = Colors.white;
        date = _withDate(l10n.tpSoldOn,
            _firstDate(l, const ['sold_at', 'purchased_at', 'paid_at', 'bought_at', 'completed_at', 'updated_at', 'created_at']));
        break;
      case ListingStatus.cancelled:
        st = l10n.tpRemoved;
        stc = const Color(0x80FFFFFF);
        date = _withDate(l10n.tpRemovedOn,
            _firstDate(l, const ['cancelled_at', 'canceled_at', 'removed_at', 'updated_at', 'created_at']));
        break;
      case ListingStatus.expired:
        st = l10n.tpExpired;
        stc = const Color(0x80FFFFFF);
        date = _withDate(l10n.tpNoBuyerRemovedOn,
            _firstDate(l, const ['expired_at', 'updated_at', 'created_at']));
        break;
      default:
        st = l10n.tpOnSale;
        stc = tpGold;
        date = _withDate(l10n.tpListedOn, _firstDate(l, const ['created_at', 'listed_at']));
    }
    final close = tpCloseShort(l['event']?['date']);
    final live = s == ListingStatus.available;
    final reserved = s == ListingStatus.reserved;

    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: tpCard, borderRadius: BorderRadius.circular(14), border: Border.all(color: tpLine)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Text(ev, style: tpTitleText(size: 15))),
          const SizedBox(width: 10),
          Text(st, style: tpText(size: 12, w: FontWeight.w700, color: stc)),
        ]),
        const SizedBox(height: 4),
        Row(children: [
          Expanded(child: Text('$n × $cat', style: tpText(size: 13, color: const Color(0xBFFFFFFF)))),
          Text(tpMad(tpListingTotal(l)),
              style: tpTitleText(size: 15)
                  .copyWith(decoration: TextDecoration.underline, decorationColor: Colors.white)),
        ]),
        const SizedBox(height: 4),
        Text(
            [tpListingRef(l), if (date.isNotEmpty) date, if (live && close.isNotEmpty) l10n.tpAutoRemoveOn('${close.replaceAll(' · ', ' ')}')]
                .join(' · '),
            style: tpText(size: 11.5, color: tpMuted)),
        if (live)
          Container(
            margin: const EdgeInsets.only(top: 10),
            padding: const EdgeInsets.only(top: 4),
            decoration: const BoxDecoration(border: Border(top: BorderSide(color: Color(0x14FFFFFF)))),
            child: Wrap(spacing: 16, children: [
              TpLink(label: l10n.tpEditPrice, onTap: () => _edit(l)),
              TpLink(label: l10n.tpRemove, color: tpErr, onTap: () => _cancel(l)),
              TpLink(label: l10n.tpSeeOrder, onTap: tpListingEventId(l) > 0 ? () => _openOrder(l) : null),
            ]),
          ),
        if (reserved)
          TpInfo(
              l10n.tpBeingPaid,
              icon: Icons.schedule_rounded),
      ]),
    );
  }
}
