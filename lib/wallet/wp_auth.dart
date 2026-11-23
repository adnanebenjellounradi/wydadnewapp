// ═══════════════════════════════════════════════════════════════
// Wydad Pay — Accès au wallet (maquette D1 → D5)
//   D1 Bienvenue : Se connecter / Créer un compte
//   D2 Création · coordonnées      POST /wallet/register {phone, first_name, last_name, cin}
//   D3 Création · code SMS         POST /wallet/verify-otp {phone, otp}
//   D4 Création · code PIN         POST /wallet/set-pin {phone, pin}
//   D5 Connexion : numéro + PIN    POST /wallet/login {phone, pin}
// ═══════════════════════════════════════════════════════════════
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'wp_api.dart';
import 'wp_ui.dart';
import 'wp_core.dart';
import '../l10n/l10n_global.dart';

/// D1 — Bienvenue (contenu de l'onglet Wallet sans wallet connecté)
class WpWelcome extends StatelessWidget {
  final WpCtx c;
  final VoidCallback onReady; // wallet connecté ou créé
  const WpWelcome({Key? key, required this.c, required this.onReady}) : super(key: key);

  Future<void> _open(BuildContext context, Widget page) async {
    final ok = await Navigator.push<bool>(context, MaterialPageRoute(builder: (_) => page));
    if (ok == true) onReady();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.only(bottom: 40), children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 4),
        child: Row(children: [
          if (Navigator.of(context).canPop())
            Padding(
              padding: const EdgeInsets.only(right: 4),
              child: GestureDetector(
                onTap: () => Navigator.maybePop(context),
                child: const Icon(Icons.chevron_left_rounded, color: Colors.white, size: 30),
              ),
            ),
          Text('Wydad Pay', style: tpTitleText(size: 24)),
        ]),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
        child: Column(children: [
          Container(
            width: 72,
            height: 72,
            decoration: const BoxDecoration(color: Color(0x1FFFFFFF), shape: BoxShape.circle),
            child: const Icon(WpI.wallet, size: 34, color: Colors.white),
          ),
          const SizedBox(height: 18),
          TpTitle(l10n.wpWelcomeTitle, size: 22, align: TextAlign.center),
          const SizedBox(height: 10),
          Text(l10n.wpWelcomeText,
              textAlign: TextAlign.center, style: tpText(size: 14, color: tpMuted, h: 1.5)),
          const SizedBox(height: 22),
          WpRow(
            leading: const WpTile(WpI.sw),
            title: l10n.wpSignIn,
            sub: l10n.wpHaveAccount,
            onTap: () => _open(context, WpLoginPage(c: c)),
          ),
          WpRow(
            leading: const WpTile(WpI.user),
            title: l10n.wpCreateAccount,
            sub: l10n.wpQuickSignup,
            onTap: () => _open(context, WpSignupPage(c: c)),
          ),
          WpPerks([
            [WpI.bolt, l10n.wpPerkPay],
            [WpI.resell, l10n.wpPerkResale],
          ], gap: 12),
        ]),
      ),
    ]);
  }
}

// ═══════════════════════════════════════════════════════════════
// D2 — Coordonnées
// ═══════════════════════════════════════════════════════════════
class WpSignupPage extends StatefulWidget {
  final WpCtx c;
  const WpSignupPage({Key? key, required this.c}) : super(key: key);
  @override
  State<WpSignupPage> createState() => _WpSignupPageState();
}

