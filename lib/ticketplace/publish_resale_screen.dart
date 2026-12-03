// V5–V8 — Revendre des billets (maquette vStep1 / vStep2 / vStep3 / vDone)
import 'dart:async';
import 'package:flutter/material.dart';
import 'ticketplace_service.dart';
import 'tp_ui.dart';
import 'pay_config.dart';
import '../l10n/l10n_global.dart';
import '../ticket_rules.dart';

/// Billet proposé à la revente (étape 1)
class TpResaleTicket {
  final int id; // order_child id
  final String label; // "Billet 1 · Tribune Nord"
  final String ref; // N° du billet
  final String place; // "Porte 5 · Place A23"
  final double price; // prix facial
  const TpResaleTicket({required this.id, required this.label, this.ref = '', this.place = '', this.price = 0});
}

class PublishResaleScreen extends StatefulWidget {
  final String token;
  final List<int> orderChildIds; // billets présélectionnés
  final double originalPrice; // prix d'origine TOTAL de ces billets
  final String matchName;
  // Optionnels (depuis la commande)
  final List<TpResaleTicket>? tickets;
  final String? ticketName;
  final String? orderRef;
  final dynamic eventDate;
  final int? organizationId;

  const PublishResaleScreen({
    Key? key,
    required this.token,
    required this.orderChildIds,
    required this.originalPrice,
    required this.matchName,
    this.tickets,
    this.ticketName,
    this.orderRef,
    this.eventDate,
    this.organizationId,
  }) : super(key: key);

  @override
  State<PublishResaleScreen> createState() => _PublishResaleScreenState();
}

class _PublishResaleScreenState extends State<PublishResaleScreen> {
  late int _step; // 1 Billets · 2 Prix · 3 Vérification · 4 En vente
  late int _firstStep;
  late List<TpResaleTicket> _tickets;
  final Set<int> _sel = {};
  final _priceCtrl = TextEditingController();
  final List<bool> _checks = [false, false];
  Map<String, dynamic>? _pricing;
  Timer? _debounce;
  bool _publishing = false;
  String _error = '';
  Map<String, dynamic>? _result;

  @override
  void initState() {
    super.initState();
    // Frais vendeur (resale_seller_fee_percentage) à jour
    TpPayConfig.load().then((_) {
      if (mounted) setState(() {});
    });
    final n = widget.orderChildIds.length;
    final unit = n > 0 ? widget.originalPrice / n : 0.0;
    _tickets = widget.tickets ??
        [
          for (var i = 0; i < n; i++)
            TpResaleTicket(
              id: widget.orderChildIds[i],
              label: widget.ticketName != null ? l10n.tpTicketNName('${i + 1}', '${widget.ticketName}') : l10n.tpTicketN('${i + 1}'),
              price: unit,
            ),
        ];
    if (widget.tickets != null && widget.tickets!.length > 1) {
      _firstStep = 1; // l'utilisateur choisit ses billets
      // Billets déjà sélectionnés avant d'arriver ici : cochés d'office
      final ids = _tickets.map((t) => t.id).toSet();
      _sel.addAll(widget.orderChildIds.where(ids.contains));
    } else {
      _firstStep = 2;
      _sel.addAll(_tickets.map((t) => t.id));
    }
    _step = _firstStep;
  }

