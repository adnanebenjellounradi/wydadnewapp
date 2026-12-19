// ═══════════════════════════════════════════════════════════════
// Achat en billetterie (maquette finale B2 → B4)
//   B2  Catégorie et quantité
//   B3  Paiement : Wydad Pay (PIN) · Carte bancaire (CMI) · Espèces en agence
//   B3b Référence de paiement en agence
//   B4  Confirmation « C'est réservé ! »
// API : GET /api/customer/events/{id}   ·   POST /api/customer/orders
//   { event_id, ticket_id, quantity, payment_type: BAAS_WALLET | CMI | BAAS_AGENCY, pin? }
// ═══════════════════════════════════════════════════════════════
import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'cmi_payment_ticket.dart';
import 'wallet/wallet_service.dart';
import 'wallet/wallet_create_page.dart';
import 'ticketplace/tp_ui.dart';
import 'l10n/l10n_global.dart';
import 'ticketplace/baas_card_pay.dart';
import 'ticketplace/pay_config.dart';
import 'net_log.dart';
import 'stadium_map.dart';

class AcheterTicketInEventPage extends StatefulWidget {
  final String token;
  final int eventId;
  final String? currentOrganizationId;

  const AcheterTicketInEventPage({
    Key? key,
    required this.token,
    required this.eventId,
    this.currentOrganizationId,
  }) : super(key: key);

  @override
  _AcheterTicketInEventPageState createState() => _AcheterTicketInEventPageState();
}

class _AcheterTicketInEventPageState extends State<AcheterTicketInEventPage> {
  static const int _maxPerFan = 4;

  // 'cat' · 'pay' · 'cash' · 'done'
  String _step = 'cat';

  Map<String, dynamic>? _event;
  bool _loading = true;

  int? _catId;
  int _qty = 1;
  // Catégorie numérotée (is_plan = 1) : sièges choisis sur le plan
  List<SeatInfo> _seats = [];
  StadiumLayout? _layout; // plan construit une fois (chemins des zones)

  String _pay = 'wallet'; // wallet | card (CMI) | baas (carte Chari) | cash
  double? _walletBalance; // null = pas de Wydad Pay activé
  bool _walletLoading = true;

  bool _processing = false;
  String _error = '';
  Map<String, dynamic>? _order; // réponse de POST /orders