class _WpSignupPageState extends State<WpSignupPage> {
  final _ph = TextEditingController();
  final _fn = TextEditingController();
  final _ln = TextEditingController();
  final _cin = TextEditingController();
  bool _busy = false;
  String _error = '';

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (!mounted) return;
      setState(() {
        _fn.text = p.getString('user_name') ?? '';
        _ln.text = p.getString('user_last_name') ?? '';
        final ph = p.getString('phone') ?? '';
        if (ph.isNotEmpty) _ph.text = wpPhone(ph).substring(4);
      });
    });
  }

  @override
  void dispose() {
    for (final c in [_ph, _fn, _ln, _cin]) {
      c.dispose();
    }
    super.dispose();
  }

  bool get _ok =>
      wpPhoneOk(_ph.text) && _fn.text.trim().isNotEmpty && _ln.text.trim().isNotEmpty && _cin.text.trim().length >= 5;

  Future<void> _go() async {
    setState(() {
      _busy = true;
      _error = '';
    });
    final phone = wpPhone(_ph.text);
    final r = await WpApi.register(widget.c.token,
        phone: phone, firstName: _fn.text.trim(), lastName: _ln.text.trim(), cin: _cin.text.trim().toUpperCase());
    if (!mounted) return;
    setState(() => _busy = false);
    if (!r.ok) {
      setState(() => _error = r.message);
      return;
    }
    final done = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => WpOtpPage(
          c: widget.c,
          phone: phone,
          recap: [
            TpKv(l10n.wpMobileNumber, wpPrettyPhone(phone)),
            TpKv(l10n.wpFirstName, _fn.text.trim()),
            TpKv(l10n.wpLastName, _ln.text.trim().toUpperCase()),
            TpKv(l10n.wpCinNumber, _cin.text.trim().toUpperCase()),
          ],
          onResend: () => WpApi.register(widget.c.token,
              phone: phone, firstName: _fn.text.trim(), lastName: _ln.text.trim(), cin: _cin.text.trim().toUpperCase()),
        ),
      ),
    );
    if (done == true && mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return TpScaffold(
      body: ListView(padding: const EdgeInsets.only(bottom: 20), children: [
        TpHeader(title: l10n.wpCreateMyWallet),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            TpLab(l10n.wpStep1of4),
            const SizedBox(height: 6),
            TpTitle(l10n.wpCreateYourWallet, size: 20),
            TpSub(l10n.wpFillDetails),
            WpTelField(controller: _ph, onChanged: (_) => setState(() {})),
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
              label: l10n.wpCinNumber,
              controller: _cin,
              hint: l10n.wpCinHint,
              caps: TextCapitalization.characters,
              formatters: [FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')), LengthLimitingTextInputFormatter(10)],
              onChanged: (_) => setState(() {}),
            ),
            WpNote(WpI.shield,
                l10n.wpPhoneIdNote),
            if (_error.isNotEmpty) TpAlert(_error),
          ]),
        ),
      ]),
      bottom: TpBottom(children: [
        TpCta(label: l10n.wpContinueSignup, enabled: _ok, loading: _busy, onTap: _go),
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(l10n.wpAlreadyRegistered, style: tpText(size: 12, color: tpFaint)),
            GestureDetector(
              onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => WpLoginPage(c: widget.c))),
              child: Text(l10n.wpSignIn, style: tpText(size: 12, w: FontWeight.w700)),
            ),
          ]),
        ),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// D3 — Code SMS
// ═══════════════════════════════════════════════════════════════
class WpOtpPage extends StatefulWidget {
  final WpCtx c;
  final String phone;
  final List<TpKv> recap;
  final Future<WpRes> Function()? onResend;
  const WpOtpPage({Key? key, required this.c, required this.phone, this.recap = const [], this.onResend}) : super(key: key);
  @override
  State<WpOtpPage> createState() => _WpOtpPageState();
}

class _WpOtpPageState extends State<WpOtpPage> {
  final _otp = TextEditingController();
  bool _busy = false;
  String _msg = '';
  bool _msgOk = false;

  @override
  void dispose() {
    _otp.dispose();
    super.dispose();
  }

  String get _digits => _otp.text.replaceAll(RegExp(r'\D'), '');

