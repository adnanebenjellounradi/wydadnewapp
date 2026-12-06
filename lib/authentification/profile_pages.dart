import '../tp_dialog.dart';
// ═══════════════════════════════════════════════════════════════
// Profil WAC — P2 QR · P3 Mes informations · P4 Sécurité · P5 Notifications
//              P6 Déjà connecté · P7 Déconnecté · P10 Aide et contact
// ═══════════════════════════════════════════════════════════════
import '../secure/secure_store.dart';
import '../wallet/wallet_lock.dart';
import '../push/push_service.dart';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import '../wallet/wp_ui.dart';
import 'pf_common.dart';
import '../l10n/l10n_global.dart';
import '../max_brightness.dart';

// ═══════════════════════════════════════════════════════════════
// P2 — Partager mon profil (QR code)
// ═══════════════════════════════════════════════════════════════
class PfQrPage extends StatelessWidget {
  final String token;
  final Map<String, dynamic> profile;
  const PfQrPage({Key? key, required this.token, required this.profile}) : super(key: key);

  /// QR code affiché : luminosité au maximum
  @override
  Widget build(BuildContext context) => MaxBrightness(child: _page(context));

  Widget _page(BuildContext context) {
    final fn = (profile['name'] ?? '').toString(), ln = (profile['last_name'] ?? '').toString();
    final mail = (profile['email'] ?? '').toString();
    final id = (profile['id'] ?? '').toString();
    final name = '$fn $ln'.trim();
    return TpScaffold(
      body: ListView(children: [
        TpHeader(title: l10n.pfShareProfile),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
          child: Column(children: [
            Container(
              width: 290,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
              child: Column(children: [
                Row(children: [
                  Container(
                    width: 46,
                    height: 46,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: tpBrand, borderRadius: BorderRadius.circular(12)),
                    child: Text(pfInitials(fn, ln), style: tpTitleText(size: 16)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(name.isEmpty ? mail : name, style: tpText(size: 16, w: FontWeight.w800, color: tpCard)),
                    ]),
                  ),
                ]),
                const SizedBox(height: 14),
                // Le QR contient l'e-mail : c'est lui que lit le scanner du transfert de billets
                QrImageView(data: mail, size: 220, backgroundColor: Colors.white, eyeStyle: const QrEyeStyle(color: tpCard, eyeShape: QrEyeShape.square), dataModuleStyle: const QrDataModuleStyle(color: tpCard, dataModuleShape: QrDataModuleShape.square)),
                const SizedBox(height: 10),
                Text(id.isEmpty ? mail : l10n.pfIdX('${id}'),
                    style: tpText(size: 14, w: FontWeight.w800, color: tpCard)
                        .copyWith(letterSpacing: 0.8, decoration: TextDecoration.underline, decorationColor: tpCard)),
              ]),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: 300,
              child: Text(
                l10n.pfQrText,
                textAlign: TextAlign.center,
                style: tpText(size: 14, color: tpMuted, h: 1.5),
              ),
            ),
          ]),
        ),
      ]),
      bottom: TpBottom(children: [
        GestureDetector(
          onTap: () => Share.share(l10n.pfShareIdText('${mail}')),
          child: Container(
            height: 52,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0x59FFFFFF)),
            ),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Icon(Icons.ios_share_rounded, size: 18, color: Colors.white),
              const SizedBox(width: 8),
              Text(l10n.pfShareId, style: tpText(size: 15, w: FontWeight.w800)),
            ]),
          ),
        ),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// P3 — Mes informations (+ P4 changer le mot de passe)
// ═══════════════════════════════════════════════════════════════
class PfInfosPage extends StatefulWidget {
  final String token;
  final Map<String, dynamic> profile;
  final bool focusPassword;
  const PfInfosPage({Key? key, required this.token, required this.profile, this.focusPassword = false}) : super(key: key);
  @override
  State<PfInfosPage> createState() => _PfInfosPageState();
}

class _PfInfosPageState extends State<PfInfosPage> {
  final _fn = TextEditingController(), _ln = TextEditingController(), _ph = TextEditingController();
  final _cin = TextEditingController(), _cpw = TextEditingController(), _npw = TextEditingController();
  final _scroll = ScrollController();
  final _pwKey = GlobalKey();
  final Map<String, bool> _show = {};
  bool _tried = false, _busy = false;
  String _error = '';

