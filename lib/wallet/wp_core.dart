// ═══════════════════════════════════════════════════════════════
// Wydad Pay — session, opérations, confirmation + PIN, succès
// ═══════════════════════════════════════════════════════════════
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'wp_api.dart';
import 'wp_ui.dart';
import '../l10n/l10n_global.dart';
import '../ticketplace/pay_config.dart';
import '../secure/secure_store.dart';

/// Contexte partagé par tous les écrans du Wallet
class WpCtx {
  final String token;
  final String? organizationId;
  Map<String, dynamic>? info; // GET /wallet
  WpCtx(this.token, {this.organizationId, this.info});

  Future<Map<String, dynamic>?> refresh() async {
    final r = await WpApi.info(token);
    info = r.ok ? r.map : null;
    return info;
  }

  bool get verified => info?['is_verified'] == true;
  bool get pinSet => info?['pin_set'] == true;
  /// Un wallet existe si le téléphone a été vérifié (OTP) ou si un PIN a été défini
  bool get hasWallet => info != null && (verified || pinSet);
  double get balance => tpNum(info?['balance']);
  String get phone => info?['phone']?.toString() ?? '';
  String get fullName => info?['full_name']?.toString() ?? '';
  String get rib => info?['rib']?.toString() ?? '';
  int get level => tpInt(info?['account_level']) > 0 ? tpInt(info?['account_level']) : 1;
  bool get levelInReview => info?['level_in_review'] != null;
  double get limit {
    final l = info?['limits'];
    final v = l is Map ? tpNum(l['current_limit']) : 0.0;
    return v > 0 ? v : 1000;
  }

  /// Plafond du solde selon le niveau (1 : 1 000 · 2 : 4 000 · 3 : 20 000 · 4 : 100 000 MAD)
  double get balanceCap => wpLevelCap(level);

  /// Montant maximal qu'on peut encore ajouter au wallet sans dépasser le plafond
  double get topupRoom {
    final r = balanceCap - balance;
    return r > 0 ? (r * 100).floorToDouble() / 100 : 0;
  }

  double get nextLimit {
    final l = info?['limits'];
    final v = l is Map ? tpNum(l['next_limit']) : 0.0;
    return v > 0 ? v : 4000;
  }
}

/// Date d'une opération : ISO (2026-11-22T01:10:00Z), « 2026-11-22 01:10:00 »,
/// « 22/11/2026 01:10 », « 22-11-2026 », timestamp…
DateTime? wpParseDate(dynamic raw) {
  if (raw == null) return null;
  if (raw is int) return DateTime.fromMillisecondsSinceEpoch(raw > 9999999999 ? raw : raw * 1000);
  final s = raw.toString().trim();
  if (s.isEmpty) return null;
  final iso = DateTime.tryParse(s);
  if (iso != null) return iso.isUtc ? iso.toLocal() : iso;
  final m = RegExp(r'^(\d{1,2})[/\-.](\d{1,2})[/\-.](\d{4})(?:[ T,à]+(\d{1,2})[:h](\d{2})(?::(\d{2}))?)?').firstMatch(s);
  if (m != null) {
    return DateTime(int.parse(m[3]!), int.parse(m[2]!), int.parse(m[1]!), int.parse(m[4] ?? '0'), int.parse(m[5] ?? '0'),
        int.parse(m[6] ?? '0'));
  }
  final n = int.tryParse(s);
  if (n != null) return DateTime.fromMillisecondsSinceEpoch(n > 9999999999 ? n : n * 1000);
  return null;
}

/// Erreur de montant (plafond, solde)
double wpLevelCap(int level) => const {1: 1000.0, 2: 4000.0, 3: 20000.0, 4: 100000.0}[level] ?? 1000.0;