  // ─── Chargement ───
  @override
  void initState() {
    super.initState();
    _fetchEvent();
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
  // Libellés : payment_methods_labels de l'API (sinon libellé par défaut)
  String get _cmiLabel => _cfg.label('cmi', l10n.wpBankCard);
  String get _walletLabel => _cfg.label('baas_wallet', 'Wydad Pay');
  String get _baasLabel => _cfg.label('baas_card', l10n.tpBaasCard);
  String get _agencyLabel => _cfg.label('baas_agency', l10n.wpCashAtAgency);
  String get _cashplusLabel => _cfg.label('cashplus', 'CashPlus');
  String _payLabel(String id) => switch (id) {
        'wallet' => _walletLabel,
        'card' => _cmiLabel,
        'baas' => _baasLabel,
        'cash' => _agencyLabel,
        'cashplus' => _cashplusLabel,
        _ => '',
      };

  /// Moyens proposés, dans l'ordre de payment_methods_order (comme le site)
  List<String> get _payIds => _cfg.ordered(const ['wallet', 'card', 'baas', 'cash', 'cashplus']);
  bool _allowed(String id) => _payIds.contains(id);
  bool get _isCash => _pay == 'cash' || _pay == 'cashplus';
  String _defaultPay() {
    final ids = _payIds;
    if (ids.contains('wallet') && _walletBalance != null) return 'wallet';
    for (final id in ids) {
      if (id != 'wallet') return id;
    }
    return ids.isNotEmpty ? ids.first : 'none';
  }

  Future<void> _fetchEvent() async {
    setState(() => _loading = true);
    try {
      final res = await http.get(
        Uri.parse('https://ticketing.ma/api/customer/events/${widget.eventId}'),
        headers: {'Authorization': 'Bearer ${widget.token}', 'Accept': 'application/json'},
      ).timeout(const Duration(seconds: 13));
      final data = jsonDecode(res.body);
      if (res.statusCode == 200 && data['success'] == true && data['data'] is Map) {
        _event = Map<String, dynamic>.from(data['data']);
        _layout = null;
        _loadSeatCounts();
      }
    } catch (e) {
      debugPrint('fetchEvent error: $e');
    }
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _fetchWallet() async {
    try {
      final info = await WalletService.getWalletInfo(widget.token).timeout(const Duration(seconds: 13));
      if (!mounted) return;
      setState(() {
        final has = info != null && info['is_verified'] == true;
        _walletBalance = has ? tpNum(info['balance']) : null;
        _walletLoading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _walletLoading = false);
    }
  }

  // ─── Sièges libres des catégories numérotées ───
  /// id catégorie → nombre de sièges réservables (plan des sièges en temps réel)
  final Map<int, int> _seatFree = {};

  /// Compte les sièges libres de chaque catégorie numérotée dès l'ouverture :
  /// une catégorie sans siège disponible est grisée tout de suite (et non à la fin de l'achat)
  Future<void> _loadSeatCounts() async {
    final raw = _event?['ticket'];
    if (raw is! List) return;
    final numbered = raw.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).where(stadiumIsNumbered).toList();
    await Future.wait(numbered.map((t) async {
      final id = tpInt(t['id']);
      if (id <= 0) return;
      try {
        final m = await fetchSeatMap(widget.token, id, tpNum(t['price']), category: t['name']?.toString());
        _seatFree[id] = m.seats.where((x) => x.available).length;
      } catch (_) {
        // Plan indisponible : on garde la disponibilité renvoyée par l'événement
      }
    }));
    if (!mounted) return;
    setState(() {
      // Catégorie choisie devenue complète : on la désélectionne
      final c = _cat;
      if (c != null && _out(c)) {
        _catId = null;
        _seats = [];
      }
    });
  }

  // ─── Données ───
  List<Map<String, dynamic>> get _tickets {
    final t = _event?['ticket'];
    if (t is! List) return [];
    return t.whereType<Map>().map((e) {
      final m = Map<String, dynamic>.from(e);
      // Catégorie numérotée : disponibilité réelle = sièges libres du plan
      final free = _seatFree[tpInt(m['id'])];
      if (free != null) {
        final a = m['available_quantity'] == null ? free : tpInt(m['available_quantity']);
        m['available_quantity'] = a < free ? a : free;
        if (free <= 0) m['is_available'] = false;
      }
      return m;
    }).toList();
  }

  Map<String, dynamic>? get _cat {
    for (final t in _tickets) {
      if (tpInt(t['id']) == _catId) return t;
    }
    return null;
  }

  int _avail(Map t) => t['available_quantity'] == null ? 999 : tpInt(t['available_quantity']);
  /// Catégorie indisponible : is_available, available_quantity, booking_status (comme le site)
  bool _out(Map t) {
    final bs = (t['booking_status'] ?? '').toString().trim().toLowerCase();
    return t['is_available'] != true || _avail(t) <= 0 || (bs.isNotEmpty && bs != 'open');
  }
  bool _low(Map t) => !_out(t) && _avail(t) <= 10;

  int get _maxQty {
    final c = _cat;
    if (c == null) return 1;
    var m = _maxPerFan;
    final per = tpInt(c['ticket_per_order']);
    if (per > 0 && per < m) m = per;
    final a = _avail(c);
    if (a < m) m = a;
    return m < 1 ? 1 : m;
  }

  bool get _numbered => stadiumIsNumbered(_cat);
  double get _unit => _numbered && _seats.isNotEmpty
      ? _seats.fold(0.0, (a, x) => a + x.price) / _seats.length
      : tpNum(_cat?['price']);
  double get _total => _numbered ? _seats.fold(0.0, (a, x) => a + x.price) : _unit * _qty;
  bool get _salesClosed =>
      _event != null &&
      (_event!['is_closed'] == true || _event!['is_closed'] == 1 || _event!['disable_ticket'] == true || _event!['disable_ticket'] == 1);

  /// Choix d'une catégorie (liste ou plan) ; numérotée → choix des sièges
  void _selectCat(Map<String, dynamic> t) {
    final id = tpInt(t['id']);
    if (_catId != id) {
      setState(() {
        _catId = id;
        _qty = 1;
        _seats = [];
      });
    }
    if (stadiumIsNumbered(t)) _pickSeats();
  }

  bool _picking = false; // évite d'ouvrir deux fois le plan des sièges (taps rapides)

  Future<void> _pickSeats() async {
    final c = _cat;
    if (c == null || _picking) return;
    _picking = true;
    List<SeatInfo>? r;
    try {
      r = await openSeatPicker(context,
          token: widget.token, ticket: c, maxSeats: _maxQty, initial: _seats.map((x) => x.id).toList());
    } finally {
      _picking = false;
    }
    final res = r;
    if (res == null || !mounted) return;
    setState(() {
      _seats = res;
      _qty = res.length;
    });
  }
  String get _catName => _cat?['name']?.toString() ?? '';
  String get _title => _event?['name']?.toString() ?? '';
  String get _date => _event?['date'] != null ? tpEventDate(_event!['date']) : '';
  String get _venue => (_event?['address'] ?? '').toString();
  bool get _low2 => _pay == 'wallet' && (_walletBalance ?? 0) < _total;

  // ─── Paiement ───
  Future<void> _payNow() async {
    setState(() => _error = '');
    if (_pay == 'wallet') {
      if (_walletBalance == null) return;
      if (_low2) {
        await Navigator.pushNamed(context, '/walletRechargeMethod', arguments: {
          'token': widget.token,
          'organizationId': widget.currentOrganizationId,
        });
        _fetchWallet();
        return;
      }
      final pin = await showTpPinSheet(context, amount: _total);
      if (pin == null || pin.length != 4) return;
      await _createOrder('BAAS_WALLET', pin: pin);
    } else if (_pay == 'card') {
      final go = await showTpSheet<bool>(context, builder: (ctx) {
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
          TpTitle(_cmiLabel, size: 18),
          const SizedBox(height: 8),
          Text.rich(
            TextSpan(children: [
              TextSpan(text: l10n.tpRedirectBank),
              TextSpan(text: tpMad(_total), style: tpText(w: FontWeight.w800)),
              TextSpan(text: l10n.btNoCardStored),
            ]),
            style: tpText(size: 14, color: tpMuted, h: 1.5),
          ),
          const SizedBox(height: 16),
          TpCta(label: l10n.tpContinueToPayment, onTap: () => Navigator.pop(ctx, true)),
        ]);
      });
      if (go == true) await _createOrder('CMI');
    } else if (_pay == 'baas') {
      await _createOrder('BAAS_CARD');
    } else if (_pay == 'cashplus') {
      await _createOrder('CASHPLUS');
    } else {
      await _createOrder('BAAS_AGENCY');
    }
  }