  @override
  void initState() {
    super.initState();
    final p = widget.profile;
    _fn.text = (p['name'] ?? '').toString();
    _ln.text = (p['last_name'] ?? '').toString();
    _ph.text = (p['phone'] ?? '').toString().replaceAll('+212', '').replaceAll(' ', '');
    _cin.text = (p['cin'] ?? '').toString();
    if (widget.focusPassword) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final c = _pwKey.currentContext;
        if (c != null) Scrollable.ensureVisible(c, duration: const Duration(milliseconds: 300));
      });
    }
  }

  @override
  void dispose() {
    for (final c in [_fn, _ln, _ph, _cin, _cpw, _npw]) {
      c.dispose();
    }
    _scroll.dispose();
    super.dispose();
  }

  bool _pwOk(String p) => p.length >= 8 && RegExp(r'[A-Z]').hasMatch(p) && RegExp(r'\d').hasMatch(p);

  Map<String, String> get _errors {
    final e = <String, String>{};
    if (_fn.text.trim().isEmpty) e['fn'] = l10n.pfEnterFirstName;
    if (_ln.text.trim().isEmpty) e['ln'] = l10n.pfEnterLastName;
    if (!RegExp(r'^[5-7]\d{8}$').hasMatch(_ph.text.replaceAll(RegExp(r'\D'), ''))) e['ph'] = l10n.pfMoroccanNumber;
    final cin = _cin.text.trim().toUpperCase();
    if (cin.isNotEmpty && !RegExp(r'^[A-Z]{1,2}\d{3,7}$').hasMatch(cin)) {
      e['cin'] = l10n.pfCinFormat;
    }
    if (_npw.text.isNotEmpty || _cpw.text.isNotEmpty) {
      if (_cpw.text.isEmpty) e['cpw'] = l10n.pfEnterCurrentPw;
      if (!_pwOk(_npw.text)) {
        e['npw'] = l10n.pfPwRules;
      } else if (_npw.text == _cpw.text) {
        e['npw'] = l10n.pfPwDifferent;
      }
    }
    return e;
  }

  Future<void> _save() async {
    setState(() {
      _tried = true;
      _error = '';
    });
    if (_errors.isNotEmpty) return;
    setState(() => _busy = true);
    final pw = _npw.text.isNotEmpty;
    final body = <String, dynamic>{
      'name': _fn.text.trim(),
      'last_name': _ln.text.trim(),
      'phone': '+212${_ph.text.replaceAll(RegExp(r'\D'), '')}',
      if (_cin.text.trim().isNotEmpty) 'cin': _cin.text.trim().toUpperCase(),
      if (pw) 'password': _npw.text,
      if (pw) 'current_password': _cpw.text,
    };
    // Chargement pendant l'enregistrement
    showTpLoader(context);
    final r = await PfApi.update(widget.token, body);
    if (!mounted) return;
    Navigator.of(context, rootNavigator: true).pop(); // ferme le chargement
    setState(() => _busy = false);
    if (!r.ok) {
      setState(() => _error = r.message);
      await showTpDialog(context, title: l10n.pfErrSave, message: r.message);
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_name', _fn.text.trim());
    await prefs.setString('user_last_name', _ln.text.trim());
    if (!mounted) return;
    final msg = pw ? l10n.pfSavedWithPw : l10n.pfSaved;
    // Réponse OK dans un modal ; le bouton ramène au profil, qui se recharge
    await showTpDialog(
      context,
      kind: TpDialogKind.success,
      title: msg,
      message: r.message.isNotEmpty && r.message != msg ? r.message : null,
      dismissible: false,
      primaryLabel: l10n.ok,
    );
    if (!mounted) return;
    Navigator.pop(context, msg);
  }

  Widget _pwField(String id, String label, TextEditingController c, String hint, String? err) => PfField(
        label: label,
        controller: c,
        hint: hint,
        error: err,
        obscure: !(_show[id] ?? false),
        suffix: PfEye(shown: _show[id] ?? false, onTap: () => setState(() => _show[id] = !(_show[id] ?? false))),
        onChanged: (_) => setState(() {}),
      );

  @override
  Widget build(BuildContext context) {
    final e = _tried ? _errors : const <String, String>{};
    final np = _npw.text;
    final score = (np.length >= 8 ? 1 : 0) +
        (RegExp(r'[A-Z]').hasMatch(np) ? 1 : 0) +
        (RegExp(r'\d').hasMatch(np) ? 1 : 0) +
        ((np.length >= 12 || RegExp(r'[^A-Za-z0-9]').hasMatch(np)) ? 1 : 0);
    const cols = [Color(0xFFFF8A80), tpGold, tpGold, Color(0xFF2FA36B)];
    final col = cols[(score - 1).clamp(0, 3)];
    return TpScaffold(
      body: ListView(controller: _scroll, children: [
        TpHeader(title: l10n.wpMyInfo),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            TpSh2(l10n.wpMyInfo),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(child: PfField(label: l10n.wpFirstName, controller: _fn, hint: l10n.wpFirstName, error: e['fn'], caps: TextCapitalization.words)),
              const SizedBox(width: 10),
              Expanded(child: PfField(label: l10n.wpLastName, controller: _ln, hint: l10n.wpLastName, error: e['ln'], caps: TextCapitalization.words)),
            ]),
            PfField(
              label: 'E-mail',
              controller: TextEditingController(text: (widget.profile['email'] ?? '').toString()),
              readOnly: true,
              suffix: const Icon(Icons.lock_outline_rounded, size: 16, color: tpFaint),
              noteWidget: Text.rich(
                TextSpan(children: [
                  TextSpan(text: l10n.pfEmailLocked),
                  WidgetSpan(
                    child: GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PfHelpPage())),
                      child: Text(l10n.pfContactSupport,
                          style: tpText(size: 11.5, color: Colors.white)
                              .copyWith(decoration: TextDecoration.underline, decorationColor: Colors.white)),
                    ),
                  ),
                ]),
                style: tpText(size: 11.5, color: tpFaint),
              ),
            ),
            PfField(
              label: l10n.wpPhone,
              controller: _ph,
              prefix: '+212',
              hint: '6 00 00 00 00',
              error: e['ph'],
              keyboard: TextInputType.phone,
              formatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(9)],
            ),
            PfField(
              label: 'CIN',
              controller: _cin,
              hint: l10n.pfIdCardNumber,
              error: e['cin'],
              caps: TextCapitalization.characters,
            ),
            Padding(key: _pwKey, padding: EdgeInsets.zero, child: TpSh2(l10n.pfPassword)),
            _pwField('cpw', l10n.pfCurrentPassword, _cpw, '••••••••', e['cpw']),
            _pwField('npw', l10n.pfNewPassword, _npw, l10n.pf8Chars, e['npw']),
            if (np.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Row(children: [
                  for (var i = 0; i < 4; i++)
                    Expanded(
                      child: Container(
                        height: 4,
                        margin: EdgeInsets.only(right: i < 3 ? 6 : 0),
                        decoration: BoxDecoration(
                          color: i < score ? col : const Color(0x29FFFFFF),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                ]),
              ),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(l10n.pfLeaveEmpty,
                  style: tpText(size: 11.5, color: tpFaint)),
            ),
            if (_error.isNotEmpty) TpAlert(_error),
          ]),
        ),
      ]),
      bottom: TpBottom(children: [
        Row(children: [
          Expanded(
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                height: 52,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0x59FFFFFF)),
                ),
                child: Text(l10n.wpCancel, style: tpText(size: 15, w: FontWeight.w800)),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(child: TpCta(label: l10n.pfSave, loading: _busy, onTap: _save)),
        ]),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// P4 — Sécurité