String? wpAmountError(WpCtx c, String text, {bool out = false, double min = 0}) {
  if (text.trim().isEmpty) return null;
  final a = wpAmount(text);
  if (a <= 0) return l10n.wpEnterAmount;
  if (!out) {
    // Alimentation autorisée par l'organisation (is_wallet_alimentation_enabled / total_amount_left_authorised)
    final org = TpPayConfig.cached;
    if (!org.walletTopupOpen) return l10n.wpTopupClosed;
    final left = org.walletTopupLeft;
    if (left != null && a > left) return l10n.wpTopupOrgLeft(tpMad(left));
  }
  // Alimentation : solde + montant ne doit pas dépasser le plafond du niveau
  if (!out && a > c.topupRoom) {
    return c.topupRoom <= 0
        ? l10n.wpTopupCapReached('${c.level}', tpMad(c.balanceCap))
        : l10n.wpTopupOverCap(tpMad(c.topupRoom), '${c.level}', tpMad(c.balanceCap));
  }
  if (min > 0 && a < min) return l10n.wpMinAmount('${tpMad(min)}');
  if (a > c.limit) return l10n.wpLimitPerOpLevel('${tpMad(c.limit)}', '${c.level}');
  if (out && a > c.balance) return l10n.wpInsufficientBalance('${tpMad(c.balance)}');
  return null;
}

bool wpAmountOk(WpCtx c, String text, {bool out = false, double min = 0}) =>
    text.trim().isNotEmpty && wpAmount(text) > 0 && wpAmountError(c, text, out: out, min: min) == null;

/// Revient à l'accueil du Wallet (ou à l'écran d'entrée du parcours)
void wpBackToWallet(BuildContext context) {
  Navigator.of(context).popUntil((r) => (r.settings.name ?? '').startsWith('/wallet') || r.isFirst);
}

// ═══════════════════════════════════════════════════════════════
// OPÉRATIONS (GET /wallet/transactions)
// ═══════════════════════════════════════════════════════════════
class WpOp {
  final Map<String, dynamic> raw;
  final String k; // resale, tix, top, send, recv, out, cash, mob, other
  final double a; // signé
  final String title;
  final String sub;
  final DateTime? date;
  final String? status;
  WpOp(this.raw, this.k, this.a, this.title, this.sub, this.date, this.status);

