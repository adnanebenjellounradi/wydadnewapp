// ═══════════════════════════════════════════════════════════════
// Wydad Pay — Alimenter (A1–A7), Transférer (T1–T7), Retirer (R1–R4)
// ═══════════════════════════════════════════════════════════════
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:intl/intl.dart';
import '/cmi_payment_wallet.dart';
import 'wp_api.dart';
import 'wp_ui.dart';
import 'wp_core.dart';
import '../l10n/l10n_global.dart';
import '../ticketplace/pay_config.dart';

/// Écran « choix » (A1, T1, R1)
class WpChoicePage extends StatelessWidget {
  final String title;
  final Widget sub;
  final List<WpRow> rows;
  final String? note;
  const WpChoicePage({Key? key, required this.title, required this.sub, required this.rows, this.note}) : super(key: key);
  @override
  Widget build(BuildContext context) => TpScaffold(
        body: ListView(children: [
          const TpHeader(),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 40),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              TpTitle(title),
              Padding(padding: const EdgeInsets.only(top: 8), child: sub),
              const SizedBox(height: 14),
              ...rows,
              if (note != null) WpNote(WpI.info, note!),
            ]),
          ),
        ]),
      );
}

// ═══════════════════════════════════════════════════════════════
// ALIMENTER
// ═══════════════════════════════════════════════════════════════
class WpTopupPage extends StatelessWidget {
  final WpCtx c;
  const WpTopupPage({Key? key, required this.c}) : super(key: key);
  @override
  Widget build(BuildContext context) => WpChoicePage(
        title: l10n.wpTopUp,
        sub: Text(l10n.wpHowTopup, style: tpText(size: 13, color: const Color(0xCCFFFFFF))),
        rows: [
          WpRow(
              leading: const WpTile(WpI.card),
              title: l10n.wpBankCard,
              sub: l10n.wpInstantCards,
              onTap: () => _wpTopupGuard(context, () => Navigator.push(context, MaterialPageRoute(builder: (_) => WpTopupCardPage(c: c))))),
          WpRow(
              leading: const WpTile(WpI.bank),
              title: l10n.wpBankTransfer,
              sub: l10n.wpFromYourBank,
              onTap: () => _wpTopupGuard(context, () => Navigator.push(context, MaterialPageRoute(builder: (_) => WpTopupRibPage(c: c))))),
          WpRow(
              leading: const WpTile(WpI.cash),
              title: l10n.wpCashAtAgency,
              sub: 'Chaabi Cash, Damane Cash, Tashilat',
              onTap: () => _wpTopupGuard(context, () => Navigator.push(context, MaterialPageRoute(builder: (_) => WpTopupCashPage(c: c))))),
        ],
        note: TpPayConfig.cached.walletTopupOpen
            ? l10n.wpLimitAtLevel('${tpMad(c.limit)}', '${c.level}')
            : l10n.wpTopupClosed,
      );
}

/// Alimentation fermée par l'organisation (is_wallet_alimentation_enabled / total_amount_left_authorised = 0)
Future<void> _wpTopupGuard(BuildContext context, VoidCallback go) async {
  await TpPayConfig.load();
  if (!context.mounted) return;
  if (!TpPayConfig.cached.walletTopupOpen) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.wpTopupClosed), behavior: SnackBarBehavior.floating));
    return;
  }
  go();
}

/// Bloc « montant » réutilisable avec état
mixin WpAmountState<T extends StatefulWidget> on State<T> {
  final amt = TextEditingController();
  WpCtx get ctx;
  bool get outgoing => false;
  double get minAmount => 10;

  String? get amtError => wpAmountError(ctx, amt.text, out: outgoing, min: minAmount);
  bool get amtOk => wpAmountOk(ctx, amt.text, out: outgoing, min: minAmount);
  double get amtValue => wpAmount(amt.text);

  @override
  void initState() {
    super.initState();
    // Alimentation : réglages de l'organisation à jour (montant encore autorisé)
    if (!outgoing) {
      TpPayConfig.load().then((_) {
        if (mounted) setState(() {});
      });
    }
  }

  /// Montant max d'alimentation : plafond du niveau et reste autorisé par l'organisation
  double get topupMax {
    final left = TpPayConfig.cached.walletTopupLeft;
    final room = ctx.topupRoom;
    return left == null ? room : (left < room ? left : room);
  }

  String get amtHelper => outgoing
      ? l10n.wpAvailableBalanceX('${tpMad(ctx.balance)}')
      : !TpPayConfig.cached.walletTopupOpen
          ? l10n.wpTopupClosed
          : (TpPayConfig.cached.walletTopupLeft != null && TpPayConfig.cached.walletTopupLeft! < ctx.topupRoom)
              ? l10n.wpTopupOrgLeft(tpMad(TpPayConfig.cached.walletTopupLeft!))
              : ctx.topupRoom <= 0
          ? l10n.wpTopupCapReached('${ctx.level}', tpMad(ctx.balanceCap))
          : l10n.wpTopupRoomHelper(tpMad(ctx.topupRoom), '${ctx.level}', tpMad(ctx.balanceCap));

  Widget amountBlock(String label, {List<String> chips = const ['50', '100', '200', '500']}) => WpAmountBlock(
        label: label,
        controller: amt,
        error: amtError,
        helper: amtHelper,
        chips: chips,
        // Alimentation : montants qui feraient dépasser le plafond grisés
        chipDisabled: outgoing ? null : (v) => wpAmount(v) > topupMax,
        onChanged: (_) => setState(() {}),
        onChip: (v) => setState(() {
          amt.text = v == 'Tout' ? ctx.balance.toStringAsFixed(2).replaceAll('.', ',').replaceAll(',00', '') : v;
        }),
      );

  @override
  void dispose() {
    amt.dispose();
    super.dispose();
  }
}