// ═══════════════════════════════════════════════════════════════
class PfSecurityPage extends StatefulWidget {
  final String token;
  final Map<String, dynamic> profile;
  const PfSecurityPage({Key? key, required this.token, required this.profile}) : super(key: key);
  @override
  State<PfSecurityPage> createState() => _PfSecurityPageState();
}

class _PfSecurityPageState extends State<PfSecurityPage> {
  final _pw = TextEditingController();
  bool _show = false, _busy = false, _done = false, _tried = false;
  String _error = '';
  String _device = '';
  String _since = '';

  // ─── Sécurité du wallet : verrou empreinte / Face ID / code (activé par défaut) ───
  bool _lockOn = true;
  bool _lockAvail = true;
  String _lockMsg = '';

  @override
  void initState() {
    super.initState();
    _loadDevice();
    Future.wait([WalletLock.enabled(), DeviceAuth.available()]).then((v) {
      if (mounted) {
        setState(() {
          _lockOn = v[0];
          _lockAvail = v[1];
        });
      }
    });
  }

  Future<void> _toggleLock() async {
    if (!_lockAvail) {
      setState(() => _lockMsg = l10n.wlUnavailable);
      return;
    }
    // Activer comme désactiver : confirmation de l'identité d'abord
    if (!await WalletLock.prompt()) return;
    final v = !_lockOn;
    await WalletLock.setEnabled(v);
    if (!mounted) return;
    setState(() {
      _lockOn = v;
      _lockMsg = v ? l10n.wlEnabled : l10n.wlDisabled;
    });
  }