  static WpOp from(Map<String, dynamic> t) {
    final type = '${t['type'] ?? t['operation_type'] ?? t['transaction_type'] ?? ''}'.toLowerCase();
    final dir = '${t['direction'] ?? t['sens'] ?? t['flow'] ?? ''}'.toLowerCase();
    final amt = tpNum(t['amount']);
    bool? credit;
    // API Chari : sens 1 = crédit (+), 2 = débit (−) — fait foi
    final sens = '${t['sens'] ?? ''}';
    if (sens == '1') credit = true;
    if (sens == '2') credit = false;
    // operationType 1 = alimentation (cash-in)
    final opType = '${t['operationType'] ?? ''}';
    if (dir.contains('credit') || dir == 'in' || dir.contains('entr')) credit = true;
    if (dir.contains('debit') || dir == 'out' || dir.contains('sort')) credit = false;
    if (credit == null && (type == 'credit' || type.startsWith('credit_'))) credit = true;
    if (credit == null && (type == 'debit' || type.startsWith('debit_'))) credit = false;
    if (amt < 0) credit = false;
    String k = 'other';
    // Libellé de l'opération (ex. « Paiement commande: #2242969 », « Transfert vers +212… »)
    final lbl = '${t['description'] ?? t['label'] ?? t['title'] ?? ''}'.toLowerCase();
    if (opType == '1') {
      k = 'top'; // recharge (carte, agence…) : libellé = nom du payeur
      credit ??= true;
    } else if ((lbl.contains('revente') || lbl.contains('ticketplace')) && credit == false) {
      k = 'tix'; // achat d'une revente Ticketplace
    } else if (lbl.contains('revente') || lbl.contains('ticketplace')) {
      k = 'resale';
      credit ??= true;
    } else if (lbl.contains('rembours')) {
      k = 'recv';
      credit ??= true;
    } else if (lbl.contains('paiement') || lbl.contains('commande') || lbl.contains('billet') || lbl.contains('achat')) {
      k = 'tix';
      credit ??= false;
    } else if (lbl.contains('transfert vers') || lbl.contains('envoi') || lbl.contains('transfer to')) {
      k = 'send';
      credit ??= false;
    } else if (lbl.contains('transfert de') || lbl.contains('reçu de') || lbl.contains('received')) {
      k = 'recv';
      credit ??= true;
    } else if (lbl.contains('retrait') || lbl.contains('cashout') || lbl.contains('virement vers')) {
      k = lbl.contains('espèce') || lbl.contains('agence') || lbl.contains('agent') ? 'cash' : 'out';
      credit ??= false;
    } else if (lbl.contains('recharge') || lbl.contains('alimentation') || lbl.contains('dépôt')) {
      k = lbl.contains('mobile') ? 'mob' : 'top';
      credit ??= !lbl.contains('mobile');
    }
    if (k != 'other') {
      // déjà déterminé par le libellé
    } else     if (type.contains('resale') || type.contains('revente') || type.contains('ticketplace')) {
      k = 'resale';
      credit ??= true;
    } else if (type.contains('ticket') || type.contains('order') || type.contains('billet') || type.contains('purchase')) {
      k = 'tix';
      credit ??= false;
    } else if (type.contains('mobile') || type.contains('topup_mobile') || type.contains('airtime')) {
      k = 'mob';
      credit ??= false;
    } else if (type.contains('cashout') || type.contains('withdraw') || type.contains('retrait') || type.contains('cash_out')) {
      k = type.contains('agency') || type.contains('agent') ? 'cash' : 'out';
      credit ??= false;
    } else if (type.contains('recharge') || type.contains('cash_in') || type.contains('cashin') || type.contains('deposit') || type.contains('topup')) {
      k = 'top';
      credit ??= true;
    } else if (type.contains('receiv') || type.contains('reçu') || type.contains('incoming')) {
      k = 'recv';
      credit ??= true;
    } else if (type.contains('transfer') || type.contains('p2p') || type.contains('send') || type.contains('envoi')) {
      credit ??= amt > 0 && !type.contains('out') && !type.contains('sent');
      k = credit ? 'recv' : 'send';
    }
    credit ??= amt >= 0;
    final a = credit ? amt.abs() : -amt.abs();
    if (k == 'other') k = credit ? 'recv' : 'send';
    // Le sens (+ / −) fait foi : l'API donne le même libellé « Transfert vers … » à l'envoyeur et au destinataire
    if (k == 'send' && credit) k = 'recv';
    if (k == 'recv' && !credit && (lbl.contains('transfert') || lbl.contains('transfer'))) k = 'send';
    final label = (t['description'] ?? t['label'] ?? t['title'] ?? '').toString();
    final isTransferLbl = lbl.contains('transfert') || lbl.contains('transfer') || lbl.contains('envoi');
    // Montant reçu (+) : « Transfert reçu » (de l'envoyeur si l'API le donne), jamais « Transfert vers … »
    String? received;
    if (credit && isTransferLbl && k == 'recv') {
      var from = '';
      for (final key in ['sender_name', 'senderName', 'sender', 'from_name', 'fromName', 'donneurOrdre', 'payerName']) {
        final v = '${t[key] ?? ''}'.trim();
        if (v.isNotEmpty && v.toUpperCase() != 'N/A' && v != 'null') {
          from = v;
          break;
        }
      }
      received = from.isEmpty ? l10n.wpTransferReceived : l10n.wpTransferReceivedFrom(from);
    }
    final title = received ??
        (label.isNotEmpty
        ? label
        : {
              'resale': l10n.wpOpResale,
              'tix': l10n.wpTickets,
              'top': l10n.wpTopup,
              'send': l10n.wpSend,
              'recv': l10n.wpReceived,
              'out': l10n.wpWithdrawToBank,
              'cash': l10n.wpCashWithdrawal,
              'mob': l10n.wpMobileTopup,
            }[k] ??
            l10n.wpOperation);
    var sub = '';
    final cin = t['cashInDetails'];
    if (cin is Map) {
      final pan = '${cin['maskedPan'] ?? ''}'.trim(), scheme = '${cin['cardScheme'] ?? ''}'.trim();
      if (pan.isNotEmpty && pan != 'null') sub = '${scheme.isNotEmpty && scheme != 'null' ? '$scheme ' : ''}$pan';
    }
    if (sub.isEmpty && (lbl.contains('revente') || lbl.contains('ticketplace'))) sub = 'Ticketplace';
    if (sub.isEmpty && '${t['method'] ?? ''}'.toLowerCase() == 'card') sub = l10n.wpCard;
    for (final key in sub.isNotEmpty ? const <String>[] : ['beneficiaryName', 'counterparty', 'recipient_name', 'sender_name', 'method', 'channel', 'payment_method']) {
      final v = '${t[key] ?? ''}'.trim();
      if (v.isNotEmpty && v.toUpperCase() != 'N/A' && v != 'null') {
        sub = v;
        break;
      }
    }
    if (sub.isEmpty) {
      sub = {
            'resale': 'Ticketplace',
            'tix': l10n.wpWacTicketing,
            'top': l10n.wpWalletTopup,
            'send': 'Wydad Pay',
            'recv': 'Wydad Pay',
            'out': l10n.wpBankTransfer,
            'cash': l10n.wpAgentCode,
            'mob': l10n.wpMobileTopup,
          }[k] ??
          'Wydad Pay';
    }
    final st = '${t['status_label'] ?? t['status'] ?? ''}'.toLowerCase();
    String? status;
    // transactionStatus Chari : 2 = effectuée, 1 = en cours, 3+ = échouée / annulée
    final ts = '${t['transactionStatus'] ?? ''}';
    if (ts == '0' || ts == '1') status = l10n.wpPending;
    if (ts.isNotEmpty && (int.tryParse(ts) ?? 2) >= 3) status = l10n.wpFailed;
    if (st.contains('pend') || st.contains('cours') || st.contains('process') || st == '0') status = l10n.wpPending;
    if (st.contains('fail') || st.contains('échou') || st.contains('reject') || st.contains('cancel')) status = l10n.wpFailed;
    return WpOp(t, k, a, title, sub, wpParseDate(t['transactionDate'] ?? t['created_at'] ?? t['date'] ?? t['transaction_date'] ?? t['createdAt'] ?? t['updated_at']), status);
  }

