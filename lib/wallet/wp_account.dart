// ═══════════════════════════════════════════════════════════════
// Wydad Pay — Gestion de compte (G1), Mise à niveau (G2), Vérification
// d'identité (G3), Code PIN (G4), Cartes (G5), Changer de wallet / Clôture (G6)
// ═══════════════════════════════════════════════════════════════
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'wp_api.dart';
import 'wp_ui.dart';
import 'wp_core.dart';
import 'wp_money.dart';
import '../l10n/l10n_global.dart';

// ─── G1 — Gestion de compte ───
class WpManagePage extends StatefulWidget {
  final WpCtx c;
  const WpManagePage({Key? key, required this.c}) : super(key: key);
  @override
  State<WpManagePage> createState() => _WpManagePageState();
}

class _WpManagePageState extends State<WpManagePage> {
  String _toast = '';
  WpCtx get c => widget.c;

  Future<void> _go(Widget p) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => p));
    await c.refresh();
    if (mounted) setState(() {});
  }

  void _toastMsg(String t) {
    setState(() => _toast = t);
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted && _toast == t) setState(() => _toast = '');
    });
  }

  Widget _card(IconData icon, String title, String txt, String btn, VoidCallback onTap, {bool red = false, Widget? badge}) =>
      Container(
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0x0DFFFFFF),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0x1AFFFFFF)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            WpTile(icon, color: red ? tpErr : Colors.white, bg: red ? tpErr.withOpacity(0.12) : null),
            const Spacer(),
            if (badge != null) badge,
          ]),
          const SizedBox(height: 12),
          Text(title, style: tpTitleText(size: 16, color: red ? tpErr : Colors.white)),
          const SizedBox(height: 6),
          Text(txt, style: tpText(size: 13, color: tpMuted, h: 1.5)),
          const SizedBox(height: 12),
          red
              ? GestureDetector(
                  onTap: onTap,
                  child: Container(
                    height: 42,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: tpErr.withOpacity(0.5)),
                    ),
                    child: Text(btn, style: tpText(size: 14, w: FontWeight.w700, color: tpErr)),
                  ),
                )
              : TpWhiteBtn(label: btn, onTap: onTap, height: 42, fontSize: 14),
        ]),
      );

  void _switchSheet() {
    showTpSheet(context, builder: (ctx) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
          TpTitle(l10n.wpSwitchWalletQ, size: 18),
          const SizedBox(height: 8),
          Text.rich(
            TextSpan(children: [
              TextSpan(text: l10n.wpSwitchText1),
              TextSpan(text: wpPrettyPhone(c.phone), style: tpText(size: 14, w: FontWeight.w800)),
              TextSpan(text: l10n.wpSwitchText2),
            ]),
            style: tpText(size: 14, color: tpMuted, h: 1.5),
          ),
          const SizedBox(height: 16),
          TpCta(
            label: l10n.wpSignOutAndSwitch,
            onTap: () async {
              Navigator.pop(ctx);
              final r = await WpApi.logout(c.token);
              if (!mounted) return;
              if (!r.ok) {
                _toastMsg(r.message);
                return;
              }
              await c.refresh();
              if (mounted) wpBackToWallet(context);
            },
          ),
          TpCta2(label: l10n.wpCancel, onTap: () => Navigator.pop(ctx)),
        ]));
  }

  void _closeSheet() {
    final hasBalance = c.balance > 0.001;
    showTpSheet(context, builder: (ctx) {
      bool busy = false;
      return StatefulBuilder(
        builder: (ctx, setS) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
          TpTitle(l10n.wpCloseWalletQ, size: 18),
          const SizedBox(height: 8),
          Text.rich(
            TextSpan(children: [
              if (hasBalance) ...[
                TextSpan(text: l10n.wpWithdrawFirst),
                TextSpan(text: tpMad(c.balance), style: tpText(size: 14, w: FontWeight.w800)),
                const TextSpan(text: '). '),
              ],
              TextSpan(text: l10n.wpCloseFinal),
            ]),
            style: tpText(size: 14, color: tpMuted, h: 1.5),
          ),
          const SizedBox(height: 16),
          if (hasBalance)
            TpCta(
              label: l10n.wpWithdrawMyBalance,
              onTap: () {
                Navigator.pop(ctx);
                _go(WpWithdrawPage(c: c));
              },
            )
          else
            TpCta(
              label: l10n.wpClosePermanently,
              red: true,
              loading: busy,
              onTap: () async {
                setS(() => busy = true);
                final r = await WpApi.closeAccount(c.token);
                if (!mounted) return;
                Navigator.pop(ctx);
                if (!r.ok) {
                  _toastMsg(r.message);
                  return;
                }
                await c.refresh();
                if (mounted) wpBackToWallet(context);
              },
            ),
          TpCta2(label: l10n.wpCancel, onTap: () => Navigator.pop(ctx)),
        ]),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final names = c.fullName.trim().split(RegExp(r'\s+'));
    final fn = names.isNotEmpty ? names.first : '';
    final ln = names.length > 1 ? names.sublist(1).join(' ') : '';
    final cin = (c.info?['cin'] ?? '').toString();
    String mask(String s) => s.length > 4 ? '${s.substring(0, 2)}${'•' * (s.length - 4)}${s.substring(s.length - 2)}' : s;
    return TpScaffold(
      body: ListView(padding: const EdgeInsets.only(bottom: 50), children: [
        const TpHeader(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            TpTitle(l10n.wpAccountManagement),
            const SizedBox(height: 14),
            Row(children: [
              WpAvatar(wpInitials(c.fullName.isEmpty ? 'W P' : c.fullName), big: true),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(c.fullName.isEmpty ? l10n.wpMyWydadPay : c.fullName, style: tpText(size: 16, w: FontWeight.w800)),
                  Text(wpPrettyPhone(c.phone), style: tpText(size: 12.5, color: tpMuted)),
                ]),
              ),
            ]),
            if (_toast.isNotEmpty) TpToast(_toast),
            // Mes informations
            Container(
              margin: const EdgeInsets.only(top: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0x0DFFFFFF),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0x1AFFFFFF)),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                const Align(alignment: Alignment.centerLeft, child: WpTile(WpI.id)),
                const SizedBox(height: 12),
                Text(l10n.wpMyInfo, style: tpTitleText(size: 16)),
                const SizedBox(height: 6),
                Text(l10n.wpInfoFromCreation, style: tpText(size: 13, color: tpMuted)),
                TpRecap(boxed: false, rows: [
                  TpKv(l10n.wpMobileNumber, wpPrettyPhone(c.phone)),
                  if (fn.isNotEmpty) TpKv(l10n.wpFirstName, fn),
                  if (ln.isNotEmpty) TpKv(l10n.wpLastName, ln),
                  if (cin.isNotEmpty) TpKv(l10n.wpCinNumber, mask(cin)),
                ]),
              ]),
            ),
            _card(
              WpI.shield,
              l10n.wpLimitUpgrade,
              l10n.wpLimitUpgradeText,
              l10n.wpUpgradeVerb,
              () => _go(WpUpgradePage(c: c)),
              badge: WpPill(c.levelInReview ? l10n.wpLevelReviewCaps('${c.level}') : l10n.wpLevelCaps('${c.level}'), icon: WpI.shield),
            ),
            _card(WpI.lock, l10n.wpSecretPin,
                l10n.wpChangePinText, l10n.wpChangePinBtn,
                () async {
              final ok = await Navigator.push<bool>(context, MaterialPageRoute(builder: (_) => WpChangePinPage(c: c)));
              if (ok == true) _toastMsg(l10n.wpPinChanged);
            }),
            _card(WpI.card, l10n.wpSavedCards, l10n.wpSavedCardsText,
                l10n.wpManageCards, () => _go(WpCardsPage(c: c))),
            _card(WpI.sw, l10n.wpSwitchWallet, l10n.wpSwitchWalletText,
                l10n.wpSwitchWallet, _switchSheet),
            _card(WpI.alert, l10n.wpWalletClosure,
                l10n.wpWalletClosureText, l10n.wpCloseMyWallet, _closeSheet,
                red: true),
          ]),
        ),
      ]),
    );
  }
}

