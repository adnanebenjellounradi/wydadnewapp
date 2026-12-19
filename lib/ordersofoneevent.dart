import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'l10n/app_localizations.dart';
import 'transfertHistory.dart';
import 'select_tickets_to_transfer_page.dart'; // E5b
import 'swipetickets.dart'; // ⚠️ adapte le nom réel
import 'ticketplace/ticketplace_service.dart';
import 'ticketplace/publish_resale_screen.dart';
import 'ticketplace/tp_ui.dart';
import 'transfer_api.dart';
import 'l10n/l10n_global.dart';
import 'ticket_rules.dart';
import 'net_log.dart';
import 'app_gate.dart';
import 'ticketplace/pay_config.dart';

const Duration kTpTimeout = Duration(seconds: 13);

// ─── Palette (maquette Ticketplace) ───────────────────────────
const _bg1 = Color(0xFF4A0710);
const _bg2 = Color(0xFF23030A);
const _bg3 = Color(0xFF120104);
const _brand = Color(0xFFA8161F);
const _gold = Color(0xFFF2C66D);
const _muted = Color(0x9EFFFFFF); // .62
const _faint = Color(0x73FFFFFF); // .45
const _font = 'Inter';

// ═══════════════════════════════════════════════════════════
// HELPERS PARTAGÉS (liste + détail)
// ═══════════════════════════════════════════════════════════

int _asInt(dynamic v) => v is int ? v : int.tryParse(v?.toString() ?? '') ?? 0;

String _formatMad(double v) => '${v.toStringAsFixed(2).replaceAll('.', ',')} MAD';

String _formatDate(String? raw, {String pattern = 'dd/MM/yyyy'}) {
  final d = DateTime.tryParse(raw ?? '');
  return d == null ? '' : DateFormat(pattern).format(d.toLocal());
}

double _orderTotal(dynamic order) {
  for (final c in [order["total"], order["amount"], order["price"], order["total_amount"], order["total_price"]]) {
    if (c == null) continue;
    if (c is num) return c.toDouble();
    final parsed = double.tryParse(c.toString());
    if (parsed != null) return parsed;
  }
  final children = order["order_child"] as List<dynamic>? ?? [];
  double sum = 0;
  for (final child in children) {
    final p = child["price"] ?? child["amount"] ?? child["ticket"]?["price"];
    if (p is num) {
      sum += p.toDouble();
    } else if (p != null) {
      sum += double.tryParse(p.toString()) ?? 0;
    }
  }
  if (sum > 0) return sum;
  final tp = order["ticket"]?["price"];
  final qty = order["quantity"];
  if (tp != null && qty != null) {
    final p = tp is num ? tp.toDouble() : double.tryParse(tp.toString()) ?? 0;
    return p * _asInt(qty);
  }
  return 0;
}

/// Billets mis en vente sur la Ticketplace : status = 2 (QR masqué)
int _listedCount(dynamic order) =>
    (order["order_child"] as List<dynamic>? ?? []).where((c) => _asInt(c?["status"]) == 2).length;

/// Commande achetée sur la Ticketplace
bool _fromTicketplace(dynamic order) {
  final t = (order["order_type"] ?? order["source"] ?? '').toString().toLowerCase();
  return t.contains('resale') || t.contains('ticketplace') || order["resale_ticket_id"] != null;
}

int _ticketCount(dynamic order) {
  final children = order["order_child"] as List<dynamic>? ?? [];
  if (children.isNotEmpty) return children.length;
  final q = _asInt(order["quantity"]);
  return q > 0 ? q : 1;
}

/// "Porte 5 · Bloc 1.2 · Place A23" à partir de ticket_data
String _placeLabel(dynamic data, {dynamic fallbackSeat}) {
  final parts = <String>[];
  if (data is Map) {
    final porte = data["porte"]?.toString();
    final bloc = data["bloc"]?.toString();
    final rang = data["rang"]?.toString();
    final place = data["place"]?.toString();
    if (porte != null && porte.isNotEmpty) parts.add(l10n.btGateX('${porte}'));
    if (bloc != null && bloc.isNotEmpty) parts.add(l10n.btBlockX('${bloc}'));
    if (rang != null && rang.isNotEmpty) parts.add(l10n.btRowX('${rang}'));
    if (place != null && place.isNotEmpty) parts.add(l10n.btSeatX('${place}'));
  }
  if (parts.isEmpty && fallbackSeat != null) parts.add(fallbackSeat.toString());
  return parts.join(' · ');
}

