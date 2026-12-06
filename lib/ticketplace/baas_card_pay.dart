// ═══════════════════════════════════════════════════════════════
// Paiement par carte bancaire Chari (BAAS_CARD) d'une commande déjà créée
//   • Billetterie : POST /api/customer/orders {payment_type: BAAS_CARD}        → order_id
//   • Ticketplace : POST /api/customer/ticketplace/listings/{id}/checkout BAAS_CARD → order_id (réservé 15 min)
//   puis POST /api/customer/payment/baas/{order_id}
//        { customerTokenizedCardId + baas_card_cvv }   (carte enregistrée)
//     ou { baas_card_first_name, baas_card_last_name, baas_card_pan, baas_card_expiry (MM/YY), baas_card_cvv }
//        + redirect_url  → data.redirect_url = page 3D Secure
//   et enfin GET /api/customer/orders/{order_id} pour confirmer le paiement.
// ═══════════════════════════════════════════════════════════════
import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:webview_flutter/webview_flutter.dart';
import '../wallet/wp_api.dart';
import '../wallet/wp_ui.dart';
import '../l10n/l10n_global.dart';
import '../net_log.dart';
import 'pay_config.dart';

const String _baasReturn = 'https://store.ticketing.test/user/profile';

/// Ouvre l'écran de paiement par carte Chari. Renvoie true si la commande est payée.
Future<bool> tpPayWithBaasCard(
  BuildContext context, {
  required String token,
  required int orderId,
  required double amount,
  String? title,
}) async {
  final r = await Navigator.push<bool>(
    context,
    MaterialPageRoute(builder: (_) => TpBaasCardPage(token: token, orderId: orderId, amount: amount, title: title)),
  );
  return r == true;
}

/// La commande est-elle payée ? (GET /api/customer/orders/{id})
Future<bool> tpOrderIsPaid(String token, int orderId) async {
  try {
    final url = 'https://ticketing.ma/api/customer/orders/$orderId';
    final headers = {'Authorization': 'Bearer $token', 'Accept': 'application/json'};
    apiLogReq('GET', url, headers: headers);
    final r = await http.get(Uri.parse(url), headers: headers).timeout(const Duration(seconds: 15));
    apiLogRes('GET', url, r.statusCode, r.body);
    final b = jsonDecode(r.body);
    final d = b is Map ? b['data'] : null;
    if (d is Map) return d['is_paid'] == true || tpInt(d['payment_status']) == 1;
  } catch (_) {}
  return false;
}

class TpBaasCardPage extends StatefulWidget {
  final String token;
  final int orderId;
  final double amount;
  final String? title;
  const TpBaasCardPage({Key? key, required this.token, required this.orderId, required this.amount, this.title})
      : super(key: key);
  @override
  State<TpBaasCardPage> createState() => _TpBaasCardPageState();
}

class _TpBaasCardPageState extends State<TpBaasCardPage> {
  final _fn = TextEditingController(), _ln = TextEditingController(), _num = TextEditingController();
  final _exp = TextEditingController(), _cvv = TextEditingController();
  List<Map<String, dynamic>> _cards = [];
  int? _cardId; // carte enregistrée choisie (null = nouvelle carte)
  bool _busy = false;
  String _error = '';

  @override
  void initState() {
    super.initState();
    // Cartes enregistrées (GET /wallet/cards) → payer avec customerTokenizedCardId + CVV
    WpApi.cards(widget.token).then((r) {
      if (!mounted || !r.ok) return;
      final list = WpApi.listOf(r.data).where((c) => tpInt(c['customerTokenizedCardId']) > 0).toList();
      setState(() {
        _cards = list;
        if (list.isNotEmpty) _cardId = tpInt(list.first['customerTokenizedCardId']); // 1re carte présélectionnée
      });
    });
  }

  @override
  void dispose() {
    for (final c in [_fn, _ln, _num, _exp, _cvv]) {
      c.dispose();
    }
    super.dispose();
  }

  String get _pan => _num.text.replaceAll(RegExp(r'\D'), '');
  bool get _ok {
    if (_cvv.text.length != 3) return false;
    if (_cardId != null) return true;
    return _fn.text.trim().isNotEmpty &&
        _ln.text.trim().isNotEmpty &&
        _pan.length == 16 &&
        RegExp(r'^(0[1-9]|1[0-2])/\d{2}$').hasMatch(_exp.text);
  }