// ─── G2 — Mise à niveau ───
class WpUpgradePage extends StatefulWidget {
  final WpCtx c;
  const WpUpgradePage({Key? key, required this.c}) : super(key: key);
  @override
  State<WpUpgradePage> createState() => _WpUpgradePageState();
}

class _WpUpgradePageState extends State<WpUpgradePage> {
  bool _busy = false;
  String _msg = '';
  bool _err = false;
  WpCtx get c => widget.c;

  static List<List<Object>> get _levels => [
    [l10n.wpLevel1, 1000.0, l10n.wpLevel1Req],
    [l10n.wpLevel2, 4000.0, l10n.wpLevel2Req],
    [l10n.wpLevel3, 20000.0, l10n.wpLevel3Req],
  ];

  Future<void> _start() async {
    final target = c.level + 1;
    setState(() {
      _busy = true;
      _msg = '';
    });
    final r = await WpApi.kycAuth(c.token, level: target);
    if (!mounted) return;
    setState(() => _busy = false);
    if (!r.ok) {
      setState(() {
        _msg = r.message;
        _err = true;
      });
      return;
    }
    final m = r.map;
    final url = (m['launch_url'] ?? m['url'] ?? m['sdk_url'] ?? m['redirect_url'] ?? '').toString();
    final tok = (m['token'] ?? m['sdk_token'] ?? m['access_token'] ?? '').toString();
    if (url.isEmpty) {
      setState(() {
        _msg = l10n.wpKycLinkMissing;
        _err = true;
      });
      return;
    }
    await Navigator.push(context, MaterialPageRoute(builder: (_) => WpKycPage(url: url)));
    if (!mounted) return;
    setState(() => _busy = true);
    var status = '';
    if (tok.isNotEmpty) {
      final s = await WpApi.kycStatus(c.token, tok);
      status = (s.map['status'] ?? s.map['state'] ?? '').toString().toLowerCase();
    }
    final up = await WpApi.kycUpgrade(c.token, level: target);
    await c.refresh();
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (up.ok || status.contains('approv') || status.contains('valid') || status.contains('review') || status.contains('pending')) {
        _err = false;
        _msg = c.level >= target
            ? l10n.wpNowLevel('${target}')
            : l10n.wpKycSent;
      } else {
        _err = true;
        _msg = up.message;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final inReview = c.levelInReview;
    final max = c.level >= 3;
    return TpScaffold(
      body: ListView(children: [
        TpHeader(title: l10n.wpUpgrade),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            TpTitle(l10n.wpRaiseLimit, size: 20),
            TpSub(l10n.wpLimitByLevel),
            const SizedBox(height: 6),
            for (var i = 0; i < _levels.length; i++)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: WpPm(
                  icon: WpI.shield,
                  title: _levels[i][0] as String,
                  sub: _levels[i][2] as String,
                  on: c.level == i + 1,
                  trailing: Column(crossAxisAlignment: CrossAxisAlignment.end, mainAxisSize: MainAxisSize.min, children: [
                    Text(tpMad(_levels[i][1] as double).replaceAll(',00', ''),
                        style: tpText(size: 14, w: FontWeight.w800).copyWith(decoration: TextDecoration.underline, decorationColor: Colors.white)),
                    Text(
                      c.level == i + 1
                          ? l10n.wpCurrent
                          : (inReview && i == c.level)
                              ? l10n.wpPending
                              : l10n.wpPerOperation,
                      style: tpText(size: 11, color: tpMuted),
                    ),
                  ]),
                ),
              ),
            if (_msg.isNotEmpty) _err ? TpAlert(_msg) : TpToast(_msg),
            TpInfo(l10n.wpDocsEncrypted, icon: WpI.lock),
          ]),
        ),
      ]),
      bottom: TpBottom(children: [
        TpCta(
          label: max
              ? l10n.wpMaxLevel
              : inReview
                  ? l10n.wpVerificationPending
                  : l10n.wpGoToLevel('${c.level + 1}'),
          enabled: !max && !inReview,
          loading: _busy,
          onTap: _start,
        ),
      ]),
    );
  }
}