  @override
  void dispose() {
    _pw.dispose();
    super.dispose();
  }

  Future<void> _loadDevice() async {
    String d = '';
    try {
      final info = DeviceInfoPlugin();
      if (Platform.isAndroid) {
        final a = await info.androidInfo;
        d = '${a.manufacturer[0].toUpperCase()}${a.manufacturer.substring(1)} ${a.model}';
      } else if (Platform.isIOS) {
        d = (await info.iosInfo).utsname.machine;
      }
    } catch (_) {}
    final prefs = await SharedPreferences.getInstance();
    final at = DateTime.tryParse(prefs.getString('login_at') ?? '');
    if (!mounted) return;
    setState(() {
      _device = d;
      _since = at == null ? '' : DateFormat('dd/MM/yyyy').format(at);
    });
  }

  Future<void> _logoutOthers() async {
    setState(() {
      _tried = true;
      _error = '';
    });
    if (_pw.text.isEmpty) return;
    setState(() => _busy = true);
    final r = await PfApi.logoutOthers(widget.token, _pw.text);
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (r.ok) {
        _done = true;
        _pw.clear();
      } else {
        _error = r.message;
      }
    });
  }

  void _deleteSheet() {
    final pw = TextEditingController();
    showTpSheet(context, builder: (ctx) {
      bool busy = false;
      String err = '';
      return StatefulBuilder(
        builder: (ctx, setS) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
          TpTitle(l10n.pfDeleteQ, size: 18),
          const SizedBox(height: 8),
          Text(
              l10n.pfDeleteText,
              style: tpText(size: 14, color: tpMuted, h: 1.5)),
          PfField(
            label: l10n.pfCurrentPassword,
            controller: pw,
            hint: l10n.pfPwToConfirm,
            obscure: true,
            error: err,
            onChanged: (_) => setS(() {}),
          ),
          const SizedBox(height: 16),
          TpCta(
            label: l10n.pfDeletePermanently,
            red: true,
            enabled: pw.text.isNotEmpty,
            loading: busy,
            onTap: () async {
              setS(() {
                busy = true;
                err = '';
              });
              final r = await PfApi.deleteAccount(widget.token, pw.text);
              if (!ctx.mounted) return;
              if (!r.ok) {
                setS(() {
                  busy = false;
                  err = r.message;
                });
                return;
              }
              Navigator.pop(ctx);
              await pfSignOut(context);
            },
          ),
          TpCta2(label: l10n.wpCancel, onTap: () => Navigator.pop(ctx)),
        ]),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final err = _tried && _pw.text.isEmpty ? l10n.pfEnterPwToConfirm : _error;
    return TpScaffold(
      body: ListView(children: [
        TpHeader(title: l10n.pfSecurity),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(l10n.pfSecurityIntro, style: tpText(size: 13, color: tpMuted)),
            WpNote(
              WpI.phone,
              '',
              rich: Text.rich(
                TextSpan(children: [
                  TextSpan(text: l10n.pfOneDevice1),
                  TextSpan(text: l10n.pfOneDevice2, style: tpText(size: 13, w: FontWeight.w800)),
                  TextSpan(text: l10n.pfOneDevice3),
                ]),
                style: tpText(size: 13, color: const Color(0xB8FFFFFF), h: 1.45),
              ),
            ),
            TpSh2(l10n.pfConnectedDevice),
            PfRow(
              icon: Icons.smartphone_rounded,
              title: _device.isEmpty ? l10n.pfThisDevice : l10n.pfDeviceThis('${_device}'),
              sub: _since.isEmpty ? l10n.pfActiveSession : l10n.pfConnectedSince('${_since}'),
              trailing: const WpPill('ACTIF'),
            ),
            // .mcard — déconnexion des autres appareils
            Container(
              margin: const EdgeInsets.only(top: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0x0DFFFFFF),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0x1AFFFFFF)),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const WpTile(Icons.logout_rounded),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(l10n.pfLogoutOthersTitle, style: tpTitleText(size: 15.5)),
                      const SizedBox(height: 4),
                      Text(l10n.pfLogoutOthersText,
                          style: tpText(size: 13, color: tpMuted, h: 1.5)),
                    ]),
                  ),
                ]),
                if (_done)
                  TpInfo(l10n.pfOthersClosed, icon: Icons.check_rounded)
                else ...[
                  PfField(
                    label: l10n.pfCurrentPassword,
                    controller: _pw,
                    hint: l10n.pfPwToConfirm,
                    obscure: !_show,
                    error: err,
                    suffix: PfEye(shown: _show, onTap: () => setState(() => _show = !_show)),
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 12),
                  TpWhiteBtn(label: l10n.pfLogoutOthersBtn, height: 48, fontSize: 14, onTap: _busy ? null : _logoutOthers),
                ],
              ]),
            ),
            TpSh2(l10n.wlSection),
            PfRow(
              icon: Icons.fingerprint_rounded,
              title: l10n.wlSettingTitle,
              sub: _lockAvail ? l10n.wlSettingText : l10n.wlUnavailable,
              trailing: Opacity(opacity: _lockAvail ? 1 : 0.4, child: WpSwitch(_lockOn && _lockAvail)),
              onTap: _toggleLock,
            ),
            if (_lockMsg.isNotEmpty) TpToast(_lockMsg),
            TpSh2(l10n.pfPassword),
            PfRow(
              icon: Icons.key_rounded,
              title: l10n.pfChangePw,
              sub: l10n.pfChangePwSub,
              onTap: () async {
                final r = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => PfInfosPage(token: widget.token, profile: widget.profile, focusPassword: true)),
                );
                if (r is String && mounted) Navigator.pop(context, r);
              },
            ),
            const SizedBox(height: 14),
            PfRow(icon: Icons.delete_outline_rounded, title: l10n.pfDeleteAccount, danger: true, onTap: _deleteSheet),
          ]),
        ),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// P5 — Notifications (préférences enregistrées sur le téléphone)
