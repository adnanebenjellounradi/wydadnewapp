// A3 — Récapitulatif et paiement (maquette vCheckout + feuilles PIN / Carte)
// A4 — Paiement confirmé (maquette vBdone)
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '/cmi_payment_ticket.dart';
import '/wallet/wallet_service.dart';
import 'ticketplace_service.dart';
import 'tp_ui.dart';
import '../l10n/l10n_global.dart';
import 'baas_card_pay.dart';
import 'pay_config.dart';

class BuyListingScreen extends StatefulWidget {
  final String token;
  final int listingId;
  final String? currentOrganizationId;
  final Map<String, dynamic>? listing; // ligne d'offre déjà chargée (optionnel)
  final Map<String, dynamic>? event; // infos match (optionnel)

  const BuyListingScreen({
    Key? key,
    required this.token,
    required this.listingId,
    this.currentOrganizationId,
    this.listing,
    this.event,
  }) : super(key: key);

  @override
  State<BuyListingScreen> createState() => _BuyListingScreenState();
}

class _BuyListingScreenState extends State<BuyListingScreen> {
  Map<String, dynamic>? _listing;
  bool _loading = true;
  bool _processing = false;

  // Paiement
  String _pay = 'wallet'; // wallet | baas (carte de crédit)
  bool _cgv = false;
  double? _walletBalance; // null = pas de Wydad Pay
  bool _walletLoading = true;


  // Réservation 10 min
  late DateTime _resAt;
  Timer? _timer;

  // Confirmation
  bool _done = false;
  String _orderNumber = '';
  DateTime? _paidAt;