// ─── A2 — Par carte · montant ───
class WpTopupCardPage extends StatefulWidget {
  final WpCtx c;
  const WpTopupCardPage({Key? key, required this.c}) : super(key: key);
  @override
  State<WpTopupCardPage> createState() => _WpTopupCardPageState();
}

class _WpTopupCardPageState extends State<WpTopupCardPage> with WpAmountState {
  @override
  WpCtx get ctx => widget.c;

  @override
  void initState() {
    super.initState();
    // 200 par défaut, sauf si ça dépasse ce qu'il reste avant le plafond
    amt.text = topupMax >= 200 ? '200' : '';
  }

  @override
  Widget build(BuildContext context) => TpScaffold(
        body: ListView(children: [
          TpHeader(title: l10n.wpByCard),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              amountBlock(l10n.wpAmountToTopup),
              TpSh2(l10n.wpPayWith),
              WpPm(icon: WpI.card, title: l10n.wpBankCard, sub: l10n.wpCards3ds),
              TpInfo(l10n.wpCardNextStep, icon: WpI.lock),
            ]),
          ),
        ]),
        bottom: TpBottom(children: [
          TpCta(
            label: l10n.wpContinue,
            enabled: amtOk,
            onTap: () => Navigator.push(
                context, MaterialPageRoute(builder: (_) => WpTopupCardEntryPage(c: widget.c, amount: amtValue))),
          ),
        ]),
      );
}

// ─── A3 — Par carte · saisie ; A4 — 3D Secure (page de la banque) ───
class WpTopupCardEntryPage extends StatefulWidget {
  final WpCtx c;
  final double amount;
  const WpTopupCardEntryPage({Key? key, required this.c, required this.amount}) : super(key: key);
  @override
  State<WpTopupCardEntryPage> createState() => _WpTopupCardEntryPageState();
}

class _WpTopupCardEntryPageState extends State<WpTopupCardEntryPage> {
  final _fn = TextEditingController(), _ln = TextEditingController(), _num = TextEditingController();
  final _exp = TextEditingController(), _cvv = TextEditingController();
  List<Map<String, dynamic>> _cards = [];
  int? _cardId; // carte enregistrée choisie (null = nouvelle carte)
  bool _busy = false;
  String _error = '';
  double? _fees;

  @override
  void initState() {
    super.initState();
    // Cartes enregistrées retirées : recharge toujours avec une carte saisie
    WpApi.rechargePreview(widget.c.token, widget.amount).then((r) {
      if (!mounted || !r.ok) return;
      final f = r.map['fees'];
      if (f != null) setState(() => _fees = tpNum(f));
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
    final before = widget.c.balance;
    final r = await WpApi.rechargeCard(
      widget.c.token,
      amount: widget.amount,
      cardId: _cardId,
      cvv: _cvv.text,
      firstName: _fn.text.trim(),
      lastName: _ln.text.trim(),
      pan: _pan,
      expiry: _exp.text,
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (!r.ok) {
      setState(() => _error = r.message);
      return;
    }
    final url = r.map['redirect_url']?.toString() ?? '';
    final ref = r.map['reference']?.toString() ?? '';
    bool? res = true;
    if (url.isNotEmpty) {
      res = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
          builder: (_) => CMIPaymentWebViewWallet(
            amount: widget.amount,
            token: widget.c.token,
            rechargeId: tpInt(r.map['recharge_id']),
            reference: ref,
            redirectUrl: url,
          ),
        ),
      );
    }
    await widget.c.refresh();
    if (!mounted) return;
    final credited = res == true || widget.c.balance > before + 0.001;
    if (!credited) {
      setState(() => _error = l10n.wpPaymentCancelled);
      return;
    }
    final card = _cardId != null
        ? (_cards.firstWhere((c) => tpInt(c['customerTokenizedCardId']) == _cardId, orElse: () => {})['maskedPan'] ?? l10n.wpCard)
        : l10n.wpCardEnding('${_pan.substring(12)}');
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => WpDonePage(
          title: l10n.wpTopupDone,
          amount: widget.amount,
          plus: true,
          sub: l10n.wpNewBalanceX('${tpMad(widget.c.balance)}'),
          lines: [
            TpKv(l10n.wpDate, wpNow()),
            TpKv(l10n.wpMethod, '$card'),
            if (ref.isNotEmpty) TpKv(l10n.wpReference, ref),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final n = _cardId == null;
    return TpScaffold(
      body: ListView(children: [
        TpHeader(title: l10n.wpBankCard),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            TpRecap(rows: [
              if (_fees != null && _fees! > 0) TpKv(l10n.wpFees, tpMad(_fees!)),
            ], total: TpKv(l10n.wpTotalToTopup, tpMad(widget.amount + (_fees ?? 0)))),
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
            ],
            if (n) ...[
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: WpField(label: l10n.wpFirstName, controller: _fn, hint: l10n.wpFirstName, caps: TextCapitalization.words, onChanged: (_) => setState(() {}))),
                const SizedBox(width: 10),
                Expanded(child: WpField(label: l10n.wpLastName, controller: _ln, hint: l10n.wpLastName, caps: TextCapitalization.words, onChanged: (_) => setState(() {}))),
              ]),
              WpField(
                label: l10n.wpCardNumber,
                controller: _num,
                hint: '0000 0000 0000 0000',
                keyboard: TextInputType.number,
                formatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(16), _CardFormatter()],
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
                    formatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(4), _ExpFormatter()],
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
              const Icon(WpI.lock, size: 13, color: tpFaint),
              const SizedBox(width: 6),
              Flexible(child: Text(l10n.wpSecure3ds, style: tpText(size: 12, color: tpFaint))),
            ]),
            if (_error.isNotEmpty) TpAlert(_error),
          ]),
        ),
      ]),
      bottom: TpBottom(children: [
        TpCta(label: l10n.wpConfirmTopup, enabled: _ok, loading: _busy, onTap: _pay),
        TpCta2(label: l10n.wpEditAmount, onTap: () => Navigator.pop(context)),
      ]),
    );
  }
}