// ═══════════════════════════════════════════════════════════════
class PfNotificationsPage extends StatefulWidget {
  const PfNotificationsPage({Key? key}) : super(key: key);
  @override
  State<PfNotificationsPage> createState() => _PfNotificationsPageState();
}

class _PfNotificationsPageState extends State<PfNotificationsPage> {
  static const _defaults = {
    'push': true,
    'wa': true,
    'bill': true,
    'match': true,
    'tp': true,
    'pay': true,
    'news': false,
    'fz': true,
  };
  final Map<String, bool> _v = Map.of(_defaults);

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (!mounted) return;
      setState(() {
        for (final k in _defaults.keys) {
          _v[k] = p.getBool('notif_$k') ?? _defaults[k]!;
        }
      });
    });
  }

  bool _pushBusy = false;

  Future<void> _toggle(String k) async {
    if (k == 'push') {
      // Notifications push : branché sur Firebase + serveur (jeton déclaré / retiré)
      if (_pushBusy) return;
      final want = !(_v['push'] ?? true);
      setState(() {
        _pushBusy = true;
        _v['push'] = want;
      });
      final applied = await PushService.setEnabled(want);
      if (!mounted) return;
      setState(() {
        _pushBusy = false;
        _v['push'] = applied;
      });
      if (want && !applied) {
        // Autorisation refusée dans le téléphone
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(l10n.ntPermissionDenied),
        ));
      }
      return;
    }
    setState(() => _v[k] = !(_v[k] ?? false));
    final p = await SharedPreferences.getInstance();
    await p.setBool('notif_$k', _v[k]!);
  }

  Widget _row(String k, IconData i, String t, String s) =>
      PfRow(icon: i, title: t, sub: s, trailing: WpSwitch(_v[k] ?? false), onTap: () => _toggle(k));

  @override
  Widget build(BuildContext context) => TpScaffold(
        body: ListView(children: [
          TpHeader(title: l10n.pfNotifications),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              TpSh2(l10n.pfChannels),
              _row('push', Icons.notifications_none_rounded, l10n.pfPush, l10n.pfOnThisPhone),
              // Seul réglage gardé : notifications push sur ce téléphone
            ]),
          ),
        ]),
      );
}

// ═══════════════════════════════════════════════════════════════
// P10 — Aide et contact
// ═══════════════════════════════════════════════════════════════
class PfHelpPage extends StatefulWidget {
  final String? organizationId;
  final String? token;
  const PfHelpPage({Key? key, this.organizationId, this.token}) : super(key: key);
  @override
  State<PfHelpPage> createState() => _PfHelpPageState();
}

class _PfHelpPageState extends State<PfHelpPage> {
  int _open = -1;
  String _toast = '';