  IconData get icon => {
        'resale': WpI.resell,
        'tix': WpI.ticket,
        'top': WpI.plus,
        'send': WpI.send,
        'recv': WpI.wd,
        'out': WpI.bank,
        'mob': WpI.phone,
        'cash': WpI.cash,
      }[k] ??
      WpI.wallet;

  String get kindLabel => {
        'resale': l10n.wpResaleCredit,
        'tix': l10n.wpTicketPayment,
        'top': l10n.wpTopup,
        'send': l10n.wpSend,
        'recv': l10n.wpReception,
        'out': l10n.wpWithdrawal,
        'mob': l10n.wpMobileTopup,
        'cash': l10n.wpCashWithdrawal,
      }[k] ??
      l10n.wpOperation;

  String get ref => (raw['reference'] ?? raw['ref'] ?? raw['transactionId'] ?? raw['transaction_id'] ?? raw['operationId'] ?? raw['id'] ?? '').toString();

  String get dayLabel {
    final d = date;
    if (d == null) return '';
    final now = DateTime.now();
    final day = DateTime(d.year, d.month, d.day);
    final today = DateTime(now.year, now.month, now.day);
    if (day == today) return l10n.wpToday;
    if (day == today.subtract(const Duration(days: 1))) return l10n.wpYesterday;
    return DateFormat('d MMM', 'fr_FR').format(d);
  }

  String get hour => date == null ? '' : DateFormat('HH:mm').format(date!);
}

/// Nombre d'opérations demandées à l'API
const int wpOpsLimit = 50;

Future<List<WpOp>> wpLoadOps(String token) async {
  // GET /wallet/transactions : les 50 dernières opérations
  final r = await WpApi.transactions(token, limit: wpOpsLimit);
  if (!r.ok) return [];
  final all = <Map<String, dynamic>>[];
  final seen = <String>{};
  for (final t in WpApi.listOf(r.data)) {
    final id = '${t['transactionId'] ?? t['operationId'] ?? t['id'] ?? t['reference'] ?? ''}';
    if (id.isNotEmpty && !seen.add(id)) continue; // doublons
    all.add(t);
  }
  final list = all.map(WpOp.from).toList();
  list.sort((a, b) => (b.date ?? DateTime(2000)).compareTo(a.date ?? DateTime(2000)));
  return list.take(wpOpsLimit).toList();
}