// ─── G3 — Vérification d'identité (parcours biométrique du partenaire) ───
class WpKycPage extends StatefulWidget {
  final String url;
  const WpKycPage({Key? key, required this.url}) : super(key: key);
  @override
  State<WpKycPage> createState() => _WpKycPageState();
}

class _WpKycPageState extends State<WpKycPage> {
  late final WebViewController _ctl;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _ctl = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(tpBg3)
      ..setNavigationDelegate(NavigationDelegate(
        onPageFinished: (_) {
          if (mounted) setState(() => _loading = false);
        },
        onNavigationRequest: (req) {
          final u = req.url.toLowerCase();
          if (u.contains('ticketing.ma') && (u.contains('kyc') || u.contains('return') || u.contains('callback'))) {
            Navigator.pop(context, true);
            return NavigationDecision.prevent;
          }
          return NavigationDecision.navigate;
        },
      ))
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: tpBg3,
        body: SafeArea(
          child: Column(children: [
            TpHeader(title: l10n.wpIdVerification, onBack: () => Navigator.pop(context, false)),
            Expanded(
              child: Stack(children: [
                WebViewWidget(controller: _ctl),
                if (_loading) const Center(child: CircularProgressIndicator(color: Colors.white)),
              ]),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(20, 10, 20, 50 + MediaQuery.of(context).viewPadding.bottom),
              child: TpCta2(label: l10n.wpKycDone, onTap: () => Navigator.pop(context, true)),
            ),
          ]),
        ),
      );
}