  List<List<String>> get _faq => [
        [
          l10n.pfFaq1Q,
          l10n.pfFaq1A
        ],
        [
          l10n.pfFaq2Q,
          l10n.pfFaq2A
        ],
        [
          l10n.pfFaq3Q,
          l10n.pfFaq3A
        ],
        [
          l10n.pfFaq4Q2,
          l10n.pfFaq4A2
        ],
        [
          l10n.pfFaq5Q,
          l10n.pfFaq5A
        ],
      ];

  Future<void> _contact(String kind) async {
    if (kind == 'bot') {
      // Même parcours que l'accueil : support activé ? → chatbot ('/chatbot'), sinon message
      setState(() => _toast = '');
      final on = await pfSupportActivated();
      if (!mounted) return;
      if (!on) {
        setState(() => _toast = '${l10n.supportUnavailableTitle} ${l10n.supportUnavailableMessage}');
        return;
      }
      String? token = widget.token;
      if (token == null || token.isEmpty) token = await TokenStore.read();
      if (!mounted) return;
      Navigator.pushNamed(context, '/chatbot', arguments: {'token': token ?? '', 'organizationId': widget.organizationId});
      return;
    }
    final target = kind == 'wa' ? kSupportWhatsApp : kSupportEmail;
    if (target.isEmpty) {
      setState(() => _toast = l10n.pfContactSoon);
      return;
    }
    if (kind == 'wa') {
      // WhatsApp avec le message prérempli ; repli sur wa.me (navigateur) si l'app n'est pas installée
      final text = Uri.encodeComponent(l10n.pfWaMessage);
      final app = Uri.parse('whatsapp://send?phone=$target&text=$text');
      final web = Uri.parse('https://wa.me/$target?text=$text');
      try {
        if (await launchUrl(app, mode: LaunchMode.externalApplication)) return;
      } catch (_) {}
      await launchUrl(web, mode: LaunchMode.externalApplication);
      return;
    }
    await launchUrl(Uri(scheme: 'mailto', path: target), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    Widget card(String k, IconData i, String t, String s) => Expanded(
          child: GestureDetector(
            onTap: () => _contact(k),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: const Color(0x0DFFFFFF),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0x1AFFFFFF)),
              ),
              child: Column(children: [
                Icon(i, size: 24, color: Colors.white),
                const SizedBox(height: 6),
                Text(t, style: tpText(size: 13.5, w: FontWeight.w800)),
                const SizedBox(height: 2),
                Text(s, style: tpText(size: 11, color: tpMuted)),
              ]),
            ),
          ),
        );
    return TpScaffold(
      body: ListView(children: [
        TpHeader(title: l10n.pfHelpContact),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              // Ordre : Assistant · E-mail · WhatsApp
              card('bot', Icons.support_agent_rounded, l10n.cbAssistant, l10n.pfImmediate),
              const SizedBox(width: 8),
              card('mail', Icons.mail_outline_rounded, 'E-mail', l10n.pfWithin48h),
              const SizedBox(width: 8),
              card('wa', Icons.chat_outlined, l10n.pfWhatsapp, l10n.pfReplyDaytime),
            ]),
            if (_toast.isNotEmpty) TpToast(_toast),
            TpSh2(l10n.pfFaq),
            for (var i = 0; i < _faq.length; i++)
              Container(
                margin: const EdgeInsets.only(top: 8),
                decoration: BoxDecoration(
                  color: _open == i ? const Color(0x0DFFFFFF) : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0x1AFFFFFF)),
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  InkWell(
                    onTap: () => setState(() => _open = _open == i ? -1 : i),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(children: [
                        Expanded(child: Text(_faq[i][0], style: tpText(size: 14, w: FontWeight.w800))),
                        Icon(_open == i ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                            color: Colors.white),
                      ]),
                    ),
                  ),
                  if (_open == i)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                      child: Text(_faq[i][1], style: tpText(size: 13, color: tpMuted, h: 1.5)),
                    ),
                ]),
              ),
          ]),
        ),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// P6 — Déjà connecté sur un autre téléphone (après « Se connecter »)
// ═══════════════════════════════════════════════════════════════
class PfAlreadyConnectedPage extends StatelessWidget {
  final String? serverMessage;
  const PfAlreadyConnectedPage({Key? key, this.serverMessage}) : super(key: key);