/// Ouvre SwipeTicketsPage pour une commande (et un billet précis si [child])
Future<dynamic> _openSwipeTickets({
  required BuildContext context,
  required String token,
  required String? organizationId,
  required dynamic order,
  required String? userEmail,
  required String eventName,
  dynamic child,
}) {
  final orderIdAsInt = _asInt(order["id"]);
  if (orderIdAsInt <= 0) return Future.value(null);

  final myEmail = userEmail?.trim();
  final orderType = order["order_type"]?.toString();
  final sender = order["sender"];
  final receiver = order["receiver"];

  final bool isSender =
      orderType == "Transfer" && sender != null && sender["email"]?.toString().trim() == myEmail;
  final bool isReceiver = receiver != null && receiver["email"]?.toString().trim() == myEmail;

  final children = (order["order_child"] as List<dynamic>? ?? []).cast<Map<String, dynamic>>();
  final List<Map<String, dynamic>> tickets = children.isNotEmpty
      ? children
      : <Map<String, dynamic>>[
    {
      "id": order["ticket"]?["id"],
      "ticket_number": order["ticket_number"] ?? '',
      "status": order["status"] ?? 0,
      "transfer_status": order["transfer_status"],
      "ticket_data": order["ticket_data"],
      "scan_history": order["scan_history"],
    }
  ];

  final filtered = isSender ? tickets.where((t) => (t["transfer_status"] ?? 20) != 0).toList() : tickets;

  int initialIndex = 0;
  if (child != null) {
    final idx = filtered.indexWhere((t) => t["id"] == child["id"]);
    if (idx >= 0) initialIndex = idx;
  }

  final ticketModel = (order["ticket"] as Map<String, dynamic>?) ??
      <String, dynamic>{"name": order["ticket"]?["name"] ?? '', "price": order["ticket"]?["price"] ?? 0};

  final Map<String, dynamic> event = (order["event"] as Map<String, dynamic>?) ??
      <String, dynamic>{
        "name": eventName,
        "date": order["event"]?["date"] ?? '',
        "address": order["event"]?["address"] ?? '',
        "date_qr_code": order["event"]?["date_qr_code"],
      };

  return Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => SwipeTicketsPage(
        token: token,
        orderId: orderIdAsInt,
        currentOrganizationId: organizationId,
        orderData: Map<String, dynamic>.from(order),
        tickets: tickets,
        event: event,
        ticket: ticketModel,
        isQrCode: (order["is_qr_code"] as int?) ?? 1,
        isTransferable: (order["is_transferable"] as int?) ?? 1,
        userEmail: userEmail,
        category: ticketModel["name"]?.toString(),
        isSender: isSender,
        senderEmail: order["sender"]?["email"]?.toString(),
        initialTicketIndex: initialIndex,
        selectedTicketId: child?["id"],
        isReceiver: isReceiver,
      ),
    ),
  );
}

// ═══════════════════════════════════════════════════════════
// V2 — MES BILLETS DU MATCH (liste des commandes)
// ═══════════════════════════════════════════════════════════

class OrdersOfOneEventPage extends StatefulWidget {
  final String token;
  final int eventId;
  final String? currentOrganizationId;
  /// Mode « Mes billets » : billets d'une seule commande (sélection, transfert, revente)
  final dynamic order;

  OrdersOfOneEventPage({
    Key? key,
    required this.token,
    required this.eventId,
    this.currentOrganizationId,
    this.order,
  }) : super(key: key);

  @override
  _OrdersOfOneEventPageState createState() => _OrdersOfOneEventPageState();
}

class _OrdersOfOneEventPageState extends State<OrdersOfOneEventPage> {
  List<dynamic> orders = [];
  bool isLoading = false;
  String eventName = '';
  String eventDate = '';
  dynamic _eventRawDate; // date brute de l'événement (règles transfert / revente)
  dynamic _eventQrDate; // date d'affichage du QR code (date_qr_code)
  final Set<int> _sel = {}; // billets cochés (transfert / revente groupés)
  // Détail des commandes (GET /orders/{id}) : la liste ne contient pas les billets
  final Map<String, Map<String, dynamic>> _details = {};
  final Set<String> _detailLoading = {};
  final Set<String> _detailTried = {}; // un seul essai par commande (pas de boucle si l'API échoue)
  Set<String>? _openOrders; // accordéons ouverts (null = pas encore initialisé → 1re commande ouverte)
  String? userEmail;

  AppLocalizations get l10n => AppLocalizations.of(context)!;

  /// true = page « Mes billets » d'une commande
  bool get _single => widget.order != null;

  @override
  void initState() {
    super.initState();
    _loadUserEmail();
    if (_single) {
      orders = [widget.order];
      final event = widget.order["event"];
      eventName = event?["name"]?.toString() ?? '';
      eventDate = _formatDate(event?["date"]?.toString(), pattern: 'dd/MM/yyyy · HH:mm');
      _eventRawDate = event?["date"];
      _eventQrDate = event?["date_qr_code"];
      _openOrders = {_orderKey(widget.order)};
    }
    fetchOrders();
  }

