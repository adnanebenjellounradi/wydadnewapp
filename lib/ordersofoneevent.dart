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

  OrdersOfOneEventPage({
    Key? key,
    required this.token,
    required this.eventId,
    this.currentOrganizationId,
  }) : super(key: key);

  @override
  _OrdersOfOneEventPageState createState() => _OrdersOfOneEventPageState();
}

class _OrdersOfOneEventPageState extends State<OrdersOfOneEventPage> {
  List<dynamic> orders = [];
  bool isLoading = false;
  String eventName = '';
  String eventDate = '';
  String? userEmail;

  AppLocalizations get l10n => AppLocalizations.of(context)!;

  @override
  void initState() {
    super.initState();
    _loadUserEmail();
    fetchOrders();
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
    setState(() => isLoading = true);
    try {
      final uri = Uri.parse("https://ticketing.ma/api/customer/orders").replace(queryParameters: {
        "event_id": "${widget.eventId}",
        "offset": "0",
        "limit": "10",
        "appversion": "27",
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

  void _openTransferSelection() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SelectTicketsToTransferPage(
          token: widget.token,
          eventId: widget.eventId,
          currentOrganizationId: widget.currentOrganizationId,
          eventName: eventName,
          eventDate: eventDate,
          orders: _normalOrders,
          userEmail: userEmail,
        ),
      ),
    ).then((changed) {
      if (changed == true) fetchOrders();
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

  void _openOrder(dynamic order) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _OrderDetailPage(
          token: widget.token,
          organizationId: widget.currentOrganizationId,
          order: Map<String, dynamic>.from(order),
          eventName: eventName,
          eventDate: eventDate,
          userEmail: userEmail,
          isReceiver: isUserReceiver(order),
        ),
      ),
    ).then((changed) {
      if (changed == true) fetchOrders();
    });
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
                padding: EdgeInsets.only(bottom: normal.isNotEmpty ? 200 : 40),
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
                        _Lab('${normal.length} ${normal.length > 1 ? 'COMMANDES' : 'COMMANDE'}'),
                        const SizedBox(height: 4),
                        for (final o in normal) _orderRow(o),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Bouton fixe en bas : transférer des billets
          if (!isLoading && normal.isNotEmpty)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                // 50 px au-dessus de la barre système du téléphone
                padding: EdgeInsets.fromLTRB(20, 26, 20, 50 + MediaQuery.of(context).viewPadding.bottom),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0x00120104), Color(0xFF140105)],
                    stops: [0.0, 0.38],
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _Cta(
                      label: l10n.transferTicketsButton,
                      icon: Icons.send_rounded,
                      onTap: _openTransferSelection,
                    ),
                    const SizedBox(height: 8),
                    Text(l10n.btChooseTicketsNext,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: _font, fontSize: 12 * tpFs, color: _faint)),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// Ligne de commande (.row) : tuile + infos + statut + chevron
  Widget _orderRow(dynamic order) {
    final count = _ticketCount(order);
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

    return _RowTap(
      onTap: () => _openOrder(order),
      child: Row(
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
          const Icon(Icons.chevron_right, color: Color(0x99FFFFFF), size: 18),
        ],
      ),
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

class _OrderDetailPage extends StatefulWidget {
  final String token;
  final String? organizationId;
  final Map<String, dynamic> order;
  final String eventName;
  final String eventDate;
  final String? userEmail;
  final bool isReceiver;

  const _OrderDetailPage({
    required this.token,
    required this.organizationId,
    required this.order,
    required this.eventName,
    required this.eventDate,
    required this.userEmail,
    required this.isReceiver,
  });

  @override
  State<_OrderDetailPage> createState() => _OrderDetailPageState();
}

class _OrderDetailPageState extends State<_OrderDetailPage> {
  late Map<String, dynamic> _order;
  bool _loading = true;
  bool _changed = false;
  Map<String, dynamic>? _listing; // annonce active (Ticketplace) liée à cette commande
  String _toast = '';

  AppLocalizations get l10n => AppLocalizations.of(context)!;

  @override
  void initState() {
    super.initState();
    _order = widget.order;
    _fetchDetail();
    _fetchListing();
  }

  int get _eventId => _asInt(_order["event"]?["id"] ?? _order["event_id"]);
  int get _ticketId => _asInt(_order["ticket"]?["id"] ?? _order["ticket_id"]);

  /// Annonce active (status 0 / 3) pour ce match et cette catégorie
  Future<void> _fetchListing() async {
    try {
      final all = await TicketplaceService.getMyListings(token: widget.token).timeout(kTpTimeout);
      Map<String, dynamic>? found;
      for (final l in all) {
        if (!tpListingActive(l)) continue;
        if (_eventId > 0 && tpListingEventId(l) != _eventId) continue;
        final tid = _asInt(l['ticket']?['id'] ?? l['ticket_id']);
        if (_ticketId > 0 && tid > 0 && tid != _ticketId) continue;
        found = l;
        break;
      }
      if (mounted) setState(() => _listing = found);
    } catch (e) {
      debugPrint("fetchListing error: $e");
    }
  }

  List<dynamic> get _children => (_order["order_child"] as List<dynamic>?) ?? <dynamic>[];
  List<dynamic> get _listedChildren => _children.where((c) => _asInt(c?["status"]) == 2).toList();
  bool get _hasActiveListing => _listing != null && _listedChildren.isNotEmpty;

  double get _unitPrice {
    final p = _order["ticket"]?["price"];
    if (p != null && tpNum(p) > 0) return tpNum(p);
    final n = _ticketCount(_order);
    return n > 0 ? _orderTotal(_order) / n : 0;
  }

  /// Billets encore revendables : valides, pas en revente, pas transférés
  List<dynamic> get _resellable => _children.where((c) => _ticketState(c).viewable && _asInt(c?["status"]) != 2).toList();

  bool get _resaleOpen {
    final close = tpCloseDate(_order["event"]?["date"]);
    return close == null || DateTime.now().isBefore(close);
  }

  bool get _canResell =>
      !_loading &&
      !_fromTicketplace(_order) &&
      !_hasActiveListing &&
      _resaleOpen &&
      _resellable.isNotEmpty;

  void _refresh() {
    _changed = true;
    setState(() => _loading = true);
    _fetchDetail();
    _fetchListing();
  }

  Future<void> _resell() async {
    final ok = await tpEnsureWallet(context, token: widget.token, organizationId: widget.organizationId);
    if (!ok || !mounted) return;
    final ticketName = _order["ticket"]?["name"]?.toString();
    final list = _resellable;
    final tickets = <TpResaleTicket>[];
    for (var i = 0; i < list.length; i++) {
      final c = list[i];
      final cp = c?["price"] ?? c?["amount"];
      tickets.add(TpResaleTicket(
        id: _asInt(c?["id"]),
        label: ticketName != null ? l10n.btTicketNName('${_children.indexOf(c) + 1}', '${ticketName}') : l10n.btTicketN('${_children.indexOf(c) + 1}'),
        ref: (c?["ticket_number"] ?? '').toString(),
        place: _placeLabel(c?["ticket_data"], fallbackSeat: c?["seat"]),
        price: cp != null && tpNum(cp) > 0 ? tpNum(cp) : _unitPrice,
      ));
    }
    final ids = tickets.map((t) => t.id).where((id) => id > 0).toList();
    final r = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PublishResaleScreen(
          token: widget.token,
          orderChildIds: ids,
          originalPrice: tickets.fold(0.0, (a, t) => a + t.price),
          matchName: widget.eventName,
          tickets: tickets,
          ticketName: ticketName,
          orderRef: _order["order_id"]?.toString() ?? '#${_order["id"]}',
          eventDate: _order["event"]?["date"],
          organizationId: int.tryParse(widget.organizationId ?? ''),
        ),
      ),
    );
    if (r == true && mounted) _refresh();
  }

  Future<void> _editPrice() async {
    final l = _listing;
    if (l == null) return;
    final ids = _listedChildren.map((c) => _asInt(c?["id"])).where((id) => id > 0).toList();
    final v = await tpEditListingPrice(context,
        token: widget.token,
        listing: l,
        title: widget.eventName,
        known: TpListingTickets(ids, _unitPrice > 0 ? _unitPrice * ids.length : null));
    if (v != null && mounted) {
      setState(() => _toast = l10n.tpNewPriceSaved('${tpMad(v)}'));
      _refresh();
    }
  }

  Future<void> _cancelOffer() async {
    final l = _listing;
    if (l == null) return;
    final ok = await tpCancelListing(context, token: widget.token, listing: l);
    if (ok && mounted) {
      setState(() => _toast = l10n.tpOfferRemoved);
      _refresh();
    }
  }

  /// Le détail contient order_child = la vraie liste des billets
  Future<void> _fetchDetail() async {
    final id = _asInt(widget.order["id"]);
    if (id <= 0) {
      setState(() => _loading = false);
      return;
    }
    try {
      final res = await http.get(
        Uri.parse("https://ticketing.ma/api/customer/orders/$id"),
        headers: {
          "Authorization": "Bearer ${widget.token}",
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      );
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        if (data["success"] == true && data["data"] is Map && mounted) {
          setState(() => _order = {...widget.order, ...Map<String, dynamic>.from(data["data"])});
        }
      }
    } catch (e) {
      debugPrint("fetchOrderDetail error: $e");
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _openTicket(dynamic child) async {
    final changed = await _openSwipeTickets(
      context: context,
      token: widget.token,
      organizationId: widget.organizationId,
      order: _order,
      userEmail: widget.userEmail,
      eventName: widget.eventName,
      child: child,
    );
    if (changed == true) {
      _changed = true;
      setState(() => _loading = true);
      _fetchDetail();
    }
  }

  /// Statut d'un billet : libellé, couleur, billet consultable ?
  _TicketState _ticketState(dynamic child) {
    final isTransfer = _order["order_type"] == "Transfer";
    final orderStatus = _order["transfer_status"] as int?;
    final childStatus = child?["transfer_status"] as int?;

    if (isTransfer && widget.isReceiver) {
      if (orderStatus == 0) return _TicketState(l10n.inPendingLabel, _gold, false);
      return _TicketState(l10n.validLabel, Colors.white, true);
    }
    if (isTransfer || childStatus == 0) {
      return _TicketState(l10n.transferredLabel, const Color(0x80FFFFFF), false);
    }
    if (_asInt(child?["status"]) == 2 && _listing != null) {
      return _TicketState(l10n.btOnResale, _gold, false);
    }
    return _TicketState(l10n.validLabel, Colors.white, true);
  }

  @override
  Widget build(BuildContext context) {
    final ref = _order["order_id"]?.toString() ?? '#${_order["id"]}';
    final ticketName = _order["ticket"]?["name"]?.toString() ?? l10n.ticketFallback;
    final children = (_order["order_child"] as List<dynamic>?) ?? <dynamic>[];
    final tickets = children.isNotEmpty ? children : <dynamic>[null];
    final created = _formatDate(_order["created_at"]?.toString());
    final payment = _order["payment_method"]?.toString() ?? l10n.walletLabel;
    final meta = [if (created.isNotEmpty) created, _formatMad(_orderTotal(_order)), payment].join(' · ');

    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, _changed);
        return false;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0B0103),
        body: Stack(
          children: [
            const _Background(),
            SafeArea(
              child: ListView(
                padding: EdgeInsets.only(bottom: _canResell ? 220 : 40),
                children: [
                  _InnerHeader(
                    title: l10n.myTickets,
                    onBack: () => Navigator.pop(context, _changed),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Lab(l10n.btOrderRefCaps('${ref}').toUpperCase()),
                        const SizedBox(height: 6),
                        _Title(widget.eventName.isNotEmpty ? widget.eventName : l10n.matchPlaceholder),
                        const SizedBox(height: 8),
                        Text(
                          widget.eventDate.isNotEmpty
                              ? '${widget.eventDate} · ${l10n.stadiumName}'
                              : l10n.stadiumName,
                          style: const TextStyle(fontFamily: _font, fontSize: 13 * tpFs, color: Color(0xCCFFFFFF)),
                        ),
                        const SizedBox(height: 4),
                        Text(meta, style: const TextStyle(fontFamily: _font, fontSize: 12 * tpFs, color: _muted)),
                        if (_toast.isNotEmpty) TpToast(_toast),
                        const SizedBox(height: 22),
                        if (_loading)
                          const Padding(
                            padding: EdgeInsets.only(top: 30),
                            child: Center(child: CircularProgressIndicator(color: Colors.white)),
                          )
                        else ...[
                          _Lab('${tickets.length} ${tickets.length > 1 ? 'BILLETS' : 'BILLET'}'),
                          const SizedBox(height: 4),
                          for (var i = 0; i < tickets.length; i++) _ticketRow(tickets[i], i, ticketName),
                          ..._resaleSection(),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (_canResell)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0, // TpBottom ajoute déjà les 50 px
                child: TpBottom(children: [
                  TpCta(label: l10n.tpResellTickets, icon: Icons.sell_outlined, onTap: _resell),
                  TpHint(l10n.btChooseTicketsPriceNext),
                ]),
              ),
          ],
        ),
      ),
    );
  }

  /// Encadré revente (offre en cours, achat Ticketplace, revente fermée)
  List<Widget> _resaleSection() {
    if (_hasActiveListing) {
      final l = _listing!;
      final n = _listedChildren.length;
      final reserved = tpListingStatus(l) == 3;
      final close = tpCloseLong(_order["event"]?["date"]);
      return [
        Container(
          margin: const EdgeInsets.only(top: 20),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: _gold.withOpacity(0.08),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _gold.withOpacity(0.3)),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _Lab(n > 1 ? l10n.btOnSaleNCaps('${n}') : l10n.btOnSale1Caps, color: _gold),
            const SizedBox(height: 12),
            Row(children: [
              _kv(l10n.btSalePriceCaps, tpMad(tpListingTotal(l))),
              const SizedBox(width: 24),
              _kv(l10n.btYouWillReceiveCaps, tpMad(tpListingNet(l))),
            ]),
            const SizedBox(height: 12),
            Text(
                reserved
                    ? l10n.btBeingPaid
                    : close.isNotEmpty ? l10n.btAutoRemoveAt('${close}') : l10n.btAutoRemove2h,
                style: const TextStyle(fontFamily: _font, fontSize: 12.5 * tpFs, height: 1.45, color: _muted)),
            if (!reserved) ...[
              const SizedBox(height: 6),
              Row(children: [
                TpLink(label: l10n.tpEditPrice, onTap: _editPrice),
                const SizedBox(width: 22),
                TpLink(label: l10n.tpRemoveOffer, color: tpErr, onTap: _cancelOffer),
              ]),
            ],
          ]),
        ),
      ];
    }
    if (_fromTicketplace(_order)) {
      return [TpNote(l10n.btCannotResellBought)];
    }
    if (!_resaleOpen && _order["order_type"] != "Transfer") {
      return [TpNote(l10n.btResaleClosed)];
    }
    return const [];
  }

  Widget _kv(String k, String v) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(k,
            style: const TextStyle(
                fontFamily: _font, fontSize: 10 * tpFs, fontWeight: FontWeight.w800, letterSpacing: 1, color: _faint)),
        const SizedBox(height: 3),
        Text(v, style: const TextStyle(fontFamily: 'Unbounded', fontSize: 16 * tpTitleFs, fontWeight: FontWeight.w700, color: Colors.white)),
      ]);

  /// Ligne de billet : tuile + nom/place/numéro + statut + « Voir le billet »
  Widget _ticketRow(dynamic child, int index, String ticketName) {
    final state = _ticketState(child);
    final label = state.label;
    final color = state.color;
    final viewable = state.viewable;
    final place = _placeLabel(child?["ticket_data"] ?? _order["ticket_data"], fallbackSeat: child?["seat"]);
    final number = (child?["ticket_number"] ?? _order["ticket_number"])?.toString() ?? '';

    return _RowTap(
      onTap: viewable ? () => _openTicket(child) : null,
      child: Row(
        children: [
          const _Tile(icon: Icons.confirmation_number_outlined),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${l10n.ticket} ${index + 1} · $ticketName',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontFamily: _font, fontSize: 14.5 * tpFs, fontWeight: FontWeight.w800, color: Colors.white)),
                if (place.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(place,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontFamily: _font, fontSize: 12 * tpFs, color: Color(0xA6FFFFFF))),
                ],
                if (number.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text('N° $number', style: const TextStyle(fontFamily: _font, fontSize: 11.5 * tpFs, color: _faint)),
                ],
              ],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(label,
                  style: TextStyle(fontFamily: _font, fontSize: 12 * tpFs, fontWeight: FontWeight.w700, color: color)),
              if (viewable) ...[
                const SizedBox(height: 8),
                Text(l10n.btSeeTicket,
                    style: TextStyle(
                        fontFamily: _font, fontSize: 12.5 * tpFs, fontWeight: FontWeight.w700, color: Colors.white)),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _TicketState {
  final String label;
  final Color color;
  final bool viewable;
  const _TicketState(this.label, this.color, this.viewable);
}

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

/// Bouton blanc compact (.wbtn)
class _WhiteButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _WhiteButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 42,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
        child: Text(label,
            style: const TextStyle(fontFamily: _font, fontSize: 14 * tpFs, fontWeight: FontWeight.w800, color: _brand)),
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