  Future<void> _pay() async {
    setState(() {
      _busy = true;
      _error = '';
    });
    final body = <String, dynamic>{
      'baas_card_cvv': _cvv.text,
      'redirect_url': _baasReturn,
      if (_cardId != null) 'customerTokenizedCardId': _cardId,
      if (_cardId == null) ...{
        'baas_card_first_name': _fn.text.trim(),
        'baas_card_last_name': _ln.text.trim(),
        'baas_card_pan': _pan,
        'baas_card_expiry': _exp.text,
      },
    };
    Map<String, dynamic> data = {};
    String msg = '';
    bool ok = false;
    try {
      final url = 'https://ticketing.ma/api/customer/payment/baas/${widget.orderId}';
      final headers = {
        'Authorization': 'Bearer ${widget.token}',
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };
      apiLogReq('POST', url, headers: headers, body: body);
      final r = await http
          .post(Uri.parse(url), headers: headers, body: jsonEncode(body))
          .timeout(const Duration(seconds: 30));
      apiLogRes('POST', url, r.statusCode, r.body);
      final b = jsonDecode(r.body);
      if (b is Map) {
        ok = r.statusCode >= 200 && r.statusCode < 300 && b['success'] != false;
        data = b['data'] is Map ? Map<String, dynamic>.from(b['data']) : {};
        msg = (b['message'] ?? '').toString();
        final errs = b['errors'];
        if (!ok && errs is Map && errs.isNotEmpty) {
          final f = errs.values.first;
          msg = f is List && f.isNotEmpty ? f.first.toString() : f.toString();
        }
      }
    } on TimeoutException {
      msg = l10n.wpErrServer;
    } catch (_) {
      msg = l10n.wpErrNetwork;
    }
    if (!mounted) return;
    if (!ok) {
      setState(() {
        _busy = false;
        _error = msg.isEmpty ? l10n.tpBaasFailed : msg;
      });
      return;
    }
    // Déjà payé (rare) ?
    if (data['is_paid'] == true) {
      Navigator.pop(context, true);
      return;
    }
    final url = (data['redirect_url'] ?? '').toString();
    if (url.isNotEmpty) {
      await Navigator.push(context, MaterialPageRoute(builder: (_) => TpBaas3dsPage(url: url)));
      if (!mounted) return;
    }
    // Vérification côté serveur (quelques essais : la banque peut confirmer avec un léger délai)
    bool paid = false;
    for (var i = 0; i < 4 && !paid; i++) {
      paid = await tpOrderIsPaid(widget.token, widget.orderId);
      if (!paid) await Future.delayed(const Duration(seconds: 2));
    }
    if (!mounted) return;
    if (paid) {
      Navigator.pop(context, true);
    } else {
      setState(() {
        _busy = false;
        _error = l10n.wpPaymentCancelled;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final n = _cardId == null;
    return TpScaffold(
      body: ListView(children: [
        // Libellé de l'API (payment_methods_labels.baas_card), sinon « Carte bancaire Chari »
        TpHeader(title: TpPayConfig.cached.label('baas_card', l10n.tpBaasCard)),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            TpRecap(rows: [
              if (widget.title != null && widget.title!.isNotEmpty) TpKv(l10n.tpOrder, widget.title!),
            ], total: TpKv(l10n.wpAmountToPay, tpMad(widget.amount))),
            if (_cards.isNotEmpty) ...[
              TpSh2(l10n.wpMyCards),
              for (final c in _cards)
                WpPm(
                  icon: WpI.card,
                  title: '${c['scheme'] ?? l10n.wpCard} ${c['maskedPan'] ?? ''}',
                  sub: l10n.wpExpiresOn('${c['cardExpiryDate'] ?? '—'}'),
                  on: _cardId == tpInt(c['customerTokenizedCardId']),
                  trailing: TpRadio(_cardId == tpInt(c['customerTokenizedCardId'])),
                  onTap: () => setState(() => _cardId = tpInt(c['customerTokenizedCardId'])),
                ),
              WpPm(
                icon: WpI.plus,
                title: l10n.wpNewCard,
                sub: l10n.wpEnterAnotherCard,
                on: n,
                trailing: TpRadio(n),
                onTap: () => setState(() => _cardId = null),
              ),
              const SizedBox(height: 6),
            ],
            if (n) ...[
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(
                    child: WpField(
                        label: l10n.wpFirstName, controller: _fn, hint: l10n.wpFirstName, caps: TextCapitalization.words, onChanged: (_) => setState(() {}))),
                const SizedBox(width: 10),
                Expanded(
                    child: WpField(
                        label: l10n.wpLastName, controller: _ln, hint: l10n.wpLastName, caps: TextCapitalization.words, onChanged: (_) => setState(() {}))),
              ]),
              WpField(
                label: l10n.wpCardNumber,
                controller: _num,
                hint: '0000 0000 0000 0000',
                keyboard: TextInputType.number,
                formatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(16), _CardFmt()],
                onChanged: (_) => setState(() {}),
              ),
            ],
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              if (n)
                Expanded(
                  child: WpField(
                    label: l10n.wpExpiry,
                    controller: _exp,
                    hint: 'MM/AA',
                    keyboard: TextInputType.number,
                    formatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(4), _ExpFmt()],
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              if (n) const SizedBox(width: 10),
              Expanded(
                child: WpField(
                  label: 'CVV',
                  controller: _cvv,
                  hint: '•••',
                  obscure: true,
                  keyboard: TextInputType.number,
                  formatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(3)],
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ]),
            const SizedBox(height: 16),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Icon(Icons.lock_outline_rounded, size: 13, color: tpFaint),
              const SizedBox(width: 6),
              Flexible(child: Text(l10n.wpSecure3ds, style: tpText(size: 12, color: tpFaint))),
            ]),
            if (_error.isNotEmpty) TpAlert(_error),
          ]),
        ),
      ]),
      bottom: TpBottom(children: [
        TpCta(label: l10n.tpPayX('${tpMad(widget.amount)}'), enabled: _ok, loading: _busy, onTap: _pay),
      ]),
    );
  }
}