  /// Ouvre la page « Mes billets » de la commande
  Future<void> _openOrderTickets(dynamic order) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => OrdersOfOneEventPage(
          token: widget.token,
          eventId: widget.eventId,
          currentOrganizationId: widget.currentOrganizationId,
          order: order,
        ),
      ),
    );
    if (mounted) fetchOrders();
  }

  Future<void> _loadUserEmail() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => userEmail = prefs.getString('user_email')?.trim());
  }

  bool isUserReceiver(dynamic order) {
    if (order["order_type"] != "Transfer") return false;
    final receiverEmail = order["receiver"]?["email"]?.toString().trim();
    return userEmail != null && receiverEmail != null && receiverEmail.isNotEmpty && receiverEmail == userEmail;
  }

  bool _isPendingReceived(dynamic o) =>
      o["order_type"] == "Transfer" && isUserReceiver(o) && o["transfer_status"] == 0;

  List<dynamic> get _pendingOrders => orders.where(_isPendingReceived).toList();
  List<dynamic> get _normalOrders => orders.where((o) => !_isPendingReceived(o)).toList();

  Future<void> fetchOrders() async {
    _details.clear();
    _detailTried.clear();
    if (_single) {
      // Page d'une commande : on recharge seulement ses billets
      await _loadDetail(orders.first);
      return;
    }
    setState(() => isLoading = true);
    try {
      final uri = Uri.parse("https://ticketing.ma/api/customer/orders").replace(queryParameters: {
        "event_id": "${widget.eventId}",
        "offset": "0",
        "limit": "10",
        "appversion": await AppGate.installedVersion(),
      });
      final response = await http.get(uri, headers: {
        "Authorization": "Bearer ${widget.token}",
        "Content-Type": "application/json",
        "Accept": "application/json",
      });

      if (response.statusCode == 426) {
        if (mounted) setState(() => isLoading = false);
        _showUpdateRequiredDialog();
        return;
      }
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data["success"] == true && mounted) {
          setState(() {
            orders = data["data"] as List<dynamic>;
            if (orders.isNotEmpty) {
              final event = orders.first["event"];
              eventName = event?["name"]?.toString() ?? '';
              eventDate = _formatDate(event?["date"]?.toString(), pattern: 'dd/MM/yyyy · HH:mm');
              _eventRawDate = event?["date"];
      _eventQrDate = event?["date_qr_code"];
            }
          });
        }
      }
    } catch (e) {
      debugPrint("fetchOrders error: $e");
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  /// Accepter : POST /api/customer/accept-transfer {order_id, fan_id?}
  /// Refuser  : POST /api/customer/reject-transfer {order_id}
  Future<void> _handleTransferAction(int orderId, bool accept, {dynamic order}) async {
    String? fanId;
    final needsFanId = _asInt(order?["event"]?["enable_fan_id"]) == 1;
    if (accept && needsFanId) {
      fanId = await _askFanId();
      if (fanId == null) return;
    }
    TransferResult r = accept
        ? await TransferApi.acceptTransfer(token: widget.token, orderId: orderId, fanId: fanId)
        : await TransferApi.rejectTransfer(token: widget.token, orderId: orderId);
    // L'API peut exiger un Fan ID même si l'événement ne l'indiquait pas
    if (!r.ok && accept && fanId == null && r.message.toLowerCase().contains('fan')) {
      fanId = await _askFanId(error: r.message);
      if (fanId == null) return;
      r = await TransferApi.acceptTransfer(token: widget.token, orderId: orderId, fanId: fanId);
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(r.ok
          ? (accept ? l10n.btTransferAccepted : l10n.btTransferRejected)
          : r.message),
      backgroundColor: r.ok ? const Color(0xFF2E7D32) : const Color(0xFFC62828),
      behavior: SnackBarBehavior.floating,
    ));
    if (r.ok) fetchOrders();
  }

  /// Fenêtre de saisie du Fan ID (événements avec enable_fan_id = 1)
  Future<String?> _askFanId({String? error}) {
    final ctrl = TextEditingController();
    return showTpSheet<String>(context, builder: (ctx) {
      return StatefulBuilder(builder: (ctx, setS) {
        final ok = ctrl.text.trim().length >= 4;
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
          TpTitle(l10n.btYourFanId, size: 18),
          const SizedBox(height: 8),
          Text(l10n.btFanIdRequired,
              style: tpText(size: 14, color: tpMuted, h: 1.5)),
          const SizedBox(height: 12),
          TextField(
            controller: ctrl,
            autofocus: true,
            textCapitalization: TextCapitalization.characters,
            onChanged: (_) => setS(() {}),
            cursorColor: Colors.white,
            style: tpText(size: 16, w: FontWeight.w700),
            decoration: InputDecoration(
              hintText: 'FANID00000000000',
              hintStyle: tpText(size: 16, color: const Color(0x4DFFFFFF)),
              filled: true,
              fillColor: const Color(0x14FFFFFF),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            ),
          ),
          if (error != null) TpAlert(error),
          const SizedBox(height: 16),
          TpCta(label: l10n.btAcceptTransfer, enabled: ok, onTap: () => Navigator.pop(ctx, ctrl.text.trim())),
        ]);
      });
    });
  }


  void _openTransferHistory() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TransferHistoryPage(
          token: widget.token,
          userEmail: userEmail ?? '',
          eventId: widget.eventId,
        ),
      ),
    );
  }



  void _showUpdateRequiredDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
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
                  color: _gold.withOpacity(0.14),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.update_rounded, color: _gold, size: 28),
              ),
              const SizedBox(height: 18),
              Text(l10n.updateRequired,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontFamily: _font, fontSize: 19 * tpFs, fontWeight: FontWeight.w800, color: Colors.white)),
              const SizedBox(height: 10),
              Text(l10n.updateRequiredMessage,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontFamily: _font, fontSize: 14 * tpFs, height: 1.45, color: _muted)),
              const SizedBox(height: 22),
              _Cta(label: l10n.close, onTap: () => Navigator.of(ctx).pop()),
            ],
          ),
        ),
      ),
    );
  }

  // ─── BUILD ───
  @override
  Widget build(BuildContext context) {
    final pending = _pendingOrders;
    final normal = _normalOrders;

    return Scaffold(
      backgroundColor: const Color(0xFF0B0103),
      body: Stack(
        children: [
          const _Background(),
          SafeArea(
            child: isLoading
                ? const Center(child: CircularProgressIndicator(color: Colors.white))
                : RefreshIndicator(
              color: _brand,
              onRefresh: fetchOrders,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.only(bottom: _single && normal.isNotEmpty ? 200 : 40),
                children: [
                  _InnerHeader(
                    title: '',
                    trailing: _LinkButton(
                      icon: Icons.swap_horiz,
                      label: l10n.transfersButton,
                      onTap: _openTransferHistory,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
                    child: orders.isEmpty
                        ? _emptyState()
                        : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Lab(l10n.btMyTicketsCaps),
                        const SizedBox(height: 6),
                        _Title(eventName.isNotEmpty ? eventName : l10n.matchPlaceholder),
                        const SizedBox(height: 8),
                        Text(
                          eventDate.isNotEmpty ? '$eventDate · ${l10n.stadiumName}' : l10n.stadiumName,
                          style: const TextStyle(
                              fontFamily: _font, fontSize: 13 * tpFs, color: Color(0xCCFFFFFF)),
                        ),

                        // Transferts reçus en attente
                        if (pending.isNotEmpty) ...[
                          const SizedBox(height: 22),
                          _Lab(l10n.pendingTransferLabel('${pending.length}').toUpperCase(),
                              color: _gold),
                          for (final o in pending) _pendingCard(o),
                        ],

                        // Commandes
                        const SizedBox(height: 22),
                        if (!_single) _Lab('${normal.length} ${normal.length > 1 ? 'COMMANDES' : 'COMMANDE'}'),
                        const SizedBox(height: 4),
                        const SizedBox(height: 8),
                        for (var k = 0; k < normal.length; k++)
                          _single ? _orderAccordion(normal[k], k) : _orderCard(normal[k]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Barre du bas : transférer / revendre les billets cochés (pas si l'événement est terminé)
          if (_single && !isLoading && normal.isNotEmpty && !tkEventEnded(_eventRawDate))
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: EdgeInsets.fromLTRB(20, 26, 20, 50 + MediaQuery.of(context).viewPadding.bottom),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0x00120104), Color(0xFF140105)],
                    stops: [0.0, 0.38],
                  ),
                ),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text(
                    _sel.isEmpty ? l10n.obSelectHint : l10n.obSelectedCount('${_sel.length}'),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontFamily: _font,
                        fontSize: 12.5 * tpFs,
                        fontWeight: _sel.isEmpty ? FontWeight.w500 : FontWeight.w800,
                        color: _sel.isEmpty ? _faint : Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Opacity(
                    opacity: _sel.isEmpty ? 0.45 : 1,
                    child: Row(children: [
                      Expanded(
                        child: _WhiteButton(
                          label: '${l10n.wpTransferVerb}${_sel.isEmpty ? '' : ' (${_sel.length})'}',
                          // QR code affiché → « Transférer » grisé
                          onTap: _qrShown ? null : _transferSelected,
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Wallet désactivé (enable_baas_wallet) ou revente fermée → « Revendre » grisé
                      Expanded(
                        child: ValueListenableBuilder<bool>(
                          valueListenable: TpPayConfig.walletSection,
                          builder: (_, __, ___) => _YellowButton(
                            label: '${l10n.swResell}${_sel.isEmpty ? '' : ' (${_sel.length})'}',
                            // Revente fermée 2 h avant le coup d'envoi → grisé aussi
                            onTap: TpPayConfig.cached.ticketplaceOpen && _resaleWindowOpen && !_qrShown ? _resellSelected : null,
                          ),
                        ),
                      ),
                    ]),
                  ),
                ]),
              ),
            ),
        ],
      ),
    );
  }

  String _orderKey(dynamic o) => '${o["id"] ?? o["order_id"]}';

  /// Commande complète : liste + détail (billets) une fois chargé
  Map<String, dynamic> _full(dynamic o) {
    final d = _details[_orderKey(o)];
    final base = Map<String, dynamic>.from(o as Map);
    return d == null ? base : {...base, ...d};
  }

  /// Charge les billets d'une commande (une seule fois)
  Future<void> _loadDetail(dynamic o) async {
    final key = _orderKey(o);
    final id = _asInt(o["id"]);
    if (id <= 0 || _details.containsKey(key) || _detailLoading.contains(key) || _detailTried.contains(key)) return;
    _detailTried.add(key);
    _detailLoading.add(key);
    if (mounted) setState(() {});
    try {
      final url = "https://ticketing.ma/api/customer/orders/$id";
      final headers = {
        "Authorization": "Bearer ${widget.token}",
        "Content-Type": "application/json",
        "Accept": "application/json",
      };
      apiLogReq('GET', url, headers: headers);
      final res = await http.get(Uri.parse(url), headers: headers).timeout(const Duration(seconds: 15));
      apiLogRes('GET', url, res.statusCode, res.body);
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        if (data["success"] == true && data["data"] is Map) {
          _details[key] = Map<String, dynamic>.from(data["data"]);
          _logTickets(_details[key]!);
        }
      }
    } catch (e) {
      debugPrint("fetchOrderDetail error: $e");
    } finally {
      _detailLoading.remove(key);
      if (mounted) setState(() {});
    }
  }

  /// Statuts connus (0 non imprimé · 1 imprimé · 2 revente/transféré · 3 utilisé)
  bool _knownStatus(dynamic c) {
    final raw = c?["status"];
    if (raw == null) return false;
    final st = raw is int ? raw : int.tryParse('$raw');
    return st != null && st >= 0 && st <= 3;
  }

  /// Billets affichés d'une commande : ceux au statut inconnu sont masqués
  List<dynamic> _visibleChildren(dynamic order) =>
      (order["order_child"] as List<dynamic>? ?? []).where(_knownStatus).toList();

  /// Console : billets affichés pour une commande (id, n°, statut, transfert, place)
  void _logTickets(Map<String, dynamic> order) {
    final all = order["order_child"] as List<dynamic>? ?? [];
    final ch = _visibleChildren(order);
    final ref = order["order_id"] ?? '#${order["id"]}';
    debugPrint('🎫 Commande $ref — ${ch.length} billet(s) affiché(s) · ${order["ticket"]?["name"] ?? ''}');
    for (final c in all.where((c) => !_knownStatus(c))) {
      debugPrint('   ✗ masqué (statut inconnu) : id=${c?["id"]} n°=${c?["ticket_number"] ?? '-'} status=${c?["status"]}');
    }
    for (var i = 0; i < ch.length; i++) {
      final c = ch[i];
      final (label, _) = _childState(c);
      debugPrint('   ${i + 1}. id=${c?["id"]} n°=${c?["ticket_number"] ?? '-'} '
          'status=${c?["status"]} transfer_status=${c?["transfer_status"]} → $label · '
          '${_placeLabel(c?["ticket_data"], fallbackSeat: c?["seat"])} · '
          'transférable=${_canTransferChild(order, c)} revendable=${_canResellChild(order, c)}');
    }
  }

  /// Statut d'un billet dans la liste (Non imprimé, Imprimé, Transféré, Utilisé…) + couleur
  (String, Color) _childState(dynamic c) {
    final st = _asInt(c?["status"]);
    final ts = c?["transfer_status"] == null ? 20 : _asInt(c?["transfer_status"]);
    if (ts == 0) return (l10n.inPendingLabel, _gold); // transfert en attente
    if (ts == 2) return (l10n.statusRejected, const Color(0x80FFFFFF)); // transfert refusé
    switch (st) {
      case 0:
        return (l10n.statusNotPrinted, Colors.white);
      case 1:
        return (l10n.statusPrinted, const Color(0xB3FFFFFF));
      case 2:
        return ts == 1 ? (l10n.statusTransferred, const Color(0x80FFFFFF)) : (l10n.btOnResale, _gold);
      case 3:
        return (l10n.statusUsed, const Color(0x80FFFFFF));
      default:
        return (l10n.statusUnknown, const Color(0x80FFFFFF));
    }
  }


  /// Commande en accordéon : en-tête + billets à cocher (transfert / revente groupés) + bouton QR
  Widget _orderAccordion(dynamic listOrder, int index) {
    final key = _orderKey(listOrder);
    _openOrders ??= {key}; // première commande ouverte par défaut
    final open = _openOrders!.contains(key);
    final order = _full(listOrder);
    final hasDetail = _details.containsKey(key);
    // Billets en cours de chargement : pas encore de détail et premier essai pas terminé
    final loadingTickets = !hasDetail && !(_detailTried.contains(key) && !_detailLoading.contains(key));
    if (open && !hasDetail && !_detailTried.contains(key)) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _loadDetail(listOrder));
    }
    final children = _visibleChildren(order);
    final ticketName = order["ticket"]?["name"]?.toString() ?? l10n.ticketFallback;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white.withOpacity(0.07),
        border: Border.all(color: Colors.white.withOpacity(open ? 0.22 : 0.14)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: [
        // En-tête (ouvre / ferme) — absent de la page « Mes billets » : billets directement
        if (!_single)
        InkWell(
          onTap: _single ? null : () => setState(() {
            if (open) {
              _openOrders!.remove(key);
            } else {
              _openOrders!.add(key);
            }
          }),
          child: Container(
            padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.04),
              border: open ? Border(bottom: BorderSide(color: Colors.white.withOpacity(0.08))) : null,
            ),
            child: _orderRow(order,
                chevron: _single ? const SizedBox.shrink() : AnimatedRotation(
                  turns: open ? 0.25 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: const Icon(Icons.chevron_right, color: Color(0x99FFFFFF), size: 20),
                )),
          ),
        ),
        // Billets de la commande, affichés directement
        AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: !open
              ? const SizedBox(width: double.infinity)
              : loadingTickets
                  ? const Padding(
                      padding: EdgeInsets.symmetric(vertical: 22),
                      child: Center(
                        child: SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(strokeWidth: 2.4, color: Colors.white)),
                      ),
                    )
                  : children.isEmpty
                      ? Padding(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          child: Center(
                            child: Text(l10n.noTicketFound,
                                style: const TextStyle(fontFamily: _font, fontSize: 13 * tpFs, color: _muted)),
                          ),
                        )
                      : Column(children: [
                          for (var i = 0; i < children.length; i++) _ticketLine(order, children[i], i, ticketName),
                        ]),
        ),
      ]),
    );
  }

  /// Commande dans la liste : un clic ouvre « Mes billets » de cette commande
  Widget _orderCard(dynamic order) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white.withOpacity(0.07),
        border: Border.all(color: Colors.white.withOpacity(0.14)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _openOrderTickets(order),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
          child: _orderRow(order),
        ),
      ),
    );
  }

  /// Ligne d'un billet : case à cocher · billet · place · état · bouton QR
  Widget _ticketLine(dynamic order, dynamic c, int i, String ticketName) {
    final id = _asInt(c?["id"]);
    final selectable = id > 0 && (_canTransferChild(order, c) || _canResellChild(order, c));
    final checked = _sel.contains(id);
    final (label, color) = _childState(c);
    final place = _placeLabel(c?["ticket_data"], fallbackSeat: c?["seat"]);
    final ts = c?["transfer_status"] == null ? 20 : _asInt(c?["transfer_status"]);
    final showQr = ts != 0; // pas de QR pour un billet en cours de transfert

    return InkWell(
      onTap: selectable
          ? () => setState(() {
                if (checked) {
                  _sel.remove(id);
                } else {
                  _sel.add(id);
                }
              })
          : null,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 10, 10, 10),
        decoration: BoxDecoration(
          color: checked ? Colors.white.withOpacity(0.07) : null,
          border: i == 0 ? null : Border(top: BorderSide(color: Colors.white.withOpacity(0.05))),
        ),
        child: Row(children: [
          _SelBox(checked: checked, disabled: !selectable),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l10n.btTicketNName('${i + 1}', ticketName),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontFamily: _font,
                      fontSize: 14 * tpFs,
                      fontWeight: FontWeight.w700,
                      color: Colors.white.withOpacity(selectable ? 1 : 0.6))),
              if (place.isNotEmpty)
                Text(place,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontFamily: _font, fontSize: 12 * tpFs, color: _muted)),
              const SizedBox(height: 2),
              Text(label,
                  style: TextStyle(fontFamily: _font, fontSize: 11 * tpFs, fontWeight: FontWeight.w700, color: color)),
            ]),
          ),
          if (showQr) ...[
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () => _openQr(order, c),
              child: Container(
                height: 34,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: const Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.qr_code_2_rounded, color: _brand, size: 18),
                  SizedBox(width: 4),
                  Text('QR',
                      style: TextStyle(fontFamily: _font, fontSize: 12.5, fontWeight: FontWeight.w800, color: _brand)),
                ]),
              ),
            ),
          ],
        ]),
      ),
    );
  }

  // ─── Sélection : règles, transfert et revente groupés ───

  /// Le billet peut-il être transféré ? (règles communes ticket_rules.dart)
  bool _canTransferChild(dynamic order, dynamic c) => tkTransferAllowed(
        eventDate: order["event"]?["date"] ?? _eventRawDate,
        ticketStatus: c?["status"],
        isTransferable: order["ticket"]?["is_transferable"] ?? order["is_transferable"],
        transferStatus: c?["transfer_status"],
        orderTransferStatus: order["transfer_status"],
        // Règles avec QR code : plus de transfert dès que le QR code est affiché
        event: {'date_qr_code': order["event"]?["date_qr_code"] ?? _eventQrDate},
      );

  /// QR code affiché (date_qr_code atteinte, ou 5 h avant le coup d'envoi) : ni revente ni transfert
  bool get _qrShown => tkShouldShowQr(_eventRawDate, _eventQrDate);

  /// Revente encore possible : jusqu'à 2 h avant le coup d'envoi
  bool get _resaleWindowOpen {
    final close = tpCloseDate(_eventRawDate);
    return close == null || DateTime.now().isBefore(close);
  }

  /// Pourquoi le billet ne peut pas être revendu (null = revendable)
  String? _resellBlockReason(dynamic order, dynamic c) {
    final d = order["event"]?["date"] ?? _eventRawDate;
    if (tkEventEnded(d)) return l10n.obReasonEnded;
    if (tkShouldShowQr(d, order["event"]?["date_qr_code"] ?? _eventQrDate)) return l10n.obReasonQrShown;
    final close = tpCloseDate(d);
    if (close != null && !DateTime.now().isBefore(close)) return l10n.obReasonClosed;
    if (_fromTicketplace(order)) return l10n.obReasonTicketplace;
    if (order["order_type"] == "Transfer" && !isUserReceiver(order)) return l10n.obReasonSentTransfer;
    // Billet reçu par transfert : revente interdite, bloquée dès le bouton « Revendre »
    if (order["order_type"] == "Transfer") return l10n.obReasonReceivedTransfer;
    final ts = c?["transfer_status"] == null ? 20 : _asInt(c?["transfer_status"]);
    if (ts == 0) return l10n.obReasonTransferPending;
    if (ts == 2) return l10n.obReasonTransferRejected;
    switch (_asInt(c?["status"])) {
      case 0:
        return null;
      case 1:
        return l10n.obReasonPrinted;
      case 2:
        return l10n.obReasonOnResale;
      case 3:
        return l10n.obReasonUsed;
      default:
        return l10n.obReasonInvalid;
    }
  }

  /// Le billet peut-il être revendu ? (événement non terminé, revente ouverte, billet valide)
  bool _canResellChild(dynamic order, dynamic c) => _resellBlockReason(order, c) == null;

  /// Billets sélectionnés avec leur commande : [(commande, billet, index dans la commande)]
  List<(dynamic, dynamic, int)> get _selectedItems {
    final out = <(dynamic, dynamic, int)>[];
    for (final o in _normalOrders.map(_full)) {
      final ch = _visibleChildren(o);
      for (var i = 0; i < ch.length; i++) {
        if (_sel.contains(_asInt(ch[i]?["id"]))) out.add((o, ch[i], i));
      }
    }
    return out;
  }

  void _snack(String m) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(m, style: const TextStyle(fontFamily: _font)),
      backgroundColor: const Color(0xFF3A050C),
      behavior: SnackBarBehavior.floating,
    ));
  }

  /// Ouvre le billet en plein écran (QR code)
  Future<void> _openQr(dynamic order, dynamic child) async {
    final changed = await _openSwipeTickets(
      context: context,
      token: widget.token,
      organizationId: widget.currentOrganizationId,
      order: order,
      userEmail: userEmail,
      eventName: eventName,
      child: child,
    );
    // Retour (bouton du téléphone ou flèche) depuis le billet → liste des commandes
    // (la page « Mes billets » se ferme aussi ; la liste se recharge à son retour)
    if (_single && mounted) {
      Navigator.pop(context, changed);
      return;
    }
    if (changed == true) {
      _sel.clear();
      fetchOrders();
    }
  }

  /// Transfert groupé des billets cochés
  Future<void> _transferSelected() async {
    final items = _selectedItems;
    if (items.isEmpty) return _snack(l10n.obSelectHint);
    if (items.any((x) => !_canTransferChild(x.$1, x.$2))) return _snack(l10n.obNotTransferable);
    // Feuille « destinataire » → confirmation → envoi, directement sur cette page
    final changed = await openTicketTransfer(
      context,
      token: widget.token,
      eventId: widget.eventId,
      currentOrganizationId: widget.currentOrganizationId,
      eventName: eventName,
      eventDate: eventDate,
      orders: _normalOrders.map(_full).toList(),
      userEmail: userEmail,
      preselectedIds: Set<int>.from(_sel),
    );
    if (changed && mounted) {
      setState(() => _sel.clear());
      fetchOrders();
    }
  }

  /// Revente groupée des billets cochés (une même catégorie)
  Future<void> _resellSelected() async {
    final items = _selectedItems;
    if (items.isEmpty) return _snack(l10n.obSelectHint);
    // Premier billet bloquant : on affiche lequel et pourquoi
    for (final (o, c, i) in items) {
      final why = _resellBlockReason(o, c);
      if (why != null) {
        final name = o["ticket"]?["name"]?.toString();
        final label = name != null ? l10n.btTicketNName('${i + 1}', name) : l10n.btTicketN('${i + 1}');
        return _snack(l10n.obCannotResellX(label, why));
      }
    }
    final cats = items.map((x) => '${x.$1["ticket"]?["id"] ?? x.$1["ticket"]?["name"]}').toSet();
    if (cats.length > 1) return _snack(l10n.obResellSameCategory);

    final ok = await tpEnsureWallet(context, token: widget.token, organizationId: widget.currentOrganizationId);
    if (!ok || !mounted) return;

    final first = items.first.$1;
    final ticketName = first["ticket"]?["name"]?.toString();
    final tickets = <TpResaleTicket>[];
    for (final (o, c, i) in items) {
      final cp = c?["price"] ?? c?["amount"];
      final tp = o["ticket"]?["price"];
      final n = _ticketCount(o);
      final unit = tp != null && tpNum(tp) > 0 ? tpNum(tp) : (n > 0 ? _orderTotal(o) / n : 0.0);
      tickets.add(TpResaleTicket(
        id: _asInt(c?["id"]),
        label: ticketName != null ? l10n.btTicketNName('${i + 1}', ticketName) : l10n.btTicketN('${i + 1}'),
        ref: (c?["ticket_number"] ?? '').toString(),
        place: _placeLabel(c?["ticket_data"], fallbackSeat: c?["seat"]),
        price: cp != null && tpNum(cp) > 0 ? tpNum(cp) : unit,
      ));
    }
    final refs = items.map((x) => x.$1["order_id"]?.toString() ?? '#${x.$1["id"]}').toSet().join(', ');
    final r = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PublishResaleScreen(
          token: widget.token,
          orderChildIds: tickets.map((t) => t.id).where((id) => id > 0).toList(),
          originalPrice: tickets.fold(0.0, (a, t) => a + t.price),
          matchName: eventName,
          tickets: tickets,
          ticketName: ticketName,
          orderRef: refs,
          eventDate: first["event"]?["date"] ?? _eventRawDate,
          organizationId: int.tryParse(widget.currentOrganizationId ?? ''),
        ),
      ),
    );
    if (r == true && mounted) {
      setState(() => _sel.clear());
      fetchOrders();
    }
  }

  /// En-tête de commande : tuile + infos + statut + chevron
  Widget _orderRow(dynamic order, {Widget? chevron}) {
    // Nombre de billets affichés (statut inconnu exclu) dès que le détail est chargé
    final count = _details.containsKey(_orderKey(order)) ? _visibleChildren(order).length : _ticketCount(order);
    final ticketName = order["ticket"]?["name"]?.toString() ?? l10n.ticketFallback;
    final children = order["order_child"] as List<dynamic>? ?? [];
    // Variable intermédiaire : l’accès null-safe dans un ternaire est mal interprété par Dart
    final dynamic ticketData = children.isNotEmpty ? children.first["ticket_data"] : order["ticket_data"];
    final String? porte = ticketData is Map ? ticketData["porte"]?.toString() : null;
    final sub = '$count × $ticketName${porte != null && porte.isNotEmpty ? ' · Porte $porte' : ''}';
    final created = _formatDate(order["created_at"]?.toString());
    final meta = [if (created.isNotEmpty) created, _formatMad(_orderTotal(order))].join(' · ');
    final ref = order["order_id"]?.toString() ?? '#${order["id"]}';

    // Statut + étiquette
    String status = l10n.paidLabel;
    Color statusColor = Colors.white;
    String? tag;
    if (order["order_type"] == "Transfer") {
      if (isUserReceiver(order)) {
        status = l10n.receivedLabel;
        final from = order["sender"]?["name"]?.toString() ?? order["user"]?["name"]?.toString();
        if (from != null && from.isNotEmpty) tag = '${l10n.receivedFrom} $from';
      } else {
        status = l10n.transferredLabel;
        statusColor = _gold;
      }
    }
    Color tagColor = _gold;
    if (_fromTicketplace(order)) {
      tag = l10n.btBoughtOnTicketplace;
      tagColor = Colors.white;
    } else {
      final listed = _listedCount(order);
      if (listed > 0) tag = '$listed ${listed > 1 ? 'billets en revente' : 'billet en revente'}';
    }

    return Row(
        children: [
          const _Tile(icon: Icons.receipt_long_outlined),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(l10n.btOrderRef('${ref}'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontFamily: _font, fontSize: 15 * tpFs, fontWeight: FontWeight.w800, color: Colors.white)),
                    ),
                    const SizedBox(width: 10),
                    Text(status,
                        style: TextStyle(
                            fontFamily: _font, fontSize: 12 * tpFs, fontWeight: FontWeight.w700, color: statusColor)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(sub,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontFamily: _font, fontSize: 13 * tpFs, color: Color(0xBFFFFFFF))),
                const SizedBox(height: 4),
                Text(meta, style: const TextStyle(fontFamily: _font, fontSize: 12 * tpFs, color: _muted)),
                if (tag != null) ...[
                  const SizedBox(height: 4),
                  Text(tag,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          fontFamily: _font, fontSize: 12 * tpFs, fontWeight: FontWeight.w700, color: tagColor)),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          chevron ?? const Icon(Icons.chevron_right, color: Color(0x99FFFFFF), size: 18),
        ],
    );
  }

  /// Transfert reçu en attente : accepter / refuser (style .offer)
  Widget _pendingCard(dynamic order) {
    final sender = order["sender"]?["name"]?.toString() ??
        order["user"]?["name"]?.toString() ??
        l10n.senderPlaceholder;
    final children = order["order_child"] as List<dynamic>? ?? [];
    final ticketName = order["ticket"]?["name"]?.toString() ?? l10n.ticketFallback;
    final place = _placeLabel(children.isNotEmpty ? children.first["ticket_data"] : order["ticket_data"]);
    final orderId = _asInt(order["id"]);

    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _gold.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _gold.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const _Tile(icon: Icons.move_to_inbox_rounded, color: _gold),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.receivedTicketFrom(sender),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontFamily: _font, fontSize: 14.5 * tpFs, fontWeight: FontWeight.w800, color: Colors.white)),
                    const SizedBox(height: 3),
                    Text([ticketName, if (place.isNotEmpty) place].join(' · '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontFamily: _font, fontSize: 12 * tpFs, color: Color(0xA6FFFFFF))),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(l10n.transferAcceptInfo,
              style: const TextStyle(fontFamily: _font, fontSize: 12.5 * tpFs, height: 1.45, color: _muted)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _OutlineButton(
                  label: l10n.refuse,
                  onTap: () => _handleTransferAction(orderId, false, order: order),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _WhiteButton(
                  label: l10n.accept,
                  onTap: () => _handleTransferAction(orderId, true, order: order),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Padding(
      padding: const EdgeInsets.only(top: 80),
      child: Column(
        children: [
          const _Tile(icon: Icons.confirmation_number_outlined, size: 56),
          const SizedBox(height: 14),
          Text(l10n.noOrdersFound,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontFamily: _font, fontSize: 16 * tpFs, fontWeight: FontWeight.w800, color: Colors.white)),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
// V3 — COMMANDE ET BILLETS
// ═══════════════════════════════════════════════════════════


// ═══════════════════════════════════════════════════════════
// WIDGETS (style maquette)
// ═══════════════════════════════════════════════════════════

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

/// En-tête interne (.ihd) : flèche retour + titre + action à droite
class _InnerHeader extends StatelessWidget {
  final String title;
  final Widget? trailing;
  final VoidCallback? onBack;

  const _InnerHeader({required this.title, this.trailing, this.onBack});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 14, 16, 0),
      child: SizedBox(
        height: 44,
        child: Row(
          children: [
            SizedBox(
              width: 44,
              height: 44,
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.chevron_left, color: Colors.white, size: 28),
                onPressed: onBack ?? () => Navigator.maybePop(context),
              ),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(title,
                  style: const TextStyle(
                      fontFamily: _font, fontSize: 15 * tpFs, fontWeight: FontWeight.w700, color: Colors.white)),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}

/// Petit libellé en capitales (.lab)
class _Lab extends StatelessWidget {
  final String text;
  final Color color;
  const _Lab(this.text, {this.color = _faint});

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: TextStyle(
            fontFamily: _font, fontSize: 11 * tpFs, fontWeight: FontWeight.w800, letterSpacing: 1.3, color: color));
  }
}

/// Grand titre (h2.t)
class _Title extends StatelessWidget {
  final String text;
  const _Title(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(
          fontFamily: 'Unbounded',
          fontSize: 24 * tpTitleFs,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
          height: 1.15,
          color: Colors.white,
        ));
  }
}

/// Tuile d'icône (.tile)
class _Tile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  const _Tile({required this.icon, this.color = Colors.white, this.size = 42});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color == Colors.white ? Colors.white.withOpacity(0.08) : color.withOpacity(0.16),
        borderRadius: BorderRadius.circular(size * 0.26),
      ),
      child: Icon(icon, color: color, size: size * 0.48),
    );
  }
}