class _CardFormatter extends TextInputFormatter {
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

class _ExpFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue o, TextEditingValue n) {
    final d = n.text.replaceAll('/', '');
    final t = d.length > 2 ? '${d.substring(0, 2)}/${d.substring(2)}' : d;
    return TextEditingValue(text: t, selection: TextSelection.collapsed(offset: t.length));
  }
}

// ─── A5 — Par virement (RIB du wallet) ───
class WpTopupRibPage extends StatefulWidget {
  final WpCtx c;
  const WpTopupRibPage({Key? key, required this.c}) : super(key: key);
  @override
  State<WpTopupRibPage> createState() => _WpTopupRibPageState();
}

class _WpTopupRibPageState extends State<WpTopupRibPage> {
  String _rib = '';
  String _bank = l10n.wpPartnerInstitution;

  @override
  void initState() {
    super.initState();
    _rib = widget.c.rib;
    WpApi.rib(widget.c.token).then((r) {
      if (!mounted || !r.ok) return;
      setState(() {
        _rib = (r.map['rib'] ?? _rib).toString();
        _bank = (r.map['bank_name'] ?? r.map['bank'] ?? _bank).toString();
      });
    });
  }

  @override
  Widget build(BuildContext context) => TpScaffold(
        body: ListView(children: [
          TpHeader(title: l10n.wpByBankTransfer),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l10n.wpRibTopupText,
                  style: tpText(size: 13, color: const Color(0xCCFFFFFF), h: 1.45)),
              WpRibCard(c: widget.c, rib: _rib, bank: _bank),
              WpPerks([
                [WpI.clock, l10n.wpDelayByBank],
                [WpI.user, l10n.wpTransferOwnName],
                [WpI.bolt, l10n.wpNotifiedCredited],
              ], gap: 12),
            ]),
          ),
        ]),
      );
}

class WpRibCard extends StatelessWidget {
  final WpCtx c;
  final String rib;
  final String? bank;
  const WpRibCard({Key? key, required this.c, required this.rib, this.bank})
      : super(key: key);
  @override
  Widget build(BuildContext context) => WpCopyCard(
        label: l10n.wpMyWalletRibCaps,
        value: rib.isEmpty ? l10n.wpRibPending : wpPrettyRib(rib),
        sub: '${c.fullName.isNotEmpty ? '${c.fullName} · ' : ''}${bank ?? l10n.wpPartnerInstitution}',
        onCopy: () => wpCopy(context, rib.replaceAll(' ', ''), l10n.wpRibCopied),
        onShare: () => Share.share(l10n.wpRibShare('${c.fullName}', '${wpPrettyRib(rib)}')),
      );
}

// ─── A6 — Espèces en agence ; A7 — Référence ───
class WpTopupCashPage extends StatefulWidget {
  final WpCtx c;
  const WpTopupCashPage({Key? key, required this.c}) : super(key: key);
  @override
  State<WpTopupCashPage> createState() => _WpTopupCashPageState();
}

class _WpTopupCashPageState extends State<WpTopupCashPage> with WpAmountState {
  @override
  WpCtx get ctx => widget.c;
  bool _busy = false;
  String _error = '';

  @override
  void initState() {
    super.initState();
    amt.text = topupMax >= 200 ? '200' : '';
  }