class _CardFmt extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue o, TextEditingValue n) {
    final d = n.text.replaceAll(' ', '');
    final b = StringBuffer();
    for (var i = 0; i < d.length; i++) {
      if (i > 0 && i % 4 == 0) b.write(' ');
      b.write(d[i]);
    }
    return TextEditingValue(text: b.toString(), selection: TextSelection.collapsed(offset: b.length));
  }
}

class _ExpFmt extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue o, TextEditingValue n) {
    final d = n.text.replaceAll('/', '');
    final t = d.length > 2 ? '${d.substring(0, 2)}/${d.substring(2)}' : d;
    return TextEditingValue(text: t, selection: TextSelection.collapsed(offset: t.length));
  }
}

/// Page 3D Secure de la banque : se ferme quand la banque renvoie vers redirect_url
class TpBaas3dsPage extends StatefulWidget {
  final String url;
  const TpBaas3dsPage({Key? key, required this.url}) : super(key: key);
  @override
  State<TpBaas3dsPage> createState() => _TpBaas3dsPageState();
}

class _TpBaas3dsPageState extends State<TpBaas3dsPage> {
  late final WebViewController _ctl;
  bool _loading = true, _closed = false;

  void _close() {
    if (_closed || !mounted) return;
    _closed = true;
    Navigator.pop(context);
  }

  bool _isReturn(String u) => u.startsWith(_baasReturn);

  @override
  void initState() {
    super.initState();
    _ctl = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(NavigationDelegate(
        onNavigationRequest: (req) {
          if (_isReturn(req.url)) {
            _close();
            return NavigationDecision.prevent;
          }
          return NavigationDecision.navigate;
        },
        onPageStarted: (u) {
          debugPrint('⇢ 3DS webview: $u');
          if (_isReturn(u)) _close();
        },
        onWebResourceError: (e) => debugPrint('⇠ 3DS webview erreur ${e.errorCode}: ${e.description} (${e.url})'),
        onPageFinished: (u) {
          if (mounted) setState(() => _loading = false);
          if (_isReturn(u)) _close();
        },
      ))
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: tpBg3,
        body: SafeArea(
          child: Column(children: [
            TpHeader(title: l10n.tpBaas3ds, onBack: _close),
            Expanded(
              child: Stack(children: [
                WebViewWidget(controller: _ctl),
                if (_loading) const Center(child: CircularProgressIndicator(color: tpBrand)),
              ]),
            ),
          ]),
        ),
      );
}