  @override
  void dispose() {
    _priceCtrl.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  // ─── Calculs ───
  int get _n => _sel.length;
  List<TpResaleTicket> get _selected => _tickets.where((t) => _sel.contains(t.id)).toList();
  double get _rMin => _selected.fold(0.0, (a, t) => a + t.price);
  double get _rMax => _rMin * tpCoef;
  bool get _hasBounds => _rMin > 0;
  double? get _t => tpParsePrice(_priceCtrl.text);
  String get _cat => widget.ticketName ?? '';

  String get _priceErr {
    if (_priceCtrl.text.trim().isEmpty) return '';
    final t = _t;
    if (t == null || t <= 0) return l10n.tpEnterValidAmount;
    if (_hasBounds && t < _rMin) {
      return _n > 1 ? l10n.tpMinPricePl('${tpMad(_rMin)}') : l10n.tpMinPriceSg('${tpMad(_rMin)}');
    }
    if (_hasBounds && t > _rMax) {
      return l10n.tpMaxPrice('${tpMad(_rMax)}');
    }
    return '';
  }

  bool get _priceOk => _n > 0 && _priceCtrl.text.trim().isNotEmpty && _t != null && _priceErr.isEmpty;

  double get _fee {
    final f = _pricing?['seller_fee'];
    if (f != null && tpNum(_pricing?['resale_price']) == _t) return tpNum(f);
    return (_t ?? 0) * tpSellFee;
  }

  double get _net {
    final f = _pricing?['seller_net_amount'];
    if (f != null && tpNum(_pricing?['resale_price']) == _t) return tpNum(f);
    return (_t ?? 0) - _fee;
  }

  String get _feePct {
    final p = _pricing?['seller_fee_percentage'];
    return p != null ? tpPct(tpNum(p).toDouble()) : tpSellFeeLabel;
  }

  void _onPrice(String _) {
    setState(() {});
    _debounce?.cancel();
    if (!_priceOk) return;
    _debounce = Timer(const Duration(milliseconds: 400), () async {
      final p = await TicketplaceService.calculatePricing(
          token: widget.token, resalePrice: _t!, organizationId: widget.organizationId);
      if (mounted && p != null) setState(() => _pricing = p);
    });
  }

  void _chip(double v) {
    _priceCtrl.text = (v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(2)).replaceAll('.', ',');
    _onPrice('');
  }

  /// Après la mise en vente : retour aux Événements en vidant la pile
  /// (les écrans billet / commande précédents affichent encore le billet vendu)
  void _goEvents() {
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/events',
      (r) => r.isFirst,
      arguments: {'token': widget.token, 'organizationId': widget.organizationId?.toString()},
    );
  }

  void _back() {
    if (_step == 4) {
      _goEvents();
    } else if (_step > _firstStep) {
      setState(() {
        _step--;
        _error = '';
      });
    } else {
      Navigator.pop(context, false);
    }
  }

  Future<void> _publish() async {
    if (tkEventEnded(widget.eventDate)) {
      setState(() => _error = l10n.tkEventEndedMsg);
      return;
    }
    setState(() {
      _publishing = true;
      _error = '';
    });
    final res = await TicketplaceService.publishResale(
      token: widget.token,
      orderChildIds: _sel.toList(),
      resalePrice: _t!,
    );
    if (!mounted) return;
    setState(() => _publishing = false);
    if (res != null && res['success'] == true) {
      setState(() {
        _result = (res['data'] as Map?)?.cast<String, dynamic>() ?? {};
        _step = 4;
      });
    } else {
      setState(() => _error = res?['message']?.toString() ?? l10n.tpListingFailed);
    }
  }

  // ═══════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    Widget body;
    Widget bottom;
    switch (_step) {
      case 1:
        body = _step1();
        bottom = TpBottom(children: [
          TpCta(
            label: _n > 1 ? l10n.tpContinueWithN('${_n}') : _n == 1 ? l10n.tpContinueWith1 : l10n.tpChooseAtLeastOne,
            enabled: _n > 0,
            onTap: () => setState(() => _step = 2),
          ),
        ]);
        break;
      case 2:
        body = _step2();
        bottom = TpBottom(children: [
          TpCta(label: l10n.wpContinue, enabled: _priceOk, onTap: () => setState(() => _step = 3)),
        ]);
        break;
      case 3:
        body = _step3();
        bottom = TpBottom(children: [
          TpCta(
            label: l10n.tpPutOnSale,
            enabled: _checks[0] && _checks[1],
            loading: _publishing,
            onTap: _publish,
          ),
        ]);
        break;
      default:
        body = _done();
        bottom = TpBottom(children: [
          TpCta(label: l10n.tpSeeEvents, onTap: _goEvents),
        ]);
    }