  Future<void> _go() async {
    setState(() {
      _busy = true;
      _error = '';
    });
    final r = await WpApi.rechargeAgency(widget.c.token, amtValue);
    if (!mounted) return;
    setState(() => _busy = false);
    if (!r.ok) {
      setState(() => _error = r.message);
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => WpCodePage(
          header: l10n.wpCashAtAgency,
          // Référence Chari (comme le site HC2I) : libellé, copie et partage
          label: l10n.wpChariRefCaps,
          copiedToast: l10n.wpChariRefCopied,
          code: WpApi.refOf(r.data),
          text: l10n.wpShowRefPay,
          amount: amtValue,
          textEnd: l10n.wpInCash,
          lines: [
            TpKv(l10n.wpValidUntil, _expiry(r.map)),
            TpKv(l10n.wpAcceptedAgencies, 'Chaabi Cash, Damane Cash, Tashilat'),
          ],
          total: TpKv(l10n.wpAmountToPay, tpMad(amtValue)),
          note: l10n.wpCreditedOnAgencyPay,
          share: true,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => TpScaffold(
        body: ListView(children: [
          TpHeader(title: l10n.wpCashAtAgency),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(children: [
              amountBlock(l10n.wpAmountToDeposit),
              TpInfo('', icon: WpI.cash, rich: _AgencyText(l10n.wpDepositAtAgency, l10n.wpWithRefYouGet)),
              if (_error.isNotEmpty) TpAlert(_error),
            ]),
          ),
        ]),
        bottom: TpBottom(children: [
          TpCta(label: l10n.wpGetMyReference, enabled: amtOk, loading: _busy, onTap: _go),
        ]),
      );
}

String _expiry(Map m) {
  final d = tpParseDate(m['expires_at'] ?? m['expiration_date'] ?? m['expiry_date'] ?? m['valid_until']);
  final e = d ?? DateTime.now().add(const Duration(hours: 24));
  return '${e.day.toString().padLeft(2, '0')}/${e.month.toString().padLeft(2, '0')}/${e.year} · ${e.hour.toString().padLeft(2, '0')}:${e.minute.toString().padLeft(2, '0')}';
}

class _AgencyText extends StatelessWidget {
  final String a, b;
  const _AgencyText(this.a, this.b);
  @override
  Widget build(BuildContext context) => Text.rich(
        TextSpan(children: [
          TextSpan(text: a),
          TextSpan(text: 'Chaabi Cash', style: tpText(size: 12.5, w: FontWeight.w800)),
          const TextSpan(text: ', '),
          TextSpan(text: 'Damane Cash', style: tpText(size: 12.5, w: FontWeight.w800)),
          TextSpan(text: l10n.wpOr),
          TextSpan(text: 'Tashilat', style: tpText(size: 12.5, w: FontWeight.w800)),
          TextSpan(text: b),
        ]),
        style: tpText(size: 12.5, color: const Color(0xC7FFFFFF), h: 1.45),
      );
}

/// Écran « code » (A7 référence de dépôt · R4 code de retrait)
class WpCodePage extends StatelessWidget {
  final String header, label, code, text, textEnd, note;
  final double amount;
  final List<TpKv> lines;
  final TpKv total;
  final bool share;
  /// Toast après « Copier » (défaut : « Référence copiée »)
  final String? copiedToast;
  /// Libellé du texte copié / partagé (défaut : [label])
  final String? shareLabel;
  const WpCodePage({
    Key? key,
    required this.header,
    required this.label,
    required this.code,
    required this.text,
    required this.amount,
    required this.textEnd,
    required this.lines,
    required this.total,
    required this.note,
    this.share = false,
    this.copiedToast,
    this.shareLabel,
  }) : super(key: key);

  /// Texte copié / partagé : « RÉFÉRENCE CHARI : 9352781585 (50,00 MAD) »
  String get _shareText => '${shareLabel ?? label} : $code (${tpMad(amount)})';

  @override
  Widget build(BuildContext context) => WillPopScope(
        onWillPop: () async {
          wpBackToWallet(context);
          return false;
        },
        child: TpScaffold(
          body: ListView(children: [
            TpHeader(title: header, onBack: () => wpBackToWallet(context)),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 20),
              child: Column(children: [
                TpLab(label),
                const SizedBox(height: 10),
                GestureDetector(
                  // appui / appui long : copie le message complet, pas seulement les chiffres
                  onTap: code.isNotEmpty ? () => wpCopy(context, _shareText, copiedToast ?? l10n.wpRefCopied) : null,
                  onLongPress: code.isNotEmpty ? () => wpCopy(context, _shareText, copiedToast ?? l10n.wpRefCopied) : null,
                  child: Text(code.isEmpty ? '—' : code,
                      textAlign: TextAlign.center, style: tpTitleText(size: 30).copyWith(letterSpacing: 2)),
                ),
                const SizedBox(height: 10),
                Text.rich(
                  TextSpan(children: [
                    TextSpan(text: text),
                    TextSpan(text: tpMad(amount), style: tpText(w: FontWeight.w800)),
                    TextSpan(text: textEnd),
                  ]),
                  textAlign: TextAlign.center,
                  style: tpText(size: 14, color: tpMuted, h: 1.5),
                ),
                if (share && code.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    WpObtn(icon: WpI.copy, label: l10n.wpCopy, onTap: () => wpCopy(context, _shareText, copiedToast ?? l10n.wpRefCopied)),
                    const SizedBox(width: 8),
                    WpObtn(icon: WpI.share, label: l10n.wpShare, onTap: () => Share.share(_shareText)),
                  ]),
                ],
                const SizedBox(height: 18),
                TpRecap(rows: lines, total: total),
                WpNote(WpI.info, note),
              ]),
            ),
          ]),
          bottom: TpBottom(children: [
            TpCta(label: l10n.wpBackToWallet, onTap: () => wpBackToWallet(context)),
          ]),
        ),
      );
}