  @override
  Widget build(BuildContext context) => TpScaffold(
        body: ListView(padding: const EdgeInsets.fromLTRB(24, 70, 24, 20), children: [
          Center(
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(color: tpGold.withOpacity(0.14), shape: BoxShape.circle),
              child: const Icon(Icons.smartphone_rounded, size: 32, color: tpGold),
            ),
          ),
          const SizedBox(height: 18),
          Text(l10n.pfAlreadyTitle,
              textAlign: TextAlign.center, style: tpTitleText(size: 22).copyWith(height: 1.25)),
          const SizedBox(height: 10),
          Text(l10n.pfAlreadyText,
              textAlign: TextAlign.center, style: tpText(size: 14, color: tpMuted, h: 1.5)),
          if (serverMessage != null && serverMessage!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(serverMessage!, textAlign: TextAlign.center, style: tpText(size: 12.5, color: tpFaint)),
            ),
          WpNote(WpI.info,
              l10n.pfAlreadyNote),
        ]),
        bottom: TpBottom(children: [
          TpCta(label: l10n.pfRetryLogin, onTap: () => Navigator.pop(context, 'retry')),
          TpCta2(label: l10n.pfForgotPw, onTap: () => Navigator.pop(context, 'forgot')),
        ]),
      );
}

// ═══════════════════════════════════════════════════════════════
// P7 — Déconnecté par un autre téléphone (à l'ouverture de l'app)
// ═══════════════════════════════════════════════════════════════
class PfSessionEndedPage extends StatelessWidget {
  const PfSessionEndedPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) => TpScaffold(
        body: ListView(padding: const EdgeInsets.fromLTRB(24, 70, 24, 20), children: [
          Center(
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(color: tpErr.withOpacity(0.14), shape: BoxShape.circle),
              child: const Icon(Icons.logout_rounded, size: 32, color: tpErr),
            ),
          ),
          const SizedBox(height: 18),
          Text(l10n.pfSignedOutTitle, textAlign: TextAlign.center, style: tpTitleText(size: 22).copyWith(height: 1.25)),
          const SizedBox(height: 10),
          Text(l10n.pfSignedOutText,
              textAlign: TextAlign.center, style: tpText(size: 14, color: tpMuted, h: 1.5)),
          TpAlert(l10n.pfNotYou),
        ]),
        bottom: TpBottom(children: [
          TpCta(label: l10n.pfSignInAgain, onTap: () => pfSignOut(context, toLogin: true)),
        ]),
      );
}

// ═══════════════════════════════════════════════════════════════
// Routes nommées : charge le profil si l'appelant ne le fournit pas
// ═══════════════════════════════════════════════════════════════
class PfLoader extends StatefulWidget {
  final String token;
  final Map<String, dynamic>? profile;
  final Widget Function(Map<String, dynamic> profile) builder;
  const PfLoader({Key? key, required this.token, this.profile, required this.builder}) : super(key: key);
  @override
  State<PfLoader> createState() => _PfLoaderState();
}

class _PfLoaderState extends State<PfLoader> {
  Map<String, dynamic>? _p;

  @override
  void initState() {
    super.initState();
    _p = widget.profile;
    if (_p == null) {
      PfApi.profile(widget.token).then((r) {
        if (!mounted) return;
        if (r.code == 401) {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const PfSessionEndedPage()));
          return;
        }
        setState(() => _p = r.map);
      });
    }
  }

  @override
  Widget build(BuildContext context) => _p == null
      ? const TpScaffold(body: Center(child: CircularProgressIndicator(color: Colors.white)))
      : widget.builder(_p!);
}

// ═══════════════════════════════════════════════════════════════
// P12 — Conditions et confidentialité (CGU / CGV, données personnelles)
// ═══════════════════════════════════════════════════════════════
class PfTermsPage extends StatefulWidget {
  const PfTermsPage({Key? key}) : super(key: key);
  @override
  State<PfTermsPage> createState() => _PfTermsPageState();
}

class _PfTermsPageState extends State<PfTermsPage> {
  late final List<GlobalKey> _keys = List.generate(_sections.length, (_) => GlobalKey());
  String _toast = '';

