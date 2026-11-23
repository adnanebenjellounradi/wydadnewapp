// ═══════════════════════════════════════════════════════════════
// P1 — Profil (maquette WAC-Profil.html)
//   Classe EditProfilePage conservée : route '/editProfile' (HomePage, index 3)
// ═══════════════════════════════════════════════════════════════
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '/bottomnavigation.dart';
import '../wallet/wp_ui.dart';
import 'pf_common.dart';
import 'profile_pages.dart';
import '../l10n/l10n_global.dart';

class EditProfilePage extends StatefulWidget {
  final String token;
  final VoidCallback toggleTheme;
  final Function(String) setLanguage;
  final bool isDarkMode;
  final String currentLocale;

  const EditProfilePage({
    Key? key,
    required this.token,
    required this.toggleTheme,
    required this.setLanguage,
    required this.isDarkMode,
    required this.currentLocale,
  }) : super(key: key);

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  Map<String, dynamic> _p = {};
  bool _loading = true;
  String _toast = '';
  String _version = '';
  String? _orgId;
  late String _locale = widget.currentLocale;

  static const _langs = {'fr': 'Français', 'ar': 'العربية', 'en': 'English'};

  @override
  void initState() {
    super.initState();
    _load();
    PackageInfo.fromPlatform().then((i) {
      if (mounted) setState(() => _version = i.version);
    }).catchError((_) {});
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() => _orgId = p.getString('organizationId'));
    });
  }

  @override
  void didUpdateWidget(EditProfilePage old) {
    super.didUpdateWidget(old);
    if (old.currentLocale != widget.currentLocale) _locale = widget.currentLocale;
  }

  Future<void> _load() async {
    final r = await PfApi.profile(widget.token);
    if (!mounted) return;
    if (r.code == 401) {
      // Session fermée (ex. compte ouvert sur un autre téléphone) → P7
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const PfSessionEndedPage()));
      return;
    }
    setState(() {
      _loading = false;
      if (r.ok) {
        _p = r.map;
      } else {
        _toast = r.message;
      }
    });
  }

  String get _fn => (_p['name'] ?? '').toString();
  String get _ln => (_p['last_name'] ?? '').toString();
  String get _mail => (_p['email'] ?? '').toString();

  void _say(String t) {
    setState(() => _toast = t);
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted && _toast == t) setState(() => _toast = '');
    });
  }

  Future<void> _open(Widget page) async {
    final r = await Navigator.push(context, MaterialPageRoute(builder: (_) => page));
    if (r is String && r.isNotEmpty) _say(r);
    _load();
  }

  // ─── P9 — Langue ───
  void _langSheet() {
    showTpSheet(context, builder: (ctx) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        TpTitle(l10n.pfAppLanguage, size: 18),
        const SizedBox(height: 8),
        for (final e in _langs.entries)
          InkWell(
            onTap: () {
              Navigator.pop(ctx);
              setState(() => _locale = e.key);
              widget.setLanguage(e.key);
              _say(e.key == 'ar'
                  ? l10n.pfLangArabic
                  : l10n.pfLangX('${e.value}'));
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(children: [
                TpRadio(_locale == e.key),
                const SizedBox(width: 12),
                Text(e.value, style: tpText(size: 15, w: FontWeight.w800)),
              ]),
            ),
          ),
        const SizedBox(height: 8),
        Text(l10n.pfArabicRtl, style: tpText(size: 12.5, color: tpMuted, h: 1.45)),
      ]);
    });
  }

  // ─── P11 — Se déconnecter ───
  void _logoutSheet() {
    showTpSheet(context, builder: (ctx) {
      bool busy = false;
      return StatefulBuilder(
        builder: (ctx, setS) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
          TpTitle(l10n.pfLogoutQ, size: 18),
          const SizedBox(height: 8),
          Text(
              l10n.pfLogoutText,
              style: tpText(size: 14, color: tpMuted, h: 1.5)),
          const SizedBox(height: 16),
          TpCta(
            label: l10n.pfSignMeOut,
            loading: busy,
            onTap: () async {
              setS(() => busy = true);
              await PfApi.logout(widget.token);
              if (!ctx.mounted) return;
              Navigator.pop(ctx);
              await pfSignOut(context);
            },
          ),
          TpCta2(label: l10n.wpCancel, onTap: () => Navigator.pop(ctx)),
        ]),
      );
    });
  }

  Future<void> _terms() async {
    _open(const PfTermsPage());
  }

  void _nav(int i) {
    final route = {0: '/events', 1: '/boutique', 2: '/acceuil'}[i];
    if (route == null) return;
    Navigator.pushNamed(context, route, arguments: {'token': widget.token, 'organizationId': _orgId});
  }

  @override
  Widget build(BuildContext context) {
    final name = '$_fn $_ln'.trim();
    return Scaffold(
      backgroundColor: tpBg3,
      body: Stack(children: [
        const Positioned.fill(child: TpBackground()),
        SafeArea(
          bottom: false,
          child: _loading
              ? const Center(child: CircularProgressIndicator(color: Colors.white))
              : RefreshIndicator(
                  color: tpBrand,
                  onRefresh: _load,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 150),
                    children: [
                      Text(l10n.pfProfile, style: tpTitleText(size: 26)),
                      if (_toast.isNotEmpty) TpToast(_toast),
                      const SizedBox(height: 16),
                      // .who2
                      Row(children: [
                        WpAvatar(pfInitials(_fn, _ln).isEmpty ? 'W' : pfInitials(_fn, _ln), big: true),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(name.isEmpty ? l10n.tpSupporter : name, style: tpTitleText(size: 17)),
                            const SizedBox(height: 3),
                            if (_mail.isNotEmpty) Text(_mail, style: tpText(size: 12.5, color: tpMuted)),
                          ]),
                        ),
                      ]),
                      const SizedBox(height: 16),
                      // .shbtn
                      GestureDetector(
                        onTap: () => _open(PfQrPage(token: widget.token, profile: _p)),
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(colors: [Color(0xFFC21A24), tpBrand]),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                            const Icon(Icons.qr_code_2_rounded, color: Colors.white, size: 20),
                            const SizedBox(width: 8),
                            Text(l10n.pfShareProfile, style: tpText(size: 15, w: FontWeight.w800)),
                          ]),
                        ),
                      ),
                      TpSh2(l10n.wpMyAccount),
                      PfRow(
                        icon: Icons.person_outline_rounded,
                        title: l10n.wpMyInfo,
                        sub: l10n.pfInfoSub,
                        onTap: () => _open(PfInfosPage(token: widget.token, profile: _p)),
                      ),
                      PfRow(
                        icon: Icons.verified_user_outlined,
                        title: l10n.pfSecurity,
                        sub: l10n.pfSecuritySub,
                        onTap: () => _open(PfSecurityPage(token: widget.token, profile: _p)),
                      ),
                      TpSh2(l10n.pfPreferences),
                      PfRow(
                        icon: Icons.notifications_none_rounded,
                        title: l10n.pfNotifications,
                        sub: l10n.pfPushWhatsapp,
                        onTap: () => _open(const PfNotificationsPage()),
                      ),
                      PfRow(icon: Icons.language_rounded, title: l10n.pfLanguage, sub: _langs[_locale] ?? 'Français', onTap: _langSheet),
                      TpSh2(l10n.pfHelp),
                      PfRow(
                        icon: Icons.help_outline_rounded,
                        title: l10n.pfHelpContact,
                        sub: l10n.pfHelpSub,
                        onTap: () => _open(PfHelpPage(organizationId: _orgId, token: widget.token)),
                      ),
                      PfRow(icon: Icons.description_outlined, title: l10n.pfTerms, sub: l10n.pfTermsSub, onTap: _terms),
                      const SizedBox(height: 6),
                      PfRow(icon: Icons.logout_rounded, title: l10n.pfLogout, danger: true, onTap: _logoutSheet),
                      const SizedBox(height: 18),
                      Center(
                        child: Text(_version.isEmpty ? l10n.pfAppWac : l10n.pfAppVersion('${_version}'),
                            style: tpText(size: 12, color: tpFaint)),
                      ),
                    ],
                  ),
                ),
        ),
        Positioned(
          left: 16,
          right: 16,
          bottom: 60,
          child: CustomBottomNavigation(
            currentIndex: 3,
            token: widget.token,
            organizationId: _orgId,
            onTap: _nav,
          ),
        ),
      ]),
    );
  }
}