    return WillPopScope(
      onWillPop: () async {
        _back();
        return false;
      },
      child: TpScaffold(body: body, bottom: bottom),
    );
  }

  Widget _frame(List<Widget> children) => ListView(padding: const EdgeInsets.only(bottom: 20), children: [
        TpHeader(title: l10n.tpResellTickets, onBack: _back),
        TpStepper(_step),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
        ),
      ]);

  // ─── Étape 1 : billets ───
  Widget _step1() {
    return _frame([
      TpTitle(l10n.tpWhichTickets, size: 20),
      TpSub([widget.matchName, if (widget.orderRef != null) l10n.tpOrderX('${widget.orderRef}')].join(' · ')),
      TpSh2(l10n.tpTicketsToResell),
      for (final t in _tickets)
        TpCheckRow(
          on: _sel.contains(t.id),
          onTap: () => setState(() => _sel.contains(t.id) ? _sel.remove(t.id) : _sel.add(t.id)),
          leading: TpBox(_sel.contains(t.id)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(t.label, style: tpText(size: 14.5, w: FontWeight.w800)),
            if (t.ref.isNotEmpty || t.place.isNotEmpty)
              Text([if (t.place.isNotEmpty) t.place, if (t.ref.isNotEmpty) 'N° ${t.ref}'].join(' · '),
                  style: tpText(size: 12, color: tpMuted)),
          ]),
          trailing: t.price > 0 ? Text(tpMad(t.price), style: tpText(size: 13.5, color: tpMuted)) : null,
        ),
      Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Text(l10n.tpOneOfferNote,
            style: tpText(size: 12.5, color: tpMuted)),
      ),
    ]);
  }

  // ─── Étape 2 : prix ───
  Widget _step2() {
    final e = _priceErr;
    final t = _t ?? 0;
    final chips = _hasBounds
        ? <List<dynamic>>[
            [l10n.tpPricePaid, _rMin],
            ['+ 25 %', (_rMin * 1.25 * 100).round() / 100],
            ['+ 50 %', (_rMin * 1.5 * 100).round() / 100],
            [l10n.tpMaximum, _rMax],
          ]
        : <List<dynamic>>[];
    return _frame([
      TpTitle(l10n.tpAtWhatPrice, size: 20),
      TpSub('${widget.matchName} · $_n${_cat.isNotEmpty ? ' × $_cat' : (_n > 1 ? ' billets' : ' billet')}'),
      if (_hasBounds)
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Row(children: [
            Expanded(child: _bound(_n > 1 ? l10n.tpOriginalPriceNCaps('${_n}') : l10n.tpOriginalPrice1Caps, tpMad(_rMin), false)),
            const SizedBox(width: 8),
            Expanded(child: _bound(l10n.tpMaxAllowedCaps, tpMad(_rMax), true)),
          ]),
        ),
      TpSh2(l10n.tpOfferTotal),
      TpPriceField(
        controller: _priceCtrl,
        error: e.isNotEmpty,
        hint: _hasBounds ? _rMin.toStringAsFixed(0) : '0',
        onChanged: _onPrice,
      ),
      if (_hasBounds)
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Text.rich(
            TextSpan(children: [
              TextSpan(text: l10n.tpBetween),
              TextSpan(text: tpMad(_rMin), style: tpText(w: FontWeight.w800)),
              TextSpan(text: l10n.tpAnd),
              TextSpan(text: tpMad(_rMax), style: tpText(w: FontWeight.w800)),
              TextSpan(text: _n > 1 ? l10n.tpForTheseN('${_n}') : l10n.tpForThisTicket),
            ]),
            style: tpText(size: 13.5, color: const Color(0xCCFFFFFF)),
          ),
        ),
      if (chips.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Wrap(spacing: 8, runSpacing: 8, children: [
            for (final c in chips)
              TpChip(label: c[0] as String, on: _t == c[1], onTap: () => _chip(c[1] as double)),
          ]),
        ),
      if (e.isNotEmpty) TpAlert(e),
      if (_priceOk) ...[
        TpSh2(l10n.tpWhatYouGet),
        TpRecap(rows: [
          TpKv(l10n.tpOfferTotal, tpMad(t)),
          TpKv(l10n.tpServiceFeeX('${_feePct}'), '− ${tpMad(_fee)}'),
        ], total: TpKv(l10n.tpYouGetAfterResale, tpMad(_net))),
        TpPpb(l10n.tpPricePerTicket, tpMad(t / _n)),
      ],
    ]);
  }

  Widget _bound(String label, String value, bool max) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: max ? Colors.white : const Color(0x29FFFFFF)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label,
              style: tpText(size: 9.5, w: FontWeight.w800, color: max ? Colors.white : tpFaint)
                  .copyWith(letterSpacing: 0.6)),
          const SizedBox(height: 4),
          Text(value, style: tpTitleText(size: 15)),
        ]),
      );

  // ─── Étape 3 : vérification ───
  Widget _step3() {
    final t = _t ?? 0;
    final close = tpCloseLong(widget.eventDate);
    final places = _selected.map((x) => x.place.isNotEmpty ? x.place.split(' · ').last : x.label).join(', ');
    final labels = [
      l10n.tpBlockedDuringSale,
      close.isNotEmpty
          ? l10n.tpNoBuyerAt('${close}')
          : l10n.tpNoBuyer2h,
    ];
    return _frame([
      TpTitle(l10n.tpCheckYourOffer, size: 20),
      TpRecap(rows: [
        TpKv(l10n.tpMatch, widget.matchName),
        TpKv(l10n.tpTickets, '$_n${_cat.isNotEmpty ? ' × $_cat' : ''}'),
        if (places.isNotEmpty) TpKv(l10n.tpSeats, places),
        TpKv(l10n.tpOfferTotal, tpMad(t)),
        TpKv(l10n.tpServiceFeeX('${_feePct}'), '− ${tpMad(_fee)}'),
      ], total: TpKv(l10n.tpYouGetAfterResale, tpMad(_net))),
      TpPpb(l10n.tpPricePerTicket, tpMad(t / (_n == 0 ? 1 : _n))),
      const SizedBox(height: 14),
      for (var i = 0; i < 2; i++)
        TpCheckRow(
          card: false,
          on: _checks[i],
          onTap: () => setState(() => _checks[i] = !_checks[i]),
          leading: TpBox(_checks[i]),
          child: Text(labels[i], style: tpText(size: 13, color: const Color(0xD9FFFFFF), h: 1.45)),
        ),
      if (_error.isNotEmpty) TpAlert(_error),
    ]);
  }

  // ─── Confirmation : en vente ───
  Widget _done() {
    final r = _result ?? {};
    final total = r['resale_price'] != null ? tpNum(r['resale_price']) : (_t ?? 0);
    final net = r['seller_net_amount'] != null ? tpNum(r['seller_net_amount']) : _net;
    final n = tpInt(r['tickets_count']) > 0 ? tpInt(r['tickets_count']) : _n;
    final close = tpCloseLong(widget.eventDate);
    final ref = r['resale_ticket_id'] != null ? 'RSV-${r['resale_ticket_id']}' : '';
    return ListView(children: [
      TpHero(
        top: 70,
        title: n > 1 ? l10n.tpNTicketsOnSale('${n}') : l10n.tpTicketOnSale,
        big: tpMad(total),
        text: l10n.tpOfferVisible,
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        child: TpRecap(boxed: false, rows: [
          TpKv(l10n.tpYouWillReceive, tpMad(net)),
          if (close.isNotEmpty) TpKv(l10n.tpAutoRemoval, close),
          if (ref.isNotEmpty) TpKv(l10n.wpReference, ref),
        ]),
      ),
    ]);
  }
}
