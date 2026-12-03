// ═══════════════════════════════════════════════════════════════
// Wydad Pay — Gestion de compte (G1), Mise à niveau (G2), Vérification
// d'identité (G3), Code PIN (G4), Cartes (G5), Changer de wallet / Clôture (G6)
// ═══════════════════════════════════════════════════════════════
import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

// ─── G2 — Mise à niveau du plafond (mêmes étapes que dev.ticketing.ma › Wallet › Mettre à niveau) ───
// 1. Choix du niveau visé (2, 3 ou 4 ; le 4 exige le niveau 3)        → « Commencer »
// 2. POST /wallet/kyc/auth {level}       → token + state + lien ShareID (mobile_url / onboarding_url)
// 3. Parcours ShareID (CIN + selfie) dans l'app, GET /wallet/kyc/status?token=… toutes les 3 s
// 4. is_completed (ou retour ?kyc_verify=1&state=…) → POST /wallet/kyc/upgrade {level, state}
class WpUpgradePage extends StatefulWidget {
  final WpCtx c;
  const WpUpgradePage({Key? key, required this.c}) : super(key: key);
  @override
  State<WpUpgradePage> createState() => _WpUpgradePageState();
}

class _WpUpgradePageState extends State<WpUpgradePage> {
  bool _busy = false;
  bool _guide = false;
  bool _pending = false;
  String _msg = '';
  bool _err = false;
  int _sel = 0;
  WpCtx get c => widget.c;

  static const Map<int, double> _limits = {1: 1000, 2: 4000, 3: 20000, 4: 100000};

  String _dh(int lvl) => tpMad(_limits[lvl] ?? 0).replaceAll(',00', '');

  int get _cur => c.level;
  bool get _inReview => _pending || c.levelInReview;

  @override
  void initState() {
    super.initState();
    _sel = (_cur + 1).clamp(2, 4);
  }

  void _select(int lvl) {
    if (lvl <= _cur || _busy) return;
    if (lvl == 4 && _cur < 3) {
      setState(() {
        _msg = l10n.kyL4NeedsL3;
        _err = true;
      });
      return;
    }
    setState(() {
      _sel = lvl;
      _msg = '';
    });
  }