// ═══════════════════════════════════════════════════════════════
// TRANSFÉRER
// ═══════════════════════════════════════════════════════════════
class WpSendPage extends StatelessWidget {
  final WpCtx c;
  const WpSendPage({Key? key, required this.c}) : super(key: key);
  @override
  Widget build(BuildContext context) => WpChoicePage(
        title: l10n.wpTransferVerb,
        sub: Text(l10n.wpWhoSendMoney, style: tpText(size: 13, color: const Color(0xCCFFFFFF))),
        rows: [
          WpRow(
              leading: const WpTile(WpI.phone),
              title: l10n.wpByPhone,
              sub: l10n.wpInstantToWallet,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => WpSendPhonePage(c: c)))),
          WpRow(
              leading: const WpTile(WpI.bank),
              title: l10n.wpByRib,
              sub: l10n.wpTransferToBankAccount,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => WpRibTransferPage(c: c)))),
        ],
      );
}

// ─── T2 — Destinataire ───
class WpSendPhonePage extends StatefulWidget {
  final WpCtx c;
  const WpSendPhonePage({Key? key, required this.c}) : super(key: key);
  @override
  State<WpSendPhonePage> createState() => _WpSendPhonePageState();
}

class _WpSendPhonePageState extends State<WpSendPhonePage> {
  final _ph = TextEditingController();
  List<Map<String, dynamic>> _recents = [];

  @override
  void initState() {
    super.initState();
    WpApi.beneficiaries(widget.c.token).then((r) {
      if (!mounted || !r.ok) return;
      setState(() => _recents = WpApi.listOf(r.data)
          .where((b) => (b['recipient_phone'] ?? b['phone'] ?? '').toString().isNotEmpty)
          .toList());
    });
  }

  @override
  void dispose() {
    _ph.dispose();
    super.dispose();
  }

  void _pick(String name, String phone) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => WpSendAmountPage(c: widget.c, name: name, phone: wpPhone(phone))));
  }

  @override
  Widget build(BuildContext context) => TpScaffold(
        body: ListView(children: [
          TpHeader(title: l10n.wpSendCredit),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              TpTitle(l10n.wpSendToWhom, size: 20),
              TpSub(l10n.wpRecipientActive),
              WpTelField(controller: _ph, onChanged: (_) => setState(() {})),
              if (_recents.isNotEmpty) ...[
                TpSh2(l10n.wpRecent),
                for (final b in _recents)
                  WpRow(
                    leading: WpAvatar(wpInitials('${b['name'] ?? ''}')),
                    title: '${b['name'] ?? l10n.wpRecipient}',
                    sub: wpMaskPhone('${b['recipient_phone'] ?? b['phone']}'),
                    onTap: () => _pick('${b['name'] ?? ''}', '${b['recipient_phone'] ?? b['phone']}'),
                  ),
              ],
            ]),
          ),
        ]),
        bottom: TpBottom(children: [
          TpCta(label: l10n.wpContinue, enabled: wpPhoneOk(_ph.text), onTap: () => _pick('', _ph.text)),
        ]),
      );
}

// ─── T3 — Montant + message ; T4 confirmation + PIN ; T5 crédit envoyé ───
class WpSendAmountPage extends StatefulWidget {
  final WpCtx c;
  final String name;
  final String phone;
  const WpSendAmountPage({Key? key, required this.c, required this.name, required this.phone}) : super(key: key);
  @override
  State<WpSendAmountPage> createState() => _WpSendAmountPageState();
}

class _WpSendAmountPageState extends State<WpSendAmountPage> with WpAmountState {
  @override
  WpCtx get ctx => widget.c;
  @override
  bool get outgoing => true;
  @override
  double get minAmount => 1;
  final _msg = TextEditingController();
  bool _busy = false;
  String _error = '';

  @override
  void dispose() {
    _msg.dispose();
    super.dispose();
  }