  /// Montant calculé par le serveur (réponse de POST /orders), sinon total affiché
  double _orderAmount(Map o) {
    final a = tpNum(o['amount']);
    return a > 0 ? a : _total;
  }

  Future<void> _createOrder(String type, {String? pin}) async {
    setState(() => _processing = true);
    try {
      const url = 'https://ticketing.ma/api/customer/orders';
      final headers = {
        'Authorization': 'Bearer ${widget.token}',
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };
      final reqBody = {
        'event_id': widget.eventId,
        'ticket_id': _catId,
        'quantity': _numbered ? _seats.length : _qty,
        if (_numbered) 'seats': _seats.map((x) => x.label).toList(),
        'payment_type': type,
        'platform': 'mobile',
        if (pin != null) 'pin': pin,
      };
      apiLogReq('POST', url, headers: headers, body: reqBody);
      final res = await http
          .post(Uri.parse(url), headers: headers, body: jsonEncode(reqBody))
          .timeout(const Duration(seconds: 30));
      apiLogRes('POST', url, res.statusCode, res.body);
      dynamic data;
      try {
        data = jsonDecode(res.body);
      } catch (_) {}
      if (!mounted) return;
      final ok = (res.statusCode == 200 || res.statusCode == 201) && data is Map && data['success'] == true;
      if (!ok) {
        setState(() => _error = _apiMessage(data) ?? l10n.btOrderFailed);
        // Sièges peut-être pris entre-temps : on remet à jour les catégories
        _loadSeatCounts();
        return;
      }
      final order = (data['data'] is Map) ? Map<String, dynamic>.from(data['data']) : <String, dynamic>{};
      _order = order;

      if (type == 'CMI') {
        setState(() => _processing = false);
        final paid = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CMIPaymentWebViewTicket(
              amount: _orderAmount(order),
              orderData: {
                'token': widget.token,
                'order': order,
                'order_number': order['order_number'],
                'eventId': widget.eventId,
                'organizationId': widget.currentOrganizationId,
              },
              selectedTickets: [MapEntry(_catId!, _numbered ? _seats.length : _qty)],
            ),
          ),
        );
        if (paid == true && mounted) setState(() => _step = 'done');
        return;
      }
      if (type == 'BAAS_AGENCY' || type == 'CASHPLUS') {
        setState(() => _step = 'cash');
        return;
      }
      if (type == 'BAAS_CARD') {
        // Carte bancaire Chari : saisie / carte enregistrée → 3D Secure → vérification
        setState(() => _processing = false);
        final id = tpInt(order['order_id'] ?? order['id']);
        if (id <= 0) {
          setState(() => _error = l10n.tpCardOrderFailed);
          return;
        }
        final paid = await tpPayWithBaasCard(context,
            token: widget.token, orderId: id, amount: _orderAmount(order), title: '$_qty × $_catName');
        if (!mounted) return;
        if (paid) {
          setState(() => _step = 'done');
        } else {
          setState(() => _error = l10n.tpPaymentNotConfirmed);
        }
        return;
      }
      // BAAS_WALLET : payé à la création
      final paid = order['is_paid'] == true || tpInt(order['payment_status']) == 1;
      if (!paid) {
        setState(() => _error = l10n.tpPaymentNotConfirmed);
        return;
      }
      final before = _walletBalance;
      await _fetchWallet();
      if (!mounted) return;
      setState(() {
        _walletBefore = before;
        _step = 'done';
      });
    } on TimeoutException {
      if (mounted) setState(() => _error = l10n.btServerCheckTickets);
    } catch (e) {
      if (mounted) setState(() => _error = l10n.tpErrorOccurred('${e}'));
    } finally {
      if (mounted) setState(() => _processing = false);
    }
  }

  double? _walletBefore;

  String? _apiMessage(dynamic body) {
    if (body is Map) {
      final errors = body['errors'];
      if (errors is Map && errors.isNotEmpty) {
        final f = errors.values.first;
        if (f is List && f.isNotEmpty) return f.first.toString();
      }
      final m = body['message']?.toString();
      if (m != null && m.isNotEmpty) return m;
    }
    return null;
  }

  void _myTickets() {
    Navigator.pushReplacementNamed(context, '/ordersOfOneEvent', arguments: {
      'token': widget.token,
      'eventId': widget.eventId,
      'organizationId': widget.currentOrganizationId,
    });
  }

  bool _isHome(Route r) => r.settings.name == '/acceuil' || r.settings.name == '/home' || r.isFirst;

  /// Paiement confirmé → « Voir mes billets » : commandes du match.
  /// Retour 1 → Événements, retour 2 → Accueil.
  void _doneMyTickets() {
    final nav = Navigator.of(context);
    nav.pushNamedAndRemoveUntil('/events', _isHome, arguments: {
      'token': widget.token,
      'organizationId': widget.currentOrganizationId,
    });
    nav.pushNamed('/ordersOfOneEvent', arguments: {
      'token': widget.token,
      'eventId': widget.eventId,
      'organizationId': widget.currentOrganizationId,
    });
  }

  /// Paiement confirmé → « Visiter la Boutique » ; retour depuis la boutique → Accueil.
  void _doneVisitStore() {
    Navigator.of(context).pushNamedAndRemoveUntil('/boutique', _isHome, arguments: {
      'token': widget.token,
      'organizationId': widget.currentOrganizationId,
    });
  }

  void _back() {
    if (_processing) return;
    switch (_step) {
      case 'pay':
        setState(() {
          _step = 'cat';
          _error = '';
        });
        break;
      case 'done':
        Navigator.of(context).popUntil(_isHome);
        break;
      default:
        Navigator.pop(context);
    }
  }

  // ═══════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    Widget body;
    Widget? bottom;
    switch (_step) {
      case 'pay':
        body = _payView();
        bottom = TpBottom(children: [
          TpCta(
            label: _isCash
                ? l10n.wpGetMyReference
                : (_pay == 'wallet' && _walletBalance != null && _low2)
                    ? l10n.btTopupX('${tpMad(_total - (_walletBalance ?? 0))}')
                    : l10n.tpPayX('${tpMad(_total)}'),
            enabled: _allowed(_pay) && !(_pay == 'wallet' && _walletBalance == null),
            loading: _processing,
            onTap: _payNow,
          ),
        ]);
        break;
      case 'cash':
        body = _cashView();
        bottom = TpBottom(children: [
          TpCta(label: l10n.tpSeeMyTickets, onTap: _myTickets),
          TpCta2(label: l10n.btBackToMatches, onTap: () => Navigator.pop(context)),
        ]);
        break;
      case 'done':
        body = _doneView();
        bottom = TpBottom(children: [
          TpCta(label: l10n.btSeeMyTickets, onTap: _doneMyTickets),
          TpCta2(label: l10n.btVisitStore, onTap: _doneVisitStore),
        ]);
        break;
      default:
        body = _catView();
        if (_cat != null && !_salesClosed && (!_numbered || _seats.isNotEmpty)) bottom = _buyBar();
    }
    return WillPopScope(
      onWillPop: () async {
        _back();
        return false;
      },
      child: TpScaffold(
        body: body,
        bottom: bottom,
        overlay: _processing
            ? Positioned.fill(
                child: Container(
                  color: const Color(0x99000000),
                  child: const Center(child: CircularProgressIndicator(color: Colors.white)),
                ),
              )
            : null,
      ),
    );
  }

  // ─── En-tête du match (.evh) ───
  Widget _evHead() {
    final img = _event != null ? tpEventImage(_event!) : null;
    return Row(children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: 84,
          height: 62,
          color: const Color(0xFF3A050C),
          child: img != null
              ? Image.network(img, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const SizedBox())
              : const Icon(Icons.sports_soccer, color: Color(0x80FFFFFF)),
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(_title, maxLines: 2, overflow: TextOverflow.ellipsis, style: tpTitleText(size: 16)),
          if (_date.isNotEmpty) ...[
            const SizedBox(height: 3),
            Text(_date, style: tpText(size: 12, color: tpMuted)),
          ],
          if (_venue.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(_venue, maxLines: 1, overflow: TextOverflow.ellipsis, style: tpText(size: 12, color: tpMuted)),
          ],
        ]),
      ),
    ]);
  }

  // ─── B2 : catégorie et quantité ───
  Widget _catView() {
    // Seules les catégories en vente sont listées : une zone complète ou indisponible
    // n'apparaît pas (elle reste grisée sur le plan du stade)
    final all = _tickets;
    final tickets = all.where((t) => !_out(t)).toList();
    return ListView(padding: const EdgeInsets.only(bottom: 20), children: [
      TpHeader(title: l10n.btBuyTickets, onBack: _back),
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
        child: _loading
            ? const Padding(
                padding: EdgeInsets.only(top: 60),
                child: Center(child: CircularProgressIndicator(color: Colors.white)),
              )
            : _event == null
                ? Padding(
                    padding: const EdgeInsets.only(top: 40),
                    child: Column(children: [
                      Text(l10n.btMatchLoadFailed, style: tpText(color: tpMuted)),
                      TpLink(label: l10n.btRetry, onTap: _fetchEvent),
                    ]),
                  )
                : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    _evHead(),
                    if (_salesClosed) TpAlert(l10n.smSalesClosed),
                    // Plan du stade (une zone = une catégorie) seulement si ses zones
                    // correspondent aux catégories de l'événement ; sinon liste seule
                    if (tickets.isNotEmpty && (_layout ??= StadiumLayout.fromEvent(_event, all)).matches(all)) ...[
                      const SizedBox(height: 14),
                      StadiumMapView(
                        layout: _layout!,
                        tickets: all,
                        colors: _colors,
                        selectedId: _catId,
                        salesClosed: _salesClosed,
                        onSelect: _selectFromMap, // + défilement vers la catégorie choisie
                        // Stade Mohammed V : inscription « CASABLANCA » dans les gradins
                        caption: RegExp(r'casa|mohammed', caseSensitive: false).hasMatch(_venue) ? 'Casablanca' : null,
                      ),
                    ],
                    TpSh2(l10n.smYourCategory),
                    if (_cat == null && tickets.isNotEmpty)
                      Text(l10n.smChooseHint, style: tpText(size: 12.5, color: tpMuted)),
                    if (tickets.isEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Text(l10n.btNoCategory, style: tpText(color: tpMuted)),
                      ),
                    for (final t in tickets) _catRow(t),
                    const SizedBox(height: 50),
                  ]),
      ),
    ]);
  }

  /// Couleurs des catégories : celles des zones du plan 2D quand le plan est affiché
  Map<int, Color> get _colors {
    final base = stadiumCategoryColors(_tickets, salesClosed: _salesClosed);
    final l = _layout;
    if (l == null || !l.matches(_tickets)) return base;
    final zone = l.mv5Colors();
    for (final t in _tickets) {
      final id = tpInt(t['id']);
      if (zone[id] != null && stadiumTicketState(t, salesClosed: _salesClosed) == 'bookable') base[id] = zone[id]!;
    }
    return base;
  }

  /// Repères des lignes de catégories (défilement depuis le plan)
  final Map<int, GlobalKey> _catKeys = {};

  /// Zone touchée sur le plan : sélection puis défilement jusqu'à sa ligne (quantité / sièges)
  void _selectFromMap(Map<String, dynamic> t) {
    _selectCat(t);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = _catKeys[tpInt(t['id'])]?.currentContext;
      if (ctx == null) return;
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOutCubic,
        alignment: 0.15, // ligne en haut de l'écran, avec la quantité visible dessous
      );
    });
  }

  Widget _catRow(Map<String, dynamic> t) {
    final id = tpInt(t['id']);
    return KeyedSubtree(key: _catKeys.putIfAbsent(id, () => GlobalKey()), child: _catRowBody(t));
  }

  Widget _catRowBody(Map<String, dynamic> t) {
    final id = tpInt(t['id']);
    final on = id == _catId;
    final out = _out(t) || _salesClosed;
    final numbered = stadiumIsNumbered(t);
    final low = _low(t);
    final availLabel = out ? l10n.btSoldOut : low ? l10n.btFewSeats : l10n.btAvailable;
    final availColor = out ? tpFaint : low ? const Color(0xFFFFC97A) : tpMuted;

    return Opacity(
      opacity: out ? 0.5 : 1,
      child: Container(
        margin: const EdgeInsets.only(top: 8),
        decoration: BoxDecoration(
          color: on ? const Color(0x1AFFFFFF) : const Color(0x0DFFFFFF),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: on ? Colors.white : const Color(0x24FFFFFF), width: on ? 1.5 : 1),
        ),
        child: Column(children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: out ? null : () => _selectCat(t),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 58),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(children: [
                  TpRadio(on),
                  const SizedBox(width: 10),
                  // Couleur de la zone sur le plan
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: _colors[id] ?? const Color(0xFF555555),
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0x59FFFFFF)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(t['name']?.toString() ?? '', style: tpText(size: 15, w: FontWeight.w800)),
                      const SizedBox(height: 2),
                      Text(availLabel, style: tpText(size: 12, color: availColor)),
                    ]),
                  ),
                  Text(out ? '—' : tpMad(tpNum(t['price'])),
                      style: tpText(size: 15, w: FontWeight.w800)
                          .copyWith(decoration: out ? null : TextDecoration.underline, decorationColor: Colors.white)),
                ]),
              ),
            ),
          ),
          if (on && numbered)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 14),
              padding: const EdgeInsets.fromLTRB(0, 12, 0, 14),
              decoration: const BoxDecoration(border: Border(top: BorderSide(color: Color(0x1FFFFFFF)))),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                if (_seats.isNotEmpty) ...[
                  Wrap(spacing: 6, runSpacing: 6, children: [
                    for (final x in _seats)
                      Container(
                        height: 32,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.black, // sièges choisis : fond noir
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(x.label, style: tpText(size: 13, w: FontWeight.w800, color: kSeatPrimary)),
                      ),
                  ]),
                  const SizedBox(height: 10),
                ],
                GestureDetector(
                  onTap: _pickSeats,
                  child: Container(
                    height: 46,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: kSeatPrimary),
                    ),
                    child: Text(_seats.isEmpty ? l10n.smChooseSeatsOnMap : l10n.smEditSeats,
                        style: tpText(size: 14.5, w: FontWeight.w800, color: kSeatPrimary)),
                  ),
                ),
              ]),
            ),
          if (on && !numbered)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 14),
              padding: const EdgeInsets.fromLTRB(0, 12, 0, 14),
              decoration: const BoxDecoration(border: Border(top: BorderSide(color: Color(0x1FFFFFFF)))),
              child: Row(children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(l10n.tpTicketCount, style: tpText(size: 13, w: FontWeight.w800)),
                    const SizedBox(height: 2),
                    Text(l10n.btMaxPerFan('${_maxQty}'), style: tpText(size: 11, color: tpMuted)),
                  ]),
                ),
                _stepper(),
              ]),
            ),
        ]),
      ),
    );
  }

  Widget _stepper() {
    Widget b(String l, bool enabled, bool primary, VoidCallback onTap) => GestureDetector(
          onTap: enabled ? onTap : null,
          child: Opacity(
            opacity: enabled ? 1 : 0.35,
            child: Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: primary ? Colors.white : const Color(0x24FFFFFF),
                borderRadius: BorderRadius.circular(9),
              ),
              alignment: Alignment.center,
              child: Text(l, style: tpText(size: 19, w: FontWeight.w700, color: primary ? tpBrand : Colors.white)),
            ),
          ),
        );
    return Container(
      height: 42,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: const Color(0x40000000),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0x24FFFFFF)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        b('−', _qty > 1, false, () => setState(() => _qty--)),
        SizedBox(width: 28, child: Text('$_qty', textAlign: TextAlign.center, style: tpTitleText(size: 16))),
        b('+', _qty < _maxQty, true, () => setState(() => _qty++)),
      ]),
    );
  }

  Widget _buyBar() => TpBottom(children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Expanded(
              child: Text(
                  _numbered
                      ? '${_seats.map((x) => x.label).join(', ')} · $_catName'
                      : '$_qty ${_qty > 1 ? 'billets' : 'billet'} · $_catName',
                  maxLines: 1, overflow: TextOverflow.ellipsis, style: tpText(size: 13, color: tpMuted)),
            ),
            Text(tpMad(_total),
                style: tpText(size: 20, w: FontWeight.w800)
                    .copyWith(decoration: TextDecoration.underline, decorationColor: Colors.white)),
          ]),
        ),
        TpCta(
          label: l10n.smValidateSelection,
          onTap: () => setState(() {
            _pay = _defaultPay();
            _error = '';
            _step = 'pay';
          }),
        ),
      ]);

  // ─── B3 : paiement ───
  Widget _payView() {
    final noWallet = _walletBalance == null;
    return ListView(padding: const EdgeInsets.only(bottom: 20), children: [
      TpHeader(title: l10n.btPayment, onBack: _back),
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          TpRecap(rows: [
            TpKv(l10n.tpMatch, _title),
            if (_date.isNotEmpty) TpKv(l10n.wpDate, _date),
            TpKv(l10n.tpTickets, '$_qty × $_catName'),
            if (_numbered && _seats.isNotEmpty) TpKv(l10n.smSeats, _seats.map((x) => x.label).join(', ')),
            TpKv(l10n.btUnitPrice, tpMad(_unit)),
          ], total: TpKv(l10n.btTotalToPay, tpMad(_total))),
          TpSh2(l10n.wpPayWith),
          if (_payIds.isEmpty) TpAlert(l10n.tpNoPaymentMethod),
          // Moyens de paiement : enable_* + payment_methods_order + payment_methods_labels (API)
          for (final id in _payIds) _payOptionFor(id, noWallet),
          if (_pay == 'wallet' && noWallet && !_walletLoading)
            Container(
              margin: const EdgeInsets.only(top: 12),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(color: const Color(0x0FFFFFFF), borderRadius: BorderRadius.circular(12)),
              child: Row(children: [
                Expanded(
                  child: Text(l10n.btCreateWalletOneTap,
                      style: tpText(size: 13, color: const Color(0xC7FFFFFF), h: 1.4)),
                ),
                const SizedBox(width: 10),
                TpWhiteBtn(
                  label: l10n.btCreate,
                  height: 32,
                  fontSize: 12.5,
                  onTap: () async {
                    final ok = await Navigator.push<bool>(
                      context,
                      MaterialPageRoute(
                        builder: (_) => WalletCreatePage(
                            token: widget.token, organizationId: widget.currentOrganizationId),
                      ),
                    );
                    if (ok == true) _fetchWallet();
                  },
                ),
              ]),
            ),
          if (_pay == 'wallet' && !noWallet && _low2)
            Container(
              margin: const EdgeInsets.only(top: 12),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(color: tpErr.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
              child: Row(children: [
                Expanded(
                  child: Text(l10n.btMissingOnWallet('${tpMad(_total - _walletBalance!)}'),
                      style: tpText(size: 13, color: const Color(0xFFFFB3AC), h: 1.4)),
                ),
                const SizedBox(width: 10),
                TpWhiteBtn(label: l10n.wpTopUp, height: 32, fontSize: 12.5, onTap: _payNow),
              ]),
            ),
          if (_pay == 'cash') TpInfo(l10n.btCashReservedNote),
          if (_pay == 'cashplus') TpInfo(l10n.btCashplusNote),
          if (_error.isNotEmpty) TpAlert(_error),
        ]),
      ),
    ]);
  }

  /// Option de paiement (libellé et ordre venant de l'API)
  Widget _payOptionFor(String id, bool noWallet) {
    return switch (id) {
    'wallet' => _payOption(
        'wallet',
        _walletLabel,
        _walletLoading
            ? l10n.tpLoadingBalance
            : noWallet
                ? l10n.tpWalletNotActive
                : l10n.wpAvailableBalanceX('${tpMad(_walletBalance!)}'),
        Icons.account_balance_wallet_outlined,
        subColor: (!noWallet && (_walletBalance ?? 0) < _total) ? tpErr : tpMuted,
      ),
    'card' => _payOption('card', _cmiLabel, l10n.tpCardsSecure, Icons.credit_card_rounded),
    'baas' => _payOption('baas', _baasLabel, l10n.tpBaasCardSub, Icons.credit_score_rounded),
    'cash' => _payOption('cash', _agencyLabel, 'Chaabi Cash, Damane Cash, Tashilat', Icons.payments_outlined),
    _ => _payOption('cashplus', _cashplusLabel,
        l10n.tpCashplusSub(_cfg.cashplusFee.toStringAsFixed(_cfg.cashplusFee % 1 == 0 ? 0 : 1)), Icons.storefront_outlined),
    };
  }

  Widget _payOption(String id, String title, String sub, IconData icon, {Color subColor = tpMuted}) {
    final on = _pay == id;
    return TpCheckRow(
      on: on,
      onTap: () => setState(() {
        _pay = id;
        _error = '';
      }),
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
    );
  }

  // ─── B3b : référence de paiement en agence ───
  Widget _cashView() {
    final o = _order ?? {};
    final ref = (o['agency_reference'] ?? '').toString();
    final exp = tpParseDate(o['expiration_date']);
    final instructions = (o['instructions'] ?? '').toString();
    // Copie : « RÉFÉRENCE CHARI : XXX (200,00 MAD) » (bouton Copier, appui ou appui long sur la référence)
    Future<void> copyRef() async {
      final amount = tpMad(tpNum(o['amount'] ?? _total));
      // « RÉFÉRENCE CHARI : XXX (50,00 MAD) » / « RÉFÉRENCE CASHPLUS : XXX (50,00 MAD) »
      final lab = _pay == 'cashplus' ? l10n.btCashplusRefCaps : l10n.wpChariRefCaps;
      await Clipboard.setData(ClipboardData(text: '$lab : $ref ($amount)'));
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(
            content: Text(_pay == 'cashplus' ? l10n.btCashplusRefCopied : l10n.wpChariRefCopied),
            duration: const Duration(seconds: 2)));
    }
    return ListView(padding: const EdgeInsets.only(bottom: 20), children: [
      TpHeader(title: l10n.btCashPayment, onBack: () => Navigator.pop(context)),
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
        child: Column(children: [
          TpLab(_pay == 'cash' ? l10n.wpChariRefCaps : l10n.btYourPaymentRefCaps),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: ref.isNotEmpty ? copyRef : null,
            onLongPress: ref.isNotEmpty ? copyRef : null,
            child: Text(ref.isNotEmpty ? ref : '—',
                textAlign: TextAlign.center, style: tpTitleText(size: 30).copyWith(letterSpacing: 2)),
          ),
          // Copier / Partager la référence (texte : référence + CashPlus)
          if (ref.isNotEmpty) ...[
            const SizedBox(height: 12),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              _refBtn(Icons.copy_rounded, l10n.wpCopy, copyRef),
              const SizedBox(width: 10),
              _refBtn(Icons.ios_share_rounded, l10n.wpShare, () {
                final amount = tpMad(tpNum(o['amount'] ?? _total));
                Share.share(_pay == 'cashplus'
                    ? l10n.btCashplusShare(ref, amount)
                    : '${l10n.wpChariRefCaps} : $ref ($amount)');
              }),
            ]),
          ],
          const SizedBox(height: 10),
          Text.rich(
            TextSpan(children: [
              TextSpan(text: l10n.btShowRefAgency),
              TextSpan(text: tpMad(tpNum(o['amount'] ?? _total)), style: tpText(w: FontWeight.w800)),
              const TextSpan(text: '.'),
            ]),
            textAlign: TextAlign.center,
            style: tpText(size: 14, color: tpMuted, h: 1.5),
          ),
          if (exp != null) ...[
            const SizedBox(height: 16),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Icon(Icons.schedule_rounded, size: 16, color: tpGold),
              const SizedBox(width: 8),
              Flexible(child: Text.rich(TextSpan(children: [
                TextSpan(text: l10n.btReservedUntil, style: tpText(size: 13, color: tpGold)),
                TextSpan(
                    text: DateFormat('dd/MM à HH:mm').format(exp),
                    style: tpText(size: 13, w: FontWeight.w800, color: tpGold)),
              ]))),
            ]),
          ],
          TpRecap(rows: [
            TpKv(l10n.tpMatch, _title),
            TpKv(l10n.tpTickets, '$_qty × $_catName'),
            if ((o['order_number'] ?? '').toString().isNotEmpty) TpKv(l10n.tpOrder, o['order_number'].toString()),
          ], total: TpKv(l10n.btToPayAtAgency, tpMad(tpNum(o['amount'] ?? _total)))),
          if (instructions.isNotEmpty) TpInfo(instructions)
          else if (_pay == 'cashplus') TpInfo(l10n.btCashplusNote),
        ]),
      ),
    ]);
  }

  Widget _refBtn(IconData icon, String label, VoidCallback onTap) => GestureDetector(
        onTap: onTap,
        child: Container(
          height: 38,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(19),
            border: Border.all(color: const Color(0x4DFFFFFF)),
            color: const Color(0x14FFFFFF),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, size: 16, color: Colors.white),
            const SizedBox(width: 7),
            Text(label, style: tpText(size: 13, w: FontWeight.w700)),
          ]),
        ),
      );

  // ─── B4 : confirmation ───
  Widget _doneView() {
    final o = _order ?? {};
    final img = _event != null ? tpEventImage(_event!) : null;
    final paid = _payLabel(_pay);
    return ListView(padding: const EdgeInsets.only(bottom: 20), children: [
      const SizedBox(height: 34),
      // Billet (.tkc)
      Center(
        child: Transform.rotate(
          angle: -0.052,
          child: Container(
            width: 280,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: const LinearGradient(
                begin: Alignment(-0.6, -1),
                end: Alignment(0.6, 1),
                colors: [Color(0xFFA8161F), Color(0xFF7A0D17), Color(0xFF4A0710)],
              ),
              border: Border.all(color: const Color(0x33FFFFFF)),
              boxShadow: const [BoxShadow(color: Color(0x80000000), blurRadius: 44, offset: Offset(0, 20))],
            ),
            child: Column(children: [
              SizedBox(
                height: 70,
                child: Stack(fit: StackFit.expand, children: [
                  if (img != null)
                    ColorFiltered(
                      colorFilter: const ColorFilter.mode(Color(0x40000000), BlendMode.darken),
                      child: Image.network(img, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const SizedBox()),
                    ),
                  Positioned(
                    right: 10,
                    top: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: const Color(0xB3120104), borderRadius: BorderRadius.circular(6)),
                      child: Text('× $_qty', style: tpText(size: 11, w: FontWeight.w800)),
                    ),
                  ),
                ]),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      TpLab(l10n.btTicketCatCaps('${_catName.toUpperCase()}'), color: const Color(0xBFFFFFFF)),
                      const SizedBox(height: 3),
                      Text(_title, maxLines: 1, overflow: TextOverflow.ellipsis, style: tpTitleText(size: 16)),
                      const SizedBox(height: 3),
                      Row(children: [
                        const Icon(Icons.check_rounded, size: 13, color: Colors.white),
                        const SizedBox(width: 5),
                        Text(l10n.btConfirmed, style: tpText(size: 12, w: FontWeight.w800)),
                      ]),
                    ]),
                  ),
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.qr_code_2_rounded, color: tpBrand, size: 26),
                  ),
                ]),
              ),
            ]),
          ),
        ),
      ),
      const SizedBox(height: 18),
      Center(child: TpTitle(l10n.btBooked, size: 24)),
      Padding(
        padding: const EdgeInsets.fromLTRB(36, 10, 36, 0),
        child: Text(
          _qty > 1 ? l10n.btNTicketsInMyTickets('${_qty}') : l10n.btTicketInMyTickets,
          textAlign: TextAlign.center,
          style: tpText(size: 14, color: tpMuted, h: 1.5),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
        child: Column(children: [
          TpRecap(rows: [
            if (_date.isNotEmpty) TpKv(l10n.tpMatch, _date.replaceAll(' · ', ' à ')),
            TpKv(l10n.tpTickets, '$_qty × $_catName'),
            TpKv(l10n.tpPaidWith, '$paid · ${tpMad(tpNum(o['amount'] ?? _total))}'),
            if (_pay == 'wallet' && _walletBalance != null) TpKv(l10n.wpNewBalance, tpMad(_walletBalance!)),
            if ((o['order_number'] ?? '').toString().isNotEmpty) TpKv(l10n.wpReference, o['order_number'].toString()),
          ]),
          if (_qty > 1)
            GestureDetector(
              onTap: _myTickets,
              child: Container(
                margin: const EdgeInsets.only(top: 12),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0x4DFFFFFF)),
                ),
                child: Row(children: [
                  const TpTile(Icons.swap_horiz_rounded, size: 36),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(l10n.btTicketForSomeone, style: tpText(size: 14, w: FontWeight.w800)),
                      const SizedBox(height: 2),
                      Text(l10n.btTransferIt, style: tpText(size: 12, color: tpMuted)),
                    ]),
                  ),
                  const Icon(Icons.chevron_right, color: Color(0x99FFFFFF)),
                ]),
              ),
            ),
        ]),
      ),
    ]);
  }
}