  Future<void> _start() async {
    if (_sel <= _cur) return;
    if (_sel == 4 && _cur < 3) {
      setState(() {
        _msg = l10n.kyL4NeedsL3;
        _err = true;
      });
      return;
    }
    final target = _sel;
    setState(() {
      _busy = true;
      _msg = '';
    });
    final r = await WpApi.kycAuth(c.token, level: target);
    if (!mounted) return;
    setState(() => _busy = false);
    if (!r.ok) {
      setState(() {
        // Serveur / réseau en panne (5xx, délai, pas de connexion) : réessayer plus tard
        _msg = (r.code == 0 || r.code >= 500 || r.message.isEmpty) ? l10n.kyTryLater : r.message;
        _err = true;
      });
      return;
    }
    final m = r.map;
    final url = (m['mobile_url'] ?? m['onboarding_url'] ?? m['launch_url'] ?? m['url'] ?? '').toString();
    final tok = (m['token'] ?? m['sdk_token'] ?? '').toString();
    final state = (m['state'] ?? '').toString();
    if (url.isEmpty) {
      setState(() {
        _msg = l10n.wpKycLinkMissing;
        _err = true;
      });
      return;
    }
    final res = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(builder: (_) => WpKycPage(c: c, url: url, token: tok)),
    );
    if (!mounted || res == null) return; // retour sans terminer
    await _confirm(target, (res['state'] ?? '').isNotEmpty ? res['state'] : state);
  }

  /// POST /kyc/upgrade — équivalent de confirmKycUpgrade() du site
  Future<void> _confirm(int target, String? state) async {
    setState(() {
      _busy = true;
      _msg = '';
    });
    final up = await WpApi.kycUpgrade(c.token, level: target, state: state);
    await c.refresh();
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (up.ok) {
        _err = false;
        _msg = c.level >= target ? l10n.wpNowLevel('$target') : (up.message.isNotEmpty ? up.message : l10n.kySubmitted);
      } else {
        _err = true;
        _msg = up.message;
        if (up.raw['pending'] == true) _pending = true;
      }
      _sel = (c.level + 1).clamp(2, 4);
    });
  }

  Widget _badge(int lvl) {
    Widget pill(String t, {IconData? icon, Color color = Colors.white, Color bg = const Color(0x14FFFFFF)}) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            if (icon != null) ...[Icon(icon, size: 11, color: color), const SizedBox(width: 4)],
            Text(t, style: tpText(size: 10.5, w: FontWeight.w700, color: color)),
          ]),
        );
    if (lvl <= _cur) {
      return lvl == _cur
          ? pill(l10n.kyCurrentBadge, icon: Icons.check_rounded, color: const Color(0xFF7EE2A8), bg: const Color(0x2234C77B))
          : pill(l10n.kyValidated, icon: Icons.check_rounded, color: const Color(0xFF7EE2A8));
    }
    if (lvl == 4 && _cur < 3) return pill(l10n.kyNeedL3, icon: Icons.lock_outline_rounded, color: tpMuted);
    return pill(lvl == 2 ? l10n.kyTime2 : lvl == 3 ? l10n.kyTime3 : l10n.kyTime4, icon: Icons.schedule_rounded);
  }

  Widget _levelCard(int lvl) {
    final reached = lvl <= _cur;
    final locked = lvl == 4 && _cur < 3;
    final on = !reached && !locked && lvl == _sel && !_inReview;
    final req = lvl == 2 ? l10n.kyReq2 : lvl == 3 ? l10n.kyReq3 : l10n.kyReq4;
    return GestureDetector(
      onTap: _inReview ? null : () => _select(lvl),
      child: Opacity(
        opacity: reached || locked ? 0.55 : 1,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          margin: const EdgeInsets.only(top: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: on ? const Color(0x1FFFFFFF) : const Color(0x0AFFFFFF),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: on ? Colors.white : const Color(0x29FFFFFF), width: on ? 1.6 : 1),
          ),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: on ? Colors.white : const Color(0x1AFFFFFF),
              ),
              child: Text('$lvl', style: tpTitleText(size: 15).copyWith(color: on ? tpBrand : Colors.white)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(child: Text(l10n.kyLevelTitle('$lvl', _dh(lvl)), style: tpText(size: 14.5, w: FontWeight.w800))),
                  const SizedBox(width: 6),
                  _badge(lvl),
                ]),
                const SizedBox(height: 3),
                Text(l10n.kyUpTo(_dh(lvl)), style: tpText(size: 12, color: tpMuted)),
                const SizedBox(height: 8),
                Row(children: [
                  const Icon(Icons.verified_user_outlined, size: 14, color: tpGold),
                  const SizedBox(width: 6),
                  Expanded(child: Text(req, style: tpText(size: 12, w: FontWeight.w600, color: tpGold))),
                ]),
              ]),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _notice(IconData icon, String title, String text, Color color) => Container(
        margin: const EdgeInsets.only(top: 14),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withOpacity(0.10),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withOpacity(0.45)),
        ),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: tpText(size: 14, w: FontWeight.w800, color: color)),
              const SizedBox(height: 3),
              Text(text, style: tpText(size: 12.5, color: Colors.white, h: 1.45)),
            ]),
          ),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    final max = _cur >= 4;
    final canStart = !max && !_inReview && _sel > _cur;
    return TpScaffold(
      body: ListView(padding: const EdgeInsets.only(bottom: 20), children: [
        TpHeader(title: l10n.wpUpgrade),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            // En-tête : niveau et plafond actuels
            Row(children: [
              Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                child: Text('$_cur', style: tpTitleText(size: 20).copyWith(color: tpBrand)),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(l10n.kyCurrentLimit(_dh(_cur.clamp(1, 4))), style: tpTitleText(size: 16))),
            ]),
            if (_inReview)
              _notice(Icons.hourglass_top_rounded, l10n.kyInReviewTitle, l10n.kyInReviewText, tpGold)
            else if (max)
              _notice(Icons.emoji_events_outlined, l10n.kyMaxTitle, l10n.kyMaxText, const Color(0xFF7EE2A8))
            else ...[
              const SizedBox(height: 14),
              Text(l10n.kyChooseLevel, style: tpText(size: 13, color: tpMuted, h: 1.45)),
              for (final lvl in const [2, 3, 4]) _levelCard(lvl),
            ],
            if (_msg.isNotEmpty) _err ? TpAlert(_msg) : TpToast(_msg),
            // Guide des niveaux (repliable)
            GestureDetector(
              onTap: () => setState(() => _guide = !_guide),
              child: Container(
                margin: const EdgeInsets.only(top: 16),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0x0AFFFFFF),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0x1AFFFFFF)),
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    const Icon(Icons.help_outline_rounded, size: 18, color: Colors.white),
                    const SizedBox(width: 8),
                    Expanded(child: Text(l10n.kyHowTo, style: tpText(size: 13.5, w: FontWeight.w700))),
                    Icon(_guide ? Icons.expand_less_rounded : Icons.expand_more_rounded, color: Colors.white),
                  ]),
                  if (_guide) ...[
                    const SizedBox(height: 10),
                    Text(l10n.kyGuideTitle, style: tpText(size: 12.5, w: FontWeight.w700)),
                    for (final g in [l10n.kyGuide2, l10n.kyGuide3, l10n.kyGuide4])
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text('• $g', style: tpText(size: 12, color: tpMuted, h: 1.45)),
                      ),
                  ],
                ]),
              ),
            ),
            TpInfo(l10n.wpDocsEncrypted, icon: WpI.lock),
          ]),
        ),
      ]),
      bottom: (max || _inReview)
          ? null
          : TpBottom(children: [
              TpCta(
                label: _busy ? l10n.kyConnecting : l10n.kyStart,
                enabled: canStart,
                loading: _busy,
                onTap: _start,
              ),
            ]),
    );
  }
}