  Future<void> _next() async {
    setState(() {
      _busy = true;
      _error = '';
    });
    final a = amtValue;
    final p = await WpApi.transferPreview(widget.c.token, phone: widget.phone, amount: a);
    if (!mounted) return;
    setState(() => _busy = false);
    if (!p.ok) {
      setState(() => _error = p.message);
      return;
    }
    final m = p.map;
    final name = (m['recipient_name'] ?? m['full_name'] ?? m['name'] ?? widget.name).toString();
    final fees = tpNum(m['fees'] ?? m['fee']);
    final note = _msg.text.trim();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => WpConfirmPage(
          c: widget.c,
          title: l10n.wpConfirmSend,
          lead: l10n.wpYouSend,
          amount: a,
          cta: l10n.wpConfirmSend,
          warn: l10n.wpSendWarn,
          lines: [
            TpKv(l10n.wpRecipient, name.isNotEmpty ? name : 'Wydad Pay'),
            TpKv(l10n.wpPhone, wpMaskPhone(widget.phone)),
            TpKv(l10n.wpMessage, note.isEmpty ? '—' : note),
            TpKv(l10n.wpFees, fees > 0 ? tpMad(fees) : l10n.wpFree),
            TpKv(l10n.wpBalanceAfterSend, tpMad(widget.c.balance - a - fees)),
          ],
          run: (pin) => WpApi.transfer(widget.c.token, phone: widget.phone, amount: a, pin: pin, note: note),
          done: (r) => WpDonePage(
            icon: WpI.send,
            title: l10n.wpCreditSent,
            amount: a,
            sub: 'à ${name.isNotEmpty ? name : wpMaskPhone(widget.phone)}',
            share: true,
            shareText: l10n.wpTransferShareMsg(
              tpMad(a),
              DateFormat('dd/MM/yyyy').format(DateTime.now()),
              DateFormat('HH:mm').format(DateTime.now()),
              [
                if (widget.c.fullName.isNotEmpty) widget.c.fullName,
                if (widget.c.phone.isNotEmpty) '(${wpPrettyPhone(widget.c.phone)})',
              ].join(' '),
            ),
            lines: [
              TpKv(l10n.wpDate, wpNow()),
              TpKv(l10n.wpPhone, wpMaskPhone(widget.phone)),
              TpKv(l10n.wpNewBalance, tpMad(widget.c.balance)),
              if (WpApi.refOf(r.data).isNotEmpty) TpKv(l10n.wpReference, WpApi.refOf(r.data)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => TpScaffold(
        body: ListView(children: [
          TpHeader(title: l10n.wpSendCredit),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                WpAvatar(widget.name.isNotEmpty ? wpInitials(widget.name) : '+', big: true),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(widget.name.isNotEmpty ? widget.name : l10n.wpNewRecipient, style: tpText(size: 16, w: FontWeight.w800)),
                    const SizedBox(height: 2),
                    Row(children: [
                      const Icon(WpI.check, size: 13, color: tpMuted),
                      const SizedBox(width: 5),
                      Text('Wydad Pay · ${wpMaskPhone(widget.phone)}', style: tpText(size: 12, color: tpMuted)),
                    ]),
                  ]),
                ),
              ]),
              amountBlock(l10n.wpAmountToSend),
              WpField(label: l10n.wpMessageOptional, controller: _msg, hint: l10n.wpMessageHint, maxLength: 60),
              if (_error.isNotEmpty) TpAlert(_error),
            ]),
          ),
        ]),
        bottom: TpBottom(children: [
          TpCta(label: l10n.wpContinue, enabled: amtOk, loading: _busy, onTap: _next),
        ]),
      );
}

// ─── T6 — Par RIB ; T7 confirmation du virement ───
class WpRibTransferPage extends StatefulWidget {
  final WpCtx c;
  const WpRibTransferPage({Key? key, required this.c}) : super(key: key);
  @override
  State<WpRibTransferPage> createState() => _WpRibTransferPageState();
}

class _WpRibTransferPageState extends State<WpRibTransferPage> with WpAmountState {
  @override
  WpCtx get ctx => widget.c;
  @override
  bool get outgoing => true;
  final _name = TextEditingController(), _rib = TextEditingController();
  bool _busy = false;
  String _error = '';

  @override
  void dispose() {
    _name.dispose();
    _rib.dispose();
    super.dispose();
  }

  String get _ribDigits => _rib.text.replaceAll(RegExp(r'\D'), '');
  bool get _ok => _ribDigits.length == 24 && _name.text.trim().length > 2 && amtOk;