  Future<void> _verify() async {
    setState(() {
      _busy = true;
      _msg = '';
    });
    final r = await WpApi.verifyOtp(widget.c.token, phone: widget.phone, otp: _digits);
    if (!mounted) return;
    setState(() => _busy = false);
    if (!r.ok) {
      setState(() {
        _msg = r.message;
        _msgOk = false;
      });
      return;
    }
    final done = await Navigator.push<bool>(
        context, MaterialPageRoute(builder: (_) => WpPinCreatePage(c: widget.c, phone: widget.phone)));
    if (done == true && mounted) Navigator.pop(context, true);
  }

  Future<void> _resend() async {
    if (widget.onResend == null) return;
    final r = await widget.onResend!();
    if (!mounted) return;
    setState(() {
      _msg = r.ok ? l10n.wpNewCodeSent : r.message;
      _msgOk = r.ok;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TpScaffold(
      body: ListView(padding: const EdgeInsets.only(bottom: 20), children: [
        TpHeader(title: l10n.wpCreateMyWallet),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
          child: Column(children: [
            TpLab(l10n.wpStep2of4),
            const SizedBox(height: 10),
            TpTitle(l10n.wpSmsCode, size: 22, align: TextAlign.center),
            const SizedBox(height: 8),
            Text(l10n.wpEnterCodeSentToPretty('${wpPrettyPhone(widget.phone)}'),
                textAlign: TextAlign.center, style: tpText(size: 13, color: const Color(0xCCFFFFFF))),
            if (widget.recap.isNotEmpty) ...[
              TpRecap(rows: widget.recap),
              TpCta2(label: l10n.wpEditMyInfo, onTap: () => Navigator.pop(context)),
            ],
            const SizedBox(height: 14),
            WpOtpField(controller: _otp, onChanged: (_) => setState(() {})),
            if (widget.onResend != null) TpCta2(label: l10n.wpResendCode, onTap: _resend),
            if (_msg.isNotEmpty) _msgOk ? TpToast(_msg) : TpAlert(_msg),
          ]),
        ),
      ]),
      bottom: TpBottom(children: [
        TpCta(label: l10n.wpVerify, enabled: _digits.length == 6, loading: _busy, onTap: _verify),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// D4 — Code PIN (étapes 3 et 4 sur 4)
// ═══════════════════════════════════════════════════════════════
class WpPinCreatePage extends StatefulWidget {
  final WpCtx c;
  final String phone;
  final bool resume; // reprise d'une activation (PIN pas encore défini)
  const WpPinCreatePage({Key? key, required this.c, required this.phone, this.resume = false}) : super(key: key);
  @override
  State<WpPinCreatePage> createState() => _WpPinCreatePageState();
}

class _WpPinCreatePageState extends State<WpPinCreatePage> {
  String _pin = '', _first = '';
  bool _confirm = false, _busy = false;
  String _err = '';

  Future<void> _key(String k) async {
    setState(() {
      _err = '';
      if (k == '⌫') {
        if (_pin.isNotEmpty) _pin = _pin.substring(0, _pin.length - 1);
      } else if (_pin.length < 4) {
        _pin += k;
      }
    });
    if (_pin.length < 4) return;
    await Future.delayed(const Duration(milliseconds: 300));
    if (!_confirm) {
      final w = wpPinWeak(_pin);
      setState(() {
        if (w != null) {
          _err = w;
        } else {
          _first = _pin;
          _confirm = true;
        }
        _pin = '';
      });
      return;
    }
    if (_pin != _first) {
      setState(() {
        _err = l10n.wpCodesMismatch;
        _pin = '';
        _confirm = false;
      });
      return;
    }
    setState(() => _busy = true);
    final r = await WpApi.setPin(widget.c.token, phone: widget.phone, pin: _pin);
    if (!mounted) return;
    setState(() => _busy = false);
    if (r.ok) {
      await widget.c.refresh();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.wpReady)));
      Navigator.pop(context, true);
    } else {
      setState(() {
        _err = r.message;
        _pin = '';
        _confirm = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) => WpPinScreen(
        header: l10n.wpCreateMyWallet,
        step: widget.resume ? l10n.wpLastStep : l10n.wpStepXof4('${_confirm ? 4 : 3}'),
        title: _confirm ? l10n.wpConfirmCode : l10n.wpCreatePin,
        sub: _confirm ? l10n.wpEnterAgain : l10n.wpPinUsage,
        filled: _pin.length,
        error: _err,
        busy: _busy,
        onKey: _key,
      );
}

// ═══════════════════════════════════════════════════════════════
// D5 — Connexion : numéro puis code PIN
// ═══════════════════════════════════════════════════════════════
class WpLoginPage extends StatefulWidget {
  final WpCtx c;
  const WpLoginPage({Key? key, required this.c}) : super(key: key);
  @override
  State<WpLoginPage> createState() => _WpLoginPageState();
}

class _WpLoginPageState extends State<WpLoginPage> {
  final _ph = TextEditingController();
  bool _pinStep = false, _busy = false;
  String _pin = '', _err = '';

  @override
  void dispose() {
    _ph.dispose();
    super.dispose();
  }

  Future<void> _key(String k) async {
    setState(() {
      _err = '';
      if (k == '⌫') {
        if (_pin.isNotEmpty) _pin = _pin.substring(0, _pin.length - 1);
      } else if (_pin.length < 4) {
        _pin += k;
      }
    });
    if (_pin.length < 4) return;
    setState(() => _busy = true);
    final r = await WpApi.login(widget.c.token, phone: wpPhone(_ph.text), pin: _pin);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _pin = '';
    });
    if (r.ok) {
      await widget.c.refresh();
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.wpConnectedTo('${wpMaskPhone(_ph.text)}'))));
      Navigator.pop(context, true);
      return;
    }
    setState(() {
      if (r.locked) {
        _err = l10n.wpLockedShort;
      } else if (r.code == 401) {
        final left = r.remainingAttempts;
        _err = left != null ? l10n.wpPinWrongLeft('${left}') : l10n.wpPinWrong;
      } else {
        _err = r.message;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_pinStep) {
      return Stack(children: [
        WpPinScreen(
          header: l10n.wpSignIn,
          step: l10n.wpVerificationCaps,
          title: l10n.wpYourPin,
          sub: l10n.wpEnterPinOf('${wpMaskPhone(_ph.text)}'),
          filled: _pin.length,
          error: _err,
          busy: _busy,
          onKey: _key,
          onBack: () => setState(() {
            _pinStep = false;
            _pin = '';
            _err = '';
          }),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 50 + MediaQuery.of(context).viewPadding.bottom,
          child: TpCta2(
            label: l10n.wpForgotPinQ,
            onTap: () => Navigator.push(
                context, MaterialPageRoute(builder: (_) => WpForgotPinPage(c: widget.c, phone: wpPhone(_ph.text)))),
          ),
        ),
      ]);
    }
    return TpScaffold(
      body: ListView(padding: const EdgeInsets.only(bottom: 20), children: [
        TpHeader(title: l10n.wpSignIn),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            TpTitle(l10n.wpLoginTitle, size: 20),
            TpSub(l10n.wpLoginSub),
            WpTelField(controller: _ph, onChanged: (_) => setState(() {})),
          ]),
        ),
      ]),
      bottom: TpBottom(children: [
        TpCta(label: l10n.wpContinue, enabled: wpPhoneOk(_ph.text), onTap: () => setState(() => _pinStep = true)),
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(l10n.wpNoWalletYet, style: tpText(size: 12, color: tpFaint)),
            GestureDetector(
              onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => WpSignupPage(c: widget.c))),
              child: Text(l10n.wpCreateAccount, style: tpText(size: 12, w: FontWeight.w700)),
            ),
          ]),
        ),
      ]),
    );
  }
}