/// Ligne d'opération (.row + .pr)
class WpOpRow extends StatelessWidget {
  final WpOp o;
  final VoidCallback onTap;
  const WpOpRow(this.o, {Key? key, required this.onTap}) : super(key: key);
  @override
  Widget build(BuildContext context) => WpRow(
        leading: WpTile(o.icon),
        title: o.title,
        titleSize: 14.5,
        sub: [o.sub, if (o.dayLabel.isNotEmpty) o.dayLabel, if (o.hour.isNotEmpty) o.hour].join(' · '),
        onTap: onTap,
        trailing: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text(wpSigned(o.a),
              style: tpText(size: 14, w: FontWeight.w800, color: o.a > 0 ? tpGold : Colors.white)
                  .copyWith(decoration: TextDecoration.underline, decorationColor: o.a > 0 ? tpGold : Colors.white)),
          if (o.status != null) ...[
            const SizedBox(height: 2),
            Text(o.status!, style: tpText(size: 11, color: tpMuted)),
          ],
        ]),
      );
}

// ═══════════════════════════════════════════════════════════════
// CONFIRMATION + CODE PIN (vConf)
// ═══════════════════════════════════════════════════════════════
class WpConfirmPage extends StatefulWidget {
  final WpCtx c;
  final String title;
  final String lead;
  final double amount;
  final List<TpKv> lines;
  final String? warn;
  final String cta;
  /// Exécute l'opération avec le PIN saisi
  final Future<WpRes> Function(String pin) run;
  /// Écran affiché après succès
  final Widget Function(WpRes res) done;

  const WpConfirmPage({
    Key? key,
    required this.c,
    required this.title,
    required this.lead,
    required this.amount,
    required this.lines,
    required this.cta,
    required this.run,
    required this.done,
    this.warn,
  }) : super(key: key);

  @override
  State<WpConfirmPage> createState() => _WpConfirmPageState();
}

class _WpConfirmPageState extends State<WpConfirmPage> {
  bool _busy = false;
  String _error = '';

  Future<void> _go({String? pinError}) async {
    // Envoi / retrait d'argent : empreinte, Face ID ou code du téléphone avant le PIN Wydad Pay
    // (à chaque opération, sans délai de grâce ; ignoré si le téléphone n'a aucun verrouillage).
    if (pinError == null && await DeviceAuth.available()) {
      final ok = await DeviceAuth.authenticate(title: l10n.wpAuthTitle, subtitle: l10n.wlPromptSub);
      if (!ok || !mounted) return;
    }
    final pin = await wpPinSheet(context,
        amount: widget.amount,
        error: pinError,
        onForgot: () => Navigator.push(context, MaterialPageRoute(builder: (_) => WpForgotPinPage(c: widget.c))));
    if (pin == null) return;
    setState(() {
      _busy = true;
      _error = '';
    });
    final r = await widget.run(pin);
    if (!mounted) return;
    setState(() => _busy = false);
    if (r.ok) {
      await widget.c.refresh();
      if (!mounted) return;
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => widget.done(r)));
      return;
    }
    if (r.code == 401 && !r.locked) {
      final left = r.remainingAttempts;
      _go(pinError: left != null ? l10n.wpPinWrongLeft('${left}') : l10n.wpPinWrong);
      return;
    }
    setState(() => _error = r.locked
        ? l10n.wpLockedLong
        : r.message);
  }

  @override
  Widget build(BuildContext context) {
    return TpScaffold(
      body: ListView(padding: const EdgeInsets.only(bottom: 20), children: [
        TpHeader(title: widget.title),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
          child: Column(children: [
            Text(widget.lead, style: tpText(size: 13, color: tpMuted)),
            const SizedBox(height: 10),
            Text(tpMad(widget.amount), style: tpTitleText(size: 30)),
            const SizedBox(height: 6),
            TpRecap(rows: widget.lines),
            if (widget.warn != null) WpNote(WpI.alert, widget.warn!),
            if (_error.isNotEmpty) TpAlert(_error),
          ]),
        ),
      ]),
      bottom: TpBottom(children: [
        TpCta(label: widget.cta, loading: _busy, onTap: () => _go()),
        TpHint(l10n.wpPinWillBeAsked),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// SUCCÈS (vDone)
// ═══════════════════════════════════════════════════════════════
class WpDonePage extends StatelessWidget {
  final IconData icon;
  final String title;
  final double amount;
  final bool plus;
  final String? sub;
  final List<TpKv> lines;
  final bool share; // « Partager le reçu » (pas de « Télécharger le reçu »)
  final String? shareText; // message partagé (sinon le récapitulatif)

  const WpDonePage({
    Key? key,
    this.icon = WpI.check,
    required this.title,
    required this.amount,
    this.plus = false,
    this.sub,
    required this.lines,
    this.share = false,
    this.shareText,
  }) : super(key: key);

  String get _receipt => [
        'Wydad Pay · $title',
        '${plus ? '+ ' : ''}${tpMad(amount)}',
        if (sub != null) sub!,
        for (final l in lines) '${l.k} : ${l.v}',
      ].join('\n');

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        wpBackToWallet(context);
        return false;
      },
      child: TpScaffold(
        body: ListView(children: [
          const SizedBox(height: 64),
          Center(
            child: Container(
              width: 72,
              height: 72,
              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
              child: Icon(icon, size: 34, color: tpBrand),
            ),
          ),
          const SizedBox(height: 18),
          Center(child: TpTitle(title, size: 22, align: TextAlign.center)),
          const SizedBox(height: 10),
          Center(child: Text('${plus ? '+ ' : ''}${tpMad(amount)}', style: tpTitleText(size: 30, color: plus ? tpGold : Colors.white))),
          if (sub != null && sub!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(40, 10, 40, 0),
              child: Text(sub!, textAlign: TextAlign.center, style: tpText(size: 14, color: tpMuted, h: 1.5)),
            ),
          Padding(padding: const EdgeInsets.fromLTRB(20, 20, 20, 0), child: TpRecap(rows: lines)),
        ]),
        bottom: TpBottom(children: [
          TpCta(label: l10n.wpBackToWallet, onTap: () => wpBackToWallet(context)),
          if (share)
          TextButton.icon(
            onPressed: () => Share.share(shareText ?? _receipt, subject: l10n.wpReceiptTitle),
            icon: const Icon(WpI.share, size: 16, color: Color(0xCCFFFFFF)),
            label: Text(l10n.wpShareReceipt,
                style: tpText(size: 14, w: FontWeight.w600, color: const Color(0xCCFFFFFF))),
          ),
        ]),
      ),
    );
  }
}