  /// [titre, paragraphes]. Un paragraphe « 1-1 Titre. texte » affiche « 1-1 Titre. » en gras ;
  /// une ligne commençant par « • » est une puce.
  List<List<Object>> get _sections => [
        [
          l10n.pfCguPreamble,
          [
            l10n.pfCguP0,
          ]
        ],
        [
          l10n.pfCgu1,
          [
            l10n.pfCgu1a,
            l10n.pfCgu1b,
            l10n.pfCgu1c,
          ]
        ],
        [
          l10n.pfCgu2,
          [
            l10n.pfCgu2a,
            l10n.pfCgu2b,
            l10n.pfCgu2c,
            l10n.pfCgu2d,
          ]
        ],
        [
          l10n.pfCgu3,
          [
            l10n.pfCgu3a,
            l10n.pfCgu3b,
            l10n.pfCgu3c,
            l10n.pfCgu3d,
            l10n.pfCgu3e,
          ]
        ],
        [
          l10n.pfCgu4,
          [
            l10n.pfCgu4a,
          ]
        ],
        [
          l10n.pfCgu5,
          [
            l10n.pfCgu5a,
            l10n.pfCgu5b,
            l10n.pfCgu5c,
            l10n.pfCgu5d,
            l10n.pfCgu5e,
            l10n.pfCgu5f,
            l10n.pfCgu5g,
            l10n.pfCgu5h,
          ]
        ],
        [
          l10n.pfCgu6,
          [
            l10n.pfCgu6a,
          ]
        ],
        [
          l10n.pfCgu7,
          [
            l10n.pfCgu7a,
            l10n.pfCgu7b,
            l10n.pfCgu7c,
          ]
        ],
        [
          l10n.pfCgu8,
          [
            l10n.pfCgu8a,
            l10n.pfCgu8b,
            l10n.pfCgu8c,
            l10n.pfCgu8d,
          ]
        ],
        [
          l10n.pfCgu9,
          [
            l10n.pfCgu9a,
            l10n.pfCgu9b,
            l10n.pfCgu9c,
          ]
        ],
      ];

  Widget _para(String p) {
    final style = tpText(size: 14, color: const Color(0xD1FFFFFF), h: 1.6);
    if (p.startsWith('• ')) {
      return Padding(
        padding: const EdgeInsetsDirectional.only(start: 14, top: 4),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('•  ', style: style),
          Expanded(child: Text(p.substring(2), style: style)),
        ]),
      );
    }
    // « 1-1 Titre. » en gras
    final m = RegExp(r'^(\d+-\d+ [^.]+\.)\s').firstMatch(p);
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: m == null
          ? Text(p, style: style)
          : Text.rich(
              TextSpan(children: [
                TextSpan(text: m.group(1), style: style.copyWith(color: Colors.white, fontWeight: FontWeight.w800)),
                TextSpan(text: p.substring(m.group(1)!.length)),
              ]),
              style: style,
            ),
    );
  }

  Future<void> _pdf() async {
    if (kTermsPdfUrl.isEmpty) {
      setState(() => _toast = l10n.pfTermsPdfSoon);
      return;
    }
    await launchUrl(Uri.parse(kTermsPdfUrl), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final secs = _sections;
    return TpScaffold(
      body: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          TpHeader(
            title: l10n.pfTerms,
            trailing: TextButton.icon(
              onPressed: _pdf,
              icon: const Icon(Icons.ios_share_rounded, size: 15, color: Colors.white),
              label: Text('PDF', style: tpText(size: 12.5, w: FontWeight.w700)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 110), // bas : 50 + 60 px
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              TpTitle(l10n.pfTermsTitle, size: 20),
              const SizedBox(height: 6),
              Text(l10n.pfTermsDate, style: tpText(size: 12.5, color: tpMuted)),
              if (_toast.isNotEmpty) TpToast(_toast),
              // .toc — sommaire
              Container(
                margin: const EdgeInsets.only(top: 16),
                padding: const EdgeInsets.symmetric(vertical: 6),
                decoration: BoxDecoration(
                  color: tpCard,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: tpLine),
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  for (var i = 0; i < secs.length; i++)
                    InkWell(
                      onTap: () {
                        final c = _keys[i].currentContext;
                        if (c != null) {
                          Scrollable.ensureVisible(c, duration: const Duration(milliseconds: 350), curve: Curves.easeOut);
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                        child: Text(secs[i][0] as String,
                            style: tpText(size: 13.5, w: FontWeight.w600, color: const Color(0xD9FFFFFF))),
                      ),
                    ),
                ]),
              ),
              for (var i = 0; i < secs.length; i++) ...[
                Padding(
                  key: _keys[i],
                  padding: const EdgeInsets.only(top: 26, bottom: 4),
                  child: Text(secs[i][0] as String, style: tpTitleText(size: 15.5)),
                ),
                for (final p in (secs[i][1] as List).cast<String>()) _para(p),
              ],
              const SizedBox(height: 24),
              Text(l10n.pfTermsQuestion, style: tpText(size: 14, color: tpMuted, h: 1.6)),
            ]),
          ),
        ]),
      ),
    );
  }
}