  Future<void> _next() async {
    setState(() {
      _busy = true;
      _error = '';
    });
    final a = amtValue, rib = _ribDigits, name = _name.text.trim();
    final p = await WpApi.cashoutPreview(widget.c.token, amount: a, rib: rib, name: name);
    if (!mounted) return;
    setState(() => _busy = false);
    if (!p.ok) {
      setState(() => _error = p.message);
      return;
    }
    final fees = tpNum(p.map['fees'] ?? p.map['fee']);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => WpConfirmPage(
          c: widget.c,
          title: l10n.wpConfirmTransfer,
          lead: l10n.wpYouTransfer,
          amount: a,
          cta: l10n.wpConfirmTransfer,
          warn: l10n.wpTransferWarn,
          lines: [
            TpKv(l10n.wpBeneficiary, name),
            TpKv('RIB', '•••• •••• ${rib.substring(22)}'),
            TpKv(l10n.wpEstimatedReceipt, l10n.wpDependsOnBank),
            if (fees > 0) TpKv(l10n.wpFees, tpMad(fees)),
            TpKv(l10n.wpBalanceAfterTransfer, tpMad(widget.c.balance - a - fees)),
          ],
          run: (pin) => WpApi.cashout(widget.c.token, amount: a, rib: rib, name: name, pin: pin),
          done: (r) => WpDonePage(
            icon: WpI.bank,
            title: l10n.wpTransferSent,
            amount: a,
            sub: 'à $name',
            lines: [
              TpKv(l10n.wpStatus, l10n.wpProcessing),
              TpKv(l10n.wpDate, wpNow()),
              TpKv(l10n.wpNewBalance, tpMad(widget.c.balance)),
              if (WpApi.refOf(r.data).isNotEmpty) TpKv(l10n.wpReference, WpApi.refOf(r.data)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final n = _ribDigits.length;
    return TpScaffold(
      body: ListView(children: [
        TpHeader(title: l10n.wpRibTransferTitle),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            WpField(label: l10n.wpBeneficiaryName, controller: _name, hint: l10n.wpFullNameHint, caps: TextCapitalization.words, onChanged: (_) => setState(() {})),
            WpField(
              label: l10n.wpRib24,
              controller: _rib,
              hint: '000 000 0000000000000000 00',
              keyboard: TextInputType.number,
              formatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9 ]')), LengthLimitingTextInputFormatter(30)],
              onChanged: (_) => setState(() {}),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(n > 0 && n != 24 ? l10n.wpDigitsOf24('${n}') : l10n.wpEnter24Digits,
                  style: tpText(size: 12, color: n > 0 && n != 24 ? const Color(0xFFFFB3AC) : tpMuted)),
            ),
            const SizedBox(height: 10),
            amountBlock(l10n.wpAmountToTransfer, chips: const ['100', '200', '500', '1000']),
            if (_error.isNotEmpty) TpAlert(_error),
          ]),
        ),
      ]),
      bottom: TpBottom(children: [
        TpCta(label: l10n.wpReviewTransfer, enabled: _ok, loading: _busy, onTap: _next),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// RETIRER
// ═══════════════════════════════════════════════════════════════
class WpWithdrawPage extends StatelessWidget {
  final WpCtx c;
  const WpWithdrawPage({Key? key, required this.c}) : super(key: key);
  @override
  Widget build(BuildContext context) => WpChoicePage(
        title: l10n.wpWithdrawVerb,
        sub: Text.rich(
          TextSpan(children: [
            TextSpan(text: l10n.wpAvailableBalanceColon),
            TextSpan(
                text: tpMad(c.balance),
                style: tpText(size: 13, w: FontWeight.w800).copyWith(decoration: TextDecoration.underline, decorationColor: Colors.white)),
          ]),
          style: tpText(size: 13, color: const Color(0xCCFFFFFF)),
        ),
        rows: [
          WpRow(
              leading: const WpTile(WpI.bank),
              title: l10n.wpToMyBankAccount,
              sub: l10n.wpTransferToOwnAccount,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => WpWithdrawBankPage(c: c)))),
          WpRow(
              leading: const WpTile(WpI.cash),
              title: l10n.wpCashAtAgent,
              sub: 'Chaabi Cash, Damane Cash, Tashilat',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => WpWithdrawCashPage(c: c)))),
        ],
      );
}

// ─── R2 — Vers mon compte bancaire ───
class WpWithdrawBankPage extends StatefulWidget {
  final WpCtx c;
  const WpWithdrawBankPage({Key? key, required this.c}) : super(key: key);
  @override
  State<WpWithdrawBankPage> createState() => _WpWithdrawBankPageState();
}

class _WpWithdrawBankPageState extends State<WpWithdrawBankPage> with WpAmountState {
  @override
  WpCtx get ctx => widget.c;
  @override
  bool get outgoing => true;
  List<Map<String, dynamic>> _accounts = [];
  int _sel = 0;
  bool _loading = true, _busy = false;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final r = await WpApi.beneficiaries(widget.c.token);
    if (!mounted) return;
    setState(() {
      _loading = false;
      _accounts = r.ok
          ? WpApi.listOf(r.data).where((b) => (b['rib'] ?? '').toString().replaceAll(RegExp(r'\D'), '').length == 24).toList()
          : [];
    });
  }