  @override
  void initState() {
    super.initState();
    _listing = widget.listing;
    _resAt = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && !_done) setState(() {});
    });
    _load();
    _fetchWallet();
    TpPayConfig.load().then((c) {
      if (!mounted) return;
      setState(() {
        _cfg = c;
        if (!_allowed(_pay)) _pay = _defaultPay();
      });
    });
  }

  // ─── Moyens de paiement activés (organisation) ───
  TpPayConfig _cfg = TpPayConfig.cached;
  // Libellés et ordre : payment_methods_labels / payment_methods_order de l'API
  String get _cmiLabel => _cfg.label('cmi', l10n.wpBankCard);
  String get _walletLabel => _cfg.label('baas_wallet', 'Wydad Pay');
  String get _baasLabel => _cfg.label('baas_card', l10n.tpBaasCard);
  // Revente (Ticketplace) : paiement par wallet ou carte de crédit (baas_card) uniquement — pas de CMI
  List<String> get _payIds => _cfg.ordered(const ['wallet', 'baas']);
  bool _allowed(String id) => _payIds.contains(id) && (id != 'wallet' || _walletBalance != null);
  bool get _anyPay => _payIds.isNotEmpty;
  String _defaultPay() {
    for (final id in _payIds) {
      if (_allowed(id)) return id;
    }
    return 'none';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    Map<String, dynamic>? l;
    try {
      l = await TicketplaceService.getListingDetail(token: widget.token, listingId: widget.listingId)
          .timeout(const Duration(seconds: 13));
    } catch (_) {}
    if (mounted) {
      setState(() {
        if (l != null) _listing = {...?widget.listing, ...l};
        _loading = false;
      });
    }
  }

  Future<void> _fetchWallet() async {
    try {
      final info = await WalletService.getWalletInfo(widget.token).timeout(const Duration(seconds: 13));
      if (mounted) {
        setState(() {
          // Pas de portefeuille tant que le téléphone n'a pas été vérifié par SMS
          final hasWallet = info != null && info['is_verified'] == true;
          _walletBalance = hasWallet ? tpNum(info['balance']) : null;
          if (!_allowed(_pay)) _pay = _defaultPay();
          _walletLoading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _walletLoading = false);
    }
  }

  // ─── Montants ───
  int get _n {
    final n = tpInt(_listing?['tickets_count']);
    return n > 0 ? n : 1;
  }

  // resale_price = prix total du lot (doc API)
  double get _offer => tpNum(_listing?['resale_price']);

  double get _fee => _listing?['buyer_fee'] != null ? tpNum(_listing!['buyer_fee']) : _offer * tpBuyFee;
  double get _total =>
      _listing?['total_buyer_amount'] != null ? tpNum(_listing!['total_buyer_amount']) : _offer + _fee;

  int get _remaining => (600 - DateTime.now().difference(_resAt).inSeconds).clamp(0, 600);
  bool get _expired => _remaining == 0;
  bool get _low => _pay == 'wallet' && (_walletBalance ?? 0) < _total;

  bool get _canPay => _cgv && _allowed(_pay) && !_low && !_expired && !_processing;

  String get _matchName =>
      (widget.event?['name'] ?? _listing?['event_name'] ?? _listing?['event']?['name'] ?? '').toString();

  // ─── Paiement ───
  Future<void> _payNow() async {
    if (_pay == 'wallet') {
      final pin = await showTpPinSheet(context, amount: _total);
      if (pin == null || pin.length != 4) return;
      await _checkout('BAAS_WALLET', pin: pin);
    } else if (_pay == 'baas') {
      await _checkout('BAAS_CARD', chari: true);
    } else {
      final go = await showTpSheet<bool>(context, builder: (ctx) {
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
          TpTitle(_cmiLabel, size: 18),
          const SizedBox(height: 8),
          Text.rich(
            TextSpan(children: [
              TextSpan(text: l10n.tpRedirectBank),
              TextSpan(text: tpMad(_total), style: tpText(w: FontWeight.w800)),
              const TextSpan(text: '.'),
            ]),
            style: tpText(size: 14, color: tpMuted, h: 1.5),
          ),
          const SizedBox(height: 16),
          TpCta(label: l10n.tpContinueToPayment, onTap: () => Navigator.pop(ctx, true)),
        ]);
      });
      if (go == true) await _checkout('BAAS_CARD');
    }
  }

  Future<void> _checkout(String type, {String? pin, bool chari = false}) async {
    setState(() => _processing = true);
    try {
      final res = await TicketplaceService.checkoutListing(
        token: widget.token,
        listingId: widget.listingId,
        paymentType: type,
        // customer_name / customer_cin : facultatifs, l'API prend le profil du client
        pin: pin,
      );
      if (!mounted) return;
      if (res == null || res['success'] != true) {
        _error(res?['message']?.toString() ?? l10n.tpPaymentFailedRetry);
        return;
      }
      final data = (res['data'] as Map?)?.cast<String, dynamic>() ?? {};
      if (type == 'BAAS_WALLET') {
        final paid = data['is_paid'] == true || tpInt(data['payment_status']) == 1;
        if (!paid) {
          _error(l10n.tpPaymentNotConfirmed);
          return;
        }
        setState(() {
          _done = true;
          _orderNumber = (data['order_number'] ?? data['order_id'] ?? '').toString();
          _paidAt = DateTime.now();
        });
      } else {
        if (data['order_id'] == null) {
          _error(l10n.tpCardOrderFailed);
          return;
        }
        setState(() => _processing = false);
        if (chari) {
          // Carte bancaire Chari : POST /payment/baas/{order_id} → 3D Secure → vérification
          final paid = await tpPayWithBaasCard(context,
              token: widget.token,
              orderId: tpInt(data['order_id']),
              amount: tpNum(data['amount'] ?? _total),
              title: _matchName);
          if (!mounted) return;
          if (paid) {
            setState(() {
              _done = true;
              _orderNumber = (data['order_number'] ?? data['order_id'] ?? '').toString();
              _paidAt = DateTime.now();
            });
          } else {
            _error(l10n.tpPaymentNotConfirmed);
          }
          return;
        }
        final paid = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CMIPaymentWebViewTicket(
              amount: _total,
              orderData: {
                "token": widget.token,
                "order": data,
                "order_number": data['order_number']?.toString() ?? '',
                "eventId": _listing?['event_id'],
                "organizationId": widget.currentOrganizationId,
              },
              selectedTickets: const [],
            ),
          ),
        );
        // CMI payé → même page de succès que Wydad Pay / carte Chari
        if (paid == true && mounted) {
          setState(() {
            _done = true;
            _orderNumber = (data['order_number'] ?? data['order_id'] ?? '').toString();
            _paidAt = DateTime.now();
          });
        }
      }
    } catch (e) {
      _error(l10n.tpErrorOccurred('${e}'));
    } finally {
      if (mounted) setState(() => _processing = false);
    }
  }

  void _error(String msg) {
    if (!mounted) return;
    showTpSheet(context, builder: (ctx) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        TpTitle(l10n.tpPaymentFailed, size: 18),
        TpAlert(msg),
        const SizedBox(height: 16),
        TpCta(label: 'OK', onTap: () => Navigator.pop(ctx)),
      ]);
    });
  }

  void _myTickets() {
    Navigator.pushReplacementNamed(context, '/ordersOfOneEvent', arguments: {
      'token': widget.token,
      'eventId': tpInt(_listing?['event_id'] ?? widget.event?['id']),
      'organizationId': widget.currentOrganizationId,
    });
  }

  // ═══════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    if (_done) return _buildDone();
    if (_loading && _listing == null) {
      return const TpScaffold(body: Center(child: CircularProgressIndicator(color: Colors.white)));
    }
    if (_listing == null) {
      return TpScaffold(
        body: Column(children: [
          TpHeader(title: l10n.tpSummaryPayment),
          Expanded(child: Center(child: Text(l10n.tpOfferNotFound, style: tpText(color: tpMuted)))),
        ]),
      );
    }

    final l = _listing!;
    final mm = (_remaining ~/ 60).toString().padLeft(2, '0');
    final ss = (_remaining % 60).toString().padLeft(2, '0');
    final gate = (l['zone'] ?? l['gate'] ?? '').toString();

    return TpScaffold(
      body: ListView(padding: const EdgeInsets.only(bottom: 20), children: [
        TpHeader(title: l10n.tpSummaryPayment),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Minuteur
            Row(children: [
              const Icon(Icons.schedule_rounded, size: 16, color: tpGold),
              const SizedBox(width: 8),
              Expanded(
                child: _expired
                    ? Text(l10n.tpReservationExpired,
                        style: tpText(size: 13, color: tpGold))
                    : Text.rich(TextSpan(children: [
                        TextSpan(text: l10n.tpReservedFor, style: tpText(size: 13, color: tpGold)),
                        TextSpan(
                            text: '$mm:$ss',
                            style: tpText(size: 13, w: FontWeight.w800, color: tpGold)
                                .copyWith(fontFeatures: const [FontFeature.tabularFigures()])),
                      ])),
              ),
            ]),

            TpSh2(l10n.tpYourOrder),
            TpRecap(rows: [
              if (_matchName.isNotEmpty) TpKv(l10n.tpMatch, _matchName),
              TpKv(l10n.tpCategory, l['ticket_name']?.toString() ?? ''),
              if (gate.isNotEmpty) TpKv(l10n.tpAccess, gate),
              TpKv(l10n.tpTicketCount, '$_n'),
              TpKv(l10n.tpOfferPrice, tpMad(_offer)),
              TpKv(l10n.tpServiceFeeX(tpBuyFeeLabel), tpMad(_fee)),
            ], total: TpKv(l10n.tpTotalAmount, tpMad(_total))),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(l10n.tpIssuedAfterPayment,
                  style: tpText(size: 12, color: tpMuted, h: 1.45)),
            ),

            TpSh2(l10n.tpPaymentMethod),
            if (!_anyPay) TpAlert(l10n.tpNoPaymentMethod),
            for (final id in _payIds) _payOptionFor(id),
            if (_low && _walletBalance != null)
              TpAlert(
                  l10n.tpInsufficientMissing('${tpMad(_total - _walletBalance!)}')),

            TpCheckRow(
              card: false,
              on: _cgv,
              onTap: () => setState(() => _cgv = !_cgv),
              leading: TpBox(_cgv),
              child: Text(
                  l10n.tpAcceptTerms,
                  style: tpText(size: 13, color: const Color(0xD9FFFFFF), h: 1.45)),
            ),
          ]),
        ),
      ]),
      bottom: TpBottom(children: [
        TpCta(
          label: l10n.tpPayX('${tpMad(_total)}'),
          enabled: _canPay,
          loading: _processing,
          onTap: _payNow,
        ),
        if (_expired) TpCta2(label: l10n.tpBackToOffers, onTap: () => Navigator.pop(context)),
      ]),
      overlay: _processing
          ? Positioned.fill(
              child: Container(
                color: const Color(0x99000000),
                child: const Center(child: CircularProgressIndicator(color: Colors.white)),
              ),
            )
          : null,
    );
  }

  Widget _payOptionFor(String id) {
    if (id == 'wallet') {
      return _payOption(
        'wallet',
        _walletLabel,
        _walletLoading
            ? l10n.tpLoadingBalance
            : _walletBalance == null
                ? l10n.tpWalletNotActive
                : l10n.wpAvailableBalanceX('${tpMad(_walletBalance!)}'),
        Icons.account_balance_wallet_outlined,
        subColor: (!_walletLoading && (_walletBalance ?? 0) < _total) ? tpErr : tpMuted,
        enabled: _walletBalance != null,
      );
    }
    if (id == 'card') return _payOption('card', _cmiLabel, l10n.tpCardsSecure, Icons.credit_card_rounded);
    return _payOption('baas', _baasLabel, l10n.tpBaasCardSub, Icons.credit_score_rounded);
  }

  Widget _payOption(String id, String title, String sub, IconData icon,
      {Color subColor = tpMuted, bool enabled = true}) {
    final on = _pay == id;
    return Opacity(
      opacity: enabled ? 1 : 0.5,
      child: TpCheckRow(
        on: on,
        onTap: enabled ? () => setState(() => _pay = id) : null,
        leading: TpRadio(on),
        child: Row(children: [
          TpTile(icon, size: 36),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: tpText(size: 14.5, w: FontWeight.w800)),
              const SizedBox(height: 2),
              Text(sub, style: tpText(size: 12, color: subColor)),
            ]),
          ),
        ]),
      ),
    );
  }

  // ─── A4 : Paiement confirmé ───
  Widget _buildDone() {
    final l = _listing ?? {};
    final cat = l['ticket_name']?.toString() ?? '';
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, 'toTp');
        return false;
      },
      child: TpScaffold(
        body: ListView(children: [
          TpHero(
            title: l10n.tpPaymentConfirmed,
            big: tpMad(_total),
            text:
                _n > 1 ? l10n.tpTicketsInYourName('${_n}', '${cat}') : l10n.tpTicketInYourName('${cat}'),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: TpRecap(rows: [
              if (_matchName.isNotEmpty) TpKv(l10n.tpMatch, _matchName),
              if (_orderNumber.isNotEmpty) TpKv(l10n.tpOrder, '#$_orderNumber'),
              TpKv(l10n.tpPaidWith, _pay == 'wallet' ? _walletLabel : _pay == 'baas' ? _baasLabel : _cmiLabel),
              TpKv(l10n.wpDate, DateFormat('dd/MM/yyyy · HH:mm').format(_paidAt ?? DateTime.now())),
            ]),
          ),
        ]),
        bottom: TpBottom(children: [
          TpCta(label: l10n.tpSeeMyTickets, onTap: _myTickets),
          TpCta2(label: l10n.tpBackToTicketplace, onTap: () => Navigator.pop(context, 'toTp')),
        ]),
      ),
    );
  }
}