String wpNow() => DateFormat('dd/MM/yyyy · HH:mm').format(DateTime.now());

// ═══════════════════════════════════════════════════════════════
// CODE PIN OUBLIÉ : forgot-pin (SMS) → reset-pin
// ═══════════════════════════════════════════════════════════════
class WpForgotPinPage extends StatefulWidget {
  final WpCtx c;
  final String? phone;
  const WpForgotPinPage({Key? key, required this.c, this.phone}) : super(key: key);
  @override
  State<WpForgotPinPage> createState() => _WpForgotPinPageState();
}

class _WpForgotPinPageState extends State<WpForgotPinPage> {
  int _step = 0; // 0 envoi SMS · 1 code · 2 nouveau PIN · 3 confirmation
  final _otp = TextEditingController();
  String _pin = '', _pin1 = '';
  bool _busy = false;
  String _msg = '';

  String? get _phone => widget.phone ?? (widget.c.phone.isNotEmpty ? widget.c.phone : null);

  @override
  void initState() {
    super.initState();
    _send();
  }

  @override
  void dispose() {
    _otp.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() {
      _busy = true;
      _msg = '';
    });
    final r = await WpApi.forgotPin(widget.c.token, phone: _phone);
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (r.ok) {
        _step = 1;
      } else {
        _msg = r.message;
      }
    });
  }

  Future<void> _key(String k) async {
    setState(() {
      _msg = '';
      if (k == '⌫') {
        if (_pin.isNotEmpty) _pin = _pin.substring(0, _pin.length - 1);
      } else if (_pin.length < 4) {
        _pin += k;
      }
    });
    if (_pin.length < 4) return;
    await Future.delayed(const Duration(milliseconds: 250));
    if (_step == 2) {
      final e = wpPinWeak(_pin);
      setState(() {
        if (e != null) {
          _msg = e;
        } else {
          _pin1 = _pin;
          _step = 3;
        }
        _pin = '';
      });
      return;
    }
    if (_pin != _pin1) {
      setState(() {
        _msg = l10n.wpCodesMismatch;
        _pin = '';
        _step = 2;
      });
      return;
    }
    setState(() => _busy = true);
    final r = await WpApi.resetPin(widget.c.token, otp: _otp.text.replaceAll(RegExp(r'\D'), ''), pin: _pin, phone: _phone);
    if (!mounted) return;
    setState(() => _busy = false);
    if (r.ok) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.wpPinReset)));
      Navigator.pop(context, true);
    } else {
      setState(() {
        _msg = r.message;
        _pin = '';
        _step = 1;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_step <= 1) {
      return TpScaffold(
        body: ListView(children: [
          TpHeader(title: l10n.wpForgotPin),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Column(children: [
              TpTitle(l10n.wpSmsCode, size: 22, align: TextAlign.center),
              const SizedBox(height: 8),
              Text(
                  _phone != null
                      ? l10n.wpEnterCodeSentTo('${wpMaskPhone(_phone!)}')
                      : l10n.wpEnterSmsCode,
                  textAlign: TextAlign.center,
                  style: tpText(size: 13, color: const Color(0xCCFFFFFF))),
              const SizedBox(height: 20),
              WpOtpField(controller: _otp, onChanged: (_) => setState(() {})),
              TpCta2(label: l10n.wpResendCode, onTap: _send),
              if (_msg.isNotEmpty) TpAlert(_msg),
            ]),
          ),
        ]),
        bottom: TpBottom(children: [
          TpCta(
            label: l10n.wpContinue,
            loading: _busy,
            enabled: _otp.text.replaceAll(RegExp(r'\D'), '').length == 6,
            onTap: () => setState(() {
              _step = 2;
              _pin = '';
            }),
          ),
        ]),
      );
    }
    return WpPinScreen(
      header: l10n.wpForgotPin,
      step: _step == 2 ? l10n.wpNewCodeCaps : 'CONFIRMATION',
      title: _step == 2 ? l10n.wpNewPin : l10n.wpConfirmCode,
      sub: _step == 2 ? l10n.wpAvoidSimple : l10n.wpEnterAgain,
      filled: _pin.length,
      error: _msg,
      busy: _busy,
      onKey: _key,
    );
  }
}