  Future<void> _addAccount() async {
    final name = TextEditingController(text: widget.c.fullName);
    final rib = TextEditingController();
    final ok = await showTpSheet<bool>(context, builder: (ctx) {
      return StatefulBuilder(builder: (ctx, setS) {
        final d = rib.text.replaceAll(RegExp(r'\D'), '');
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
          TpTitle(l10n.wpAddOwnAccount, size: 18),
          WpField(label: l10n.wpAccountHolder, controller: name, hint: l10n.wpFullNameHint, onChanged: (_) => setS(() {})),
          WpField(
            label: l10n.wpRib24,
            controller: rib,
            hint: '000 000 0000000000000000 00',
            keyboard: TextInputType.number,
            formatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9 ]')), LengthLimitingTextInputFormatter(30)],
            onChanged: (_) => setS(() {}),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(l10n.wpDigitsOf24b('${d.length}'), style: tpText(size: 12, color: tpMuted)),
          ),
          const SizedBox(height: 16),
          TpCta(
            label: l10n.wpSaveAccount,
            enabled: d.length == 24 && name.text.trim().length > 2,
            onTap: () => Navigator.pop(ctx, true),
          ),
        ]);
      });
    });
    if (ok != true) return;
    final r = await WpApi.addBeneficiary(widget.c.token, name: name.text.trim(), rib: rib.text.replaceAll(RegExp(r'\D'), ''));
    if (!mounted) return;
    if (!r.ok) {
      setState(() => _error = r.message);
      return;
    }
    await _load();
    setState(() => _sel = _accounts.length - 1);
  }

  Future<void> _next() async {
    final acc = _accounts[_sel];
    final rib = acc['rib'].toString().replaceAll(RegExp(r'\D'), '');
    final name = (acc['name'] ?? widget.c.fullName).toString();
    final a = amtValue;
    setState(() {
      _busy = true;
      _error = '';
    });
    final p = await WpApi.cashoutPreview(widget.c.token, amount: a, rib: rib, name: name);
    if (!mounted) return;
    setState(() => _busy = false);
    if (!p.ok) {
      setState(() => _error = p.message);
      return;
    }
    final fees = tpNum(p.map['fees'] ?? p.map['fee']);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => WpConfirmPage(
          c: widget.c,
          title: l10n.wpConfirmWithdraw,
          lead: l10n.wpYouWithdraw,
          amount: a,
          cta: l10n.wpWithdrawX('${tpMad(a)}'),
          lines: [
            TpKv(l10n.wpTo, '$name · RIB •••• ${rib.substring(22)}'),
            TpKv(l10n.wpEstimatedReceipt, l10n.wpDependsOnYourBank),
            TpKv(l10n.wpFees, fees > 0 ? tpMad(fees) : l10n.wpFree),
            TpKv(l10n.wpBalanceAfterWithdraw, tpMad(widget.c.balance - a - fees)),
          ],
          run: (pin) => WpApi.cashout(widget.c.token, amount: a, rib: rib, name: name, pin: pin),
          done: (r) => WpDonePage(
            icon: WpI.bank,
            title: l10n.wpWithdrawRequested,
            amount: a,
            sub: l10n.wpToYourBankAccount,
            lines: [
              TpKv(l10n.wpStatus, l10n.wpProcessing),
              TpKv(l10n.wpDate, wpNow()),
              TpKv(l10n.wpNewBalance, tpMad(widget.c.balance)),
              if (WpApi.refOf(r.data).isNotEmpty) TpKv(l10n.wpReference, WpApi.refOf(r.data)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => TpScaffold(
        body: ListView(children: [
          TpHeader(title: l10n.wpToMyBankAccount),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Padding(padding: EdgeInsets.only(top: 4), child: TpSh2(l10n.wpDestinationAccount)),
              if (_loading)
                const Padding(padding: EdgeInsets.all(20), child: Center(child: CircularProgressIndicator(color: Colors.white)))
              else
                for (var i = 0; i < _accounts.length; i++)
                  WpPm(
                    icon: WpI.bank,
                    title: '${_accounts[i]['name'] ?? l10n.wpMyAccount}',
                    sub: 'RIB •••• •••• ${_accounts[i]['rib'].toString().replaceAll(RegExp(r'\D'), '').substring(22)}',
                    on: _sel == i,
                    onTap: () => setState(() => _sel = i),
                    trailing: i == 0 ? WpPill(l10n.wpDefaultCaps) : TpRadio(_sel == i),
                  ),
              WpDash(icon: WpI.plus, label: _accounts.isEmpty ? l10n.wpAddMyBankAccount : l10n.wpAddAnotherOwnAccount, onTap: _addAccount),
              const SizedBox(height: 8),
              amountBlock(l10n.wpAmountToWithdraw, chips: ['100', '200', '300', l10n.wpAll]),
              if (_error.isNotEmpty) TpAlert(_error),
            ]),
          ),
        ]),
        bottom: TpBottom(children: [
          TpCta(label: l10n.wpContinue, enabled: amtOk && _accounts.isNotEmpty, loading: _busy, onTap: _next),
        ]),
      );
}

// ─── R3 — Espèces chez un agent ; R4 — Code de retrait ───
class WpWithdrawCashPage extends StatefulWidget {
  final WpCtx c;
  const WpWithdrawCashPage({Key? key, required this.c}) : super(key: key);
  @override
  State<WpWithdrawCashPage> createState() => _WpWithdrawCashPageState();
}

class _WpWithdrawCashPageState extends State<WpWithdrawCashPage> with WpAmountState {
  @override
  WpCtx get ctx => widget.c;
  @override
  bool get outgoing => true;

  void _next() {
    final a = amtValue;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => WpConfirmPage(
          c: widget.c,
          title: l10n.wpCashWithdrawal,
          lead: l10n.wpYouWithdraw,
          amount: a,
          cta: l10n.wpGetMyCode,
          lines: [
            TpKv(l10n.wpAgencies, 'Chaabi Cash, Damane Cash, Tashilat'),
            TpKv(l10n.wpCodeValidity, '24 h'),
            TpKv(l10n.wpBalanceAfterWithdraw, tpMad(widget.c.balance - a)),
          ],
          run: (pin) => WpApi.cashoutAgency(widget.c.token, amount: a, pin: pin),
          done: (r) => WpCodePage(
            header: l10n.wpCashWithdrawal,
            label: l10n.wpWithdrawCodeCaps,
            // Copier / Partager : « Code de retrait Chari : XXXX (200,00 MAD) »
            share: true,
            shareLabel: l10n.wpChariWithdrawCode,
            copiedToast: l10n.wpWithdrawCodeCopied,
            code: WpApi.refOf(r.data),
            text: l10n.wpShowCodeCin,
            amount: a,
            textEnd: '.',
            lines: [
              TpKv(l10n.wpValidUntil, _expiry(r.map)),
              TpKv(l10n.wpAgencies, 'Chaabi Cash, Damane Cash, Tashilat'),
              TpKv(l10n.wpBalanceAfterWithdraw, tpMad(widget.c.balance)),
            ],
            total: TpKv(l10n.wpAmountBlocked, tpMad(a)),
            note: l10n.wpBlockedNote,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => TpScaffold(
        body: ListView(children: [
          TpHeader(title: l10n.wpCashWithdrawal),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(children: [
              amountBlock(l10n.wpAmountToWithdraw, chips: ['100', '200', '300', l10n.wpAll]),
              TpInfo('', icon: WpI.cash, rich: _AgencyText(l10n.wpWithdrawAtAgency, l10n.wpWithCodeYouGet)),
            ]),
          ),
        ]),
        bottom: TpBottom(children: [
          TpCta(label: l10n.wpGetWithdrawCode, enabled: amtOk, onTap: _next),
        ]),
      );
}