// ─── G4 — Changer mon code PIN (3 étapes) ───
class WpChangePinPage extends StatefulWidget {
  final WpCtx c;
  const WpChangePinPage({Key? key, required this.c}) : super(key: key);
  @override
  State<WpChangePinPage> createState() => _WpChangePinPageState();
}

class _WpChangePinPageState extends State<WpChangePinPage> {
  int _step = 1;
  String _pin = '', _old = '', _new = '', _err = '';
  bool _busy = false;

  Future<void> _key(String k) async {
    if (_busy) return;
    setState(() {
      _err = '';
      if (k == '⌫') {
        if (_pin.isNotEmpty) _pin = _pin.substring(0, _pin.length - 1);
      } else if (_pin.length < 4) {
        _pin += k;
      }
    });
    if (_pin.length < 4) return;
    await Future.delayed(const Duration(milliseconds: 250));
    if (!mounted) return;
    if (_step == 1) {
      setState(() {
        _old = _pin;
        _pin = '';
        _step = 2;
      });
      return;
    }
    if (_step == 2) {
      final w = wpPinWeak(_pin) ?? (_pin == _old ? l10n.wpPinDifferent : null);
      setState(() {
        if (w != null) {
          _err = w;
        } else {
          _new = _pin;
          _step = 3;
        }
        _pin = '';
      });
      return;
    }
    if (_pin != _new) {
      setState(() {
        _err = l10n.wpCodesMismatch;
        _pin = '';
        _step = 2;
      });
      return;
    }
    setState(() => _busy = true);
    final r = await WpApi.changePin(widget.c.token, oldPin: _old, newPin: _new);
    if (!mounted) return;
    setState(() => _busy = false);
    if (r.ok) {
      Navigator.pop(context, true);
      return;
    }
    setState(() {
      _err = r.locked
          ? l10n.wpLockedTooMany
          : r.remainingAttempts != null
              ? l10n.wpCurrentPinWrong('${r.remainingAttempts}')
              : r.message;
      _pin = '';
      _step = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = {
      1: [l10n.wpCurrentPin, l10n.wpEnter4DigitPin],
      2: [l10n.wpNewPin, l10n.wpAvoidSimple],
      3: [l10n.wpConfirmCode, l10n.wpEnterAgain],
    };
    return Stack(children: [
      WpPinScreen(
        header: l10n.wpChangeMyPin,
        step: l10n.wpStepXof3('${_step}'),
        title: t[_step]![0],
        sub: t[_step]![1],
        filled: _pin.length,
        error: _err,
        busy: _busy,
        onKey: _key,
      ),
      if (_step == 1)
        Positioned(
          left: 0,
          right: 0,
          bottom: 50 + MediaQuery.of(context).viewPadding.bottom,
          child: TpCta2(
            label: l10n.wpForgotPinQ,
            onTap: () => Navigator.push(
                context, MaterialPageRoute(builder: (_) => WpForgotPinPage(c: widget.c, phone: widget.c.phone))),
          ),
        ),
    ]);
  }
}

// ─── G5 — Cartes enregistrées ───
class WpCardsPage extends StatefulWidget {
  final WpCtx c;
  const WpCardsPage({Key? key, required this.c}) : super(key: key);
  @override
  State<WpCardsPage> createState() => _WpCardsPageState();
}

class _WpCardsPageState extends State<WpCardsPage> {
  List<Map<String, dynamic>> _cards = [];
  bool _loading = true;
  String _toast = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final r = await WpApi.cards(widget.c.token);
    if (!mounted) return;
    setState(() {
      _cards = r.ok ? WpApi.listOf(r.data) : [];
      _loading = false;
    });
  }

  Future<void> _delete(Map<String, dynamic> card) async {
    final ok = await showTpSheet<bool>(context, builder: (ctx) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
          TpTitle(l10n.wpDeleteCardQ, size: 18),
          const SizedBox(height: 8),
          Text(l10n.wpCardWillBeRemoved3('${card['scheme'] ?? l10n.wpCard}', '${card['maskedPan'] ?? ''}'),
              style: tpText(size: 14, color: tpMuted, h: 1.5)),
          const SizedBox(height: 16),
          TpCta(label: l10n.wpDeleteCard, red: true, onTap: () => Navigator.pop(ctx, true)),
          TpCta2(label: l10n.wpCancel, onTap: () => Navigator.pop(ctx, false)),
        ]));
    if (ok != true) return;
    final r = await WpApi.deleteCard(widget.c.token, tpInt(card['customerTokenizedCardId'] ?? card['id']));
    if (!mounted) return;
    setState(() => _toast = r.ok ? l10n.wpCardDeleted : r.message);
    if (r.ok) _load();
  }

  @override
  Widget build(BuildContext context) => TpScaffold(
        body: ListView(children: [
          TpHeader(title: l10n.wpSavedCards),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 50),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(l10n.wpSavedCardsSub, style: tpText(size: 13.5, color: tpMuted)),
              if (_loading)
                const Padding(padding: EdgeInsets.all(30), child: Center(child: CircularProgressIndicator(color: Colors.white)))
              else if (_cards.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 30),
                  child: Column(children: [
                    const WpTile(WpI.card, size: 56),
                    const SizedBox(height: 10),
                    Text(l10n.wpNoSavedCard, style: tpText(size: 16, w: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text(l10n.wpEnterCardNextTopup,
                        textAlign: TextAlign.center, style: tpText(size: 13.5, color: tpMuted)),
                  ]),
                )
              else
                for (final card in _cards)
                  Padding(
                    padding: const EdgeInsets.only(top: 14),
                    child: WpPm(
                      icon: WpI.card,
                      title: '${card['scheme'] ?? l10n.wpCard} ${card['maskedPan'] ?? ''}',
                      sub: l10n.wpExpiresOn2('${card['cardExpiryDate'] ?? '—'}'),
                      trailing: TpLink(label: l10n.wpDelete, color: tpErr, onTap: () => _delete(card)),
                    ),
                  ),
              if (_toast.isNotEmpty) TpToast(_toast),
              WpNote(WpI.lock, l10n.wpCardNotStored),
            ]),
          ),
        ]),
      );
}