/// Ligne cliquable avec séparateur bas (.row)
class _RowTap extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  const _RowTap({required this.child, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Color(0x14FFFFFF))),
        ),
        child: child,
      ),
    );
  }
}

/// Bouton principal blanc (.cta)
class _Cta extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback onTap;
  const _Cta({required this.label, required this.onTap, this.icon});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 54,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [BoxShadow(color: Color(0x73000000), blurRadius: 30, offset: Offset(0, 12))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, color: _brand, size: 18),
              const SizedBox(width: 8),
            ],
            Text(label,
                style: const TextStyle(
                    fontFamily: _font, fontSize: 16 * tpFs, fontWeight: FontWeight.w800, color: _brand)),
          ],
        ),
      ),
    );
  }
}

/// Case à cocher (même style que « Transférer des billets »)
class _SelBox extends StatelessWidget {
  final bool checked;
  final bool disabled;
  const _SelBox({required this.checked, this.disabled = false});
  @override
  Widget build(BuildContext context) => Opacity(
        opacity: disabled ? 0.35 : 1,
        child: Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            color: checked ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: Colors.white.withOpacity(checked ? 1 : 0.45), width: 2),
          ),
          child: checked ? const Icon(Icons.check_rounded, size: 15, color: _brand) : null,
        ),
      );
}