/// PIN trop simple ? (4 identiques ou suite) — règle de l'API set-pin
String? wpPinWeak(String p) {
  if (RegExp(r'^(\d)\1{3}$').hasMatch(p)) return l10n.wpAvoidSame;
  if ('0123456789'.contains(p) || '9876543210'.contains(p)) return l10n.wpAvoidSequence;
  return null;
}

/// Écran plein de saisie de PIN (vPinc)
class WpPinScreen extends StatelessWidget {
  final String header;
  final String step;
  final String title;
  final String sub;
  final int filled;
  final String error;
  final bool busy;
  final ValueChanged<String> onKey;
  final VoidCallback? onBack;
  const WpPinScreen({
    Key? key,
    required this.header,
    required this.step,
    required this.title,
    required this.sub,
    required this.filled,
    required this.onKey,
    this.error = '',
    this.busy = false,
    this.onBack,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) => TpScaffold(
        body: ListView(children: [
          TpHeader(title: header, onBack: onBack),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
            child: Column(children: [
              TpLab(step),
              const SizedBox(height: 10),
              TpTitle(title, size: 22, align: TextAlign.center),
              const SizedBox(height: 8),
              Text(sub, textAlign: TextAlign.center, style: tpText(size: 13, color: const Color(0xCCFFFFFF))),
              const SizedBox(height: 34),
              busy ? const SizedBox(height: 16, child: Center(child: LinearProgressIndicator(color: Colors.white, backgroundColor: Colors.transparent))) : WpDots(filled),
              if (error.isNotEmpty) ...[
                const SizedBox(height: 14),
                Text(error, textAlign: TextAlign.center, style: tpText(size: 13, color: const Color(0xFFFFB3AC))),
              ],
              const SizedBox(height: 28),
              WpKeypad(onKey: busy ? (_) {} : onKey),
              const SizedBox(height: 50),
            ]),
          ),
        ]),
      );
}

/// Champ code SMS (.otp)
class WpOtpField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  const WpOtpField({Key? key, required this.controller, this.onChanged}) : super(key: key);
  @override
  Widget build(BuildContext context) => SizedBox(
        width: 260,
        child: TextField(
          controller: controller,
          onChanged: onChanged,
          autofocus: true,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          maxLength: 6,
          cursorColor: Colors.white,
          style: tpTitleText(size: 30).copyWith(letterSpacing: 10),
          decoration: WpField.deco('––––––').copyWith(
            hintStyle: tpTitleText(size: 30, color: const Color(0x4DFFFFFF)).copyWith(letterSpacing: 10),
          ),
        ),
      );
}