// ─── G3 — Vérification d'identité ShareID (CIN + selfie) ───
// Suivi : GET /kyc/status toutes les 3 s ; terminé → pop({'state': …}) puis /kyc/upgrade
class WpKycPage extends StatefulWidget {
  final WpCtx c;
  final String url;
  final String token;
  const WpKycPage({Key? key, required this.c, required this.url, this.token = ''}) : super(key: key);
  @override
  State<WpKycPage> createState() => _WpKycPageState();
}

class _WpKycPageState extends State<WpKycPage> {
  static const MethodChannel _cam = MethodChannel('wac/camera');
  late final WebViewController _ctl;
  bool _loading = true;
  bool _onMobile = false;
  bool _done = false;
  /// Page / service ShareID indisponible : message « réessayer plus tard », pas de bouton final
  bool _unavailable = false;
  Timer? _poll;

  void _setUnavailable() {
    if (!mounted || _done || _unavailable) return;
    _poll?.cancel();
    setState(() {
      _unavailable = true;
      _loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    _ctl = WebViewController(onPermissionRequest: (req) => req.grant())
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..addJavaScriptChannel('KycBridge', onMessageReceived: (m) => _onSdk(m.message))
      ..setBackgroundColor(tpBg3)
      ..setNavigationDelegate(NavigationDelegate(
        onPageFinished: (_) {
          if (mounted) setState(() => _loading = false);
        },
        onWebResourceError: (e) {
          if (e.isForMainFrame ?? true) _setUnavailable();
        },
        onHttpError: (e) {
          final code = e.response?.statusCode ?? 0;
          final u = e.request?.uri.toString() ?? '';
          // Erreur sur la page principale (ShareID) : service indisponible
          if (code >= 400 && (u == widget.url || (u.contains('shareid') && u.contains('/onboarding')))) _setUnavailable();
        },
        onNavigationRequest: (req) {
          final uri = Uri.tryParse(req.url);
          // Retour ShareID vers le site : ?kyc_verify=1&state=…
          if (uri != null && uri.queryParameters['kyc_verify'] == '1') {
            _finish(uri.queryParameters['state']);
            return NavigationDecision.prevent;
          }
          return NavigationDecision.navigate;
        },
      ));
    _askCameraThenLoad();
    if (widget.token.isNotEmpty) {
      _poll = Timer.periodic(const Duration(seconds: 3), (_) => _check());
    }
  }

  /// Caméra autorisée pour l'app (Android) avant d'ouvrir ShareID (CIN + selfie)
  Future<void> _askCameraThenLoad() async {
    try {
      await _cam.invokeMethod('request');
    } catch (_) {}
    if (!mounted) return;
    if (widget.token.isEmpty) {
      _ctl.loadRequest(Uri.parse(widget.url));
      return;
    }
    // Comme le site sur mobile : le lien v2.shareid.net/onboarding ne s'ouvre pas seul (404),
    // on affiche le SDK ShareID (embarqué dans app.js de ticketing.ma) avec le jeton.
    _ctl.loadHtmlString(_sdkHtml(widget.token), baseUrl: 'https://ticketing.ma/');
  }

  static String _sdkHtml(String token) => '''<!DOCTYPE html>
<html><head>
<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
<style>html,body{margin:0;padding:0;background:#fff;min-height:100%}#sid{min-height:100vh}</style>
</head><body>
<div id="sid"></div>
<script src="https://ticketing.ma/js/app.js"></script>
<script>
  (function () {
    function send(m) { try { KycBridge.postMessage(m); } catch (e) {} }
    if (typeof window.renderShareIdMobile !== 'function') { send('nosdk'); return; }
    window.renderShareIdMobile('#sid', ${jsonEncode(token)}, {
      onSuccess: function () { send('success'); },
      onFail: function (err) { send('fail:' + ((err && (err.code || err.message)) || '')); }
    });
    send('ready');
  })();
</script>
</body></html>''';

  String _sdkError = '';

  /// Messages du SDK ShareID (onSuccess / onFail)
  void _onSdk(String msg) {
    if (!mounted) return;
    if (msg == 'ready') {
      setState(() => _loading = false);
    } else if (msg == 'success') {
      _finish(null);
    } else if (msg == 'nosdk') {
      // SDK indisponible : on tente le lien direct
      _ctl.loadRequest(Uri.parse(widget.url));
    } else if (msg.startsWith('fail:')) {
      final code = msg.substring(5).toLowerCase();
      // Panne côté ShareID (réseau, serveur, session) : réessayer plus tard
      if (code.isEmpty || code.contains('network') || code.contains('server') || code.contains('unavailable') ||
          code.contains('expired') || code.contains('timeout')) {
        _setUnavailable();
      } else {
        setState(() => _sdkError = msg.substring(5));
      }
    }
  }

  Future<void> _check() async {
    if (_done) return;
    final s = await WpApi.kycStatus(widget.c.token, widget.token);
    if (!mounted || _done || !s.ok) return;
    final m = s.map, raw = s.raw;
    bool flag(String k) => m[k] == true || raw[k] == true;
    final st = (m['status'] ?? '').toString().toLowerCase();
    if (flag('is_on_mobile') != _onMobile) setState(() => _onMobile = flag('is_on_mobile'));
    if (flag('is_completed') || st == 'completed' || st == 'finished' || st == 'success') _finish(null);
  }

  Future<void> _finish(String? state) async {
    if (_done) return;
    _poll?.cancel();
    setState(() => _done = true);
    await Future.delayed(const Duration(milliseconds: 1200));
    if (mounted) Navigator.pop(context, {'state': state ?? ''});
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: tpBg3,
        body: SafeArea(
          child: Column(children: [
            TpHeader(title: l10n.wpIdVerification, onBack: () => Navigator.pop(context)),
            if (_sdkError.isNotEmpty && !_done && !_unavailable)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: TpAlert(_sdkError),
              ),
            if (_onMobile && !_done)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                color: const Color(0x14FFFFFF),
                child: Text(l10n.kyInProgress, textAlign: TextAlign.center, style: tpText(size: 12, w: FontWeight.w600)),
              ),
            Expanded(
              child: Stack(children: [
                WebViewWidget(controller: _ctl),
                if (_loading) const Center(child: CircularProgressIndicator(color: Colors.white)),
                if (_unavailable)
                  Container(
                    color: tpBg3,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.all(30),
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.cloud_off_rounded, size: 64, color: Colors.white),
                      const SizedBox(height: 14),
                      Text(l10n.kyTryLater, textAlign: TextAlign.center, style: tpText(size: 15, w: FontWeight.w700, h: 1.45)),
                    ]),
                  ),
                if (_done)
                  Container(
                    color: tpBg3,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.all(30),
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.check_circle_rounded, size: 72, color: Color(0xFF34C77B)),
                      const SizedBox(height: 14),
                      Text(l10n.kySuccessTitle, textAlign: TextAlign.center, style: tpTitleText(size: 20)),
                      const SizedBox(height: 10),
                      Row(mainAxisSize: MainAxisSize.min, children: [
                        const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF34C77B))),
                        const SizedBox(width: 8),
                        Flexible(child: Text(l10n.kyApplying, style: tpText(size: 12.5, color: tpMuted))),
                      ]),
                    ]),
                  ),
              ]),
            ),
            if (!_done && !_unavailable)
              Padding(
                padding: EdgeInsets.fromLTRB(20, 10, 20, 50 + MediaQuery.of(context).viewPadding.bottom),
                // Comme « Confirmer la mise à niveau » du site, si le suivi automatique n'a pas abouti
                child: TpCta2(label: l10n.wpKycDone, onTap: () => _finish(null)),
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