/// Bouton blanc compact (.wbtn)
class _WhiteButton extends StatelessWidget {
  final String label;
  /// null : bouton grisé et inactif
  final VoidCallback? onTap;
  const _WhiteButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final off = onTap == null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 42,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: off ? Colors.white.withOpacity(0.08) : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: off ? Border.all(color: Colors.white.withOpacity(0.18)) : null,
        ),
        child: Text(label,
            style: TextStyle(
                fontFamily: _font,
                fontSize: 14 * tpFs,
                fontWeight: FontWeight.w800,
                color: off ? Colors.white.withOpacity(0.45) : _brand)),
      ),
    );
  }
}

/// Bouton jaune (Revendre) : fond jaune, texte noir
class _YellowButton extends StatelessWidget {
  final String label;
  /// null : bouton grisé et inactif
  final VoidCallback? onTap;
  const _YellowButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final off = onTap == null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 42,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: off ? Colors.white.withOpacity(0.08) : const Color(0xFFFEE15A),
          borderRadius: BorderRadius.circular(10),
          border: off ? Border.all(color: Colors.white.withOpacity(0.18)) : null,
        ),
        child: Text(label,
            style: TextStyle(
                fontFamily: _font,
                fontSize: 14 * tpFs,
                fontWeight: FontWeight.w800,
                color: off ? Colors.white.withOpacity(0.45) : Colors.black)),
      ),
    );
  }
}

/// Bouton contour (.obtn)
class _OutlineButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _OutlineButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 42,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white.withOpacity(0.45)),
        ),
        child: Text(label,
            style: const TextStyle(
                fontFamily: _font, fontSize: 14 * tpFs, fontWeight: FontWeight.w800, color: Colors.white)),
      ),
    );
  }
}

/// Lien texte avec icône (.lk)
class _LinkButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _LinkButton({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: Colors.white),
            const SizedBox(width: 6),
            Text(label,
                style: const TextStyle(
                    fontFamily: _font, fontSize: 13 * tpFs, fontWeight: FontWeight.w700, color: Colors.white)),
          ],
        ),
      ),
    );
  }
}
