// ═══════════════════════════════════════════════════════════════
// Profil WAC — API, session et composants partagés (maquette WAC-Profil)
//   GET  /api/customer/profile
//   POST /api/customer/profile/update        {name, last_name, phone, cin, password?, current_password?}
//   POST /api/customer/logout
//   POST /api/customer/logout-other-devices  {password}
//   POST /api/customer/delete-account        {password, confirmation: "DELETE"}
// ═══════════════════════════════════════════════════════════════
import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../wallet/wp_ui.dart';
import 'login.dart';
import '../l10n/l10n_global.dart';

const String _pfBase = 'https://ticketing.ma/api/customer';

/// Contacts du support (à renseigner) — vides = bouton « bientôt disponible »
const String kSupportWhatsApp = '212703177060'; // support WhatsApp (sans +)
const String kSupportEmail = 'contact@wydadticketing.com'; // service client (CGU 8-3)
const String kTermsPdfUrl = ''; // version PDF des conditions (bouton « PDF » de P12)

class PfRes {
  final bool ok;
  final int code;
  final String message;
  final dynamic data;
  const PfRes(this.ok, this.code, this.message, this.data);
  Map<String, dynamic> get map => data is Map ? Map<String, dynamic>.from(data) : <String, dynamic>{};
}

class PfApi {
  static Map<String, String> _h(String t) =>
      {'Authorization': 'Bearer $t', 'Content-Type': 'application/json', 'Accept': 'application/json'};

  static Future<PfRes> _run(Future<http.Response> req, String fallback) async {
    try {
      final r = await req.timeout(const Duration(seconds: 25));
      dynamic b;
      try {
        b = jsonDecode(r.body);
      } catch (_) {}
      final m = b is Map ? b : const {};
      final ok = r.statusCode >= 200 && r.statusCode < 300 && m['success'] != false;
      String msg = (m['message'] ?? '').toString();
      final errs = m['errors'];
      if (!ok && errs is Map && errs.isNotEmpty) {
        final f = errs.values.first;
        msg = f is List && f.isNotEmpty ? f.first.toString() : f.toString();
      }
      if (!ok && msg.isEmpty) msg = fallback;
      return PfRes(ok, r.statusCode, msg, m['data']);
    } on TimeoutException {
      return PfRes(false, 0, l10n.wpErrServer, null);
    } catch (_) {
      return PfRes(false, 0, l10n.wpErrNetwork, null);
    }
  }

  static Future<PfRes> profile(String t) =>
      _run(http.get(Uri.parse('$_pfBase/profile'), headers: _h(t)), l10n.pfErrLoad);

  static Future<PfRes> update(String t, Map<String, dynamic> body) =>
      _run(http.post(Uri.parse('$_pfBase/profile/update'), headers: _h(t), body: jsonEncode(body)),
          l10n.pfErrSave);

  static Future<PfRes> logout(String t) =>
      _run(http.post(Uri.parse('$_pfBase/logout'), headers: _h(t)), l10n.wpErrLogout);

  static Future<PfRes> logoutOthers(String t, String password) => _run(
      http.post(Uri.parse('$_pfBase/logout-other-devices'), headers: _h(t), body: jsonEncode({'password': password})),
      l10n.pfErrLogoutOthers);

  static Future<PfRes> deleteAccount(String t, String password) => _run(
      http.post(Uri.parse('$_pfBase/delete-account'),
          headers: _h(t), body: jsonEncode({'password': password, 'confirmation': 'DELETE'})),
      l10n.pfErrDelete);
}

/// Support (chatbot) activé ? — même source que l'accueil (isactivatedsupport)
Future<bool> pfSupportActivated() async {
  try {
    final uri = Uri.parse('https://quizzbackoff.ma/api/public/organisation/5')
        .replace(queryParameters: {'mobileApp': 'true', 'unique_id': 'dsqqqqqlkkkkljlkwwwwwww'});
    final r = await http.get(uri).timeout(const Duration(seconds: 13));
    if (r.statusCode != 200) return true;
    final d = jsonDecode(r.body);
    if (d is Map && d['success'] == true && d['data'] is Map) return d['data']['isactivatedsupport'] == true;
  } catch (_) {}
  return true; // en cas d'erreur réseau, on laisse le chatbot gérer
}

/// Vide la session puis relance l'app depuis l'écran de chargement (loading.dart, route '/').
/// [toLogin] : va directement à l'écran de connexion (ex. « Se reconnecter » après session expirée).
Future<void> pfSignOut(BuildContext context, {bool toLogin = false}) async {
  final prefs = await SharedPreferences.getInstance();
  final locale = prefs.getString('locale');
  await prefs.clear();
  if (locale != null) await prefs.setString('locale', locale);
  if (!context.mounted) return;
  final nav = Navigator.of(context, rootNavigator: true);
  if (toLogin) {
    nav.pushAndRemoveUntil(MaterialPageRoute(builder: (_) => LoginPage()), (r) => false);
  } else {
    nav.pushNamedAndRemoveUntil('/', (r) => false);
  }
}

String pfInitials(String fn, String ln) =>
    '${fn.isNotEmpty ? fn[0] : ''}${ln.isNotEmpty ? ln[0] : ''}'.toUpperCase();

/// Rangée de liste (.row) avec tuile, titre, sous-titre et chevron
class PfRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? sub;
  final VoidCallback? onTap;
  final Widget? trailing;
  final bool danger;
  const PfRow({Key? key, required this.icon, required this.title, this.sub, this.onTap, this.trailing, this.danger = false})
      : super(key: key);
  @override
  Widget build(BuildContext context) {
    final c = danger ? tpErr : Colors.white;
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13),
        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0x14FFFFFF)))),
        child: Row(children: [
          WpTile(icon, color: c, bg: danger ? tpErr.withOpacity(0.12) : null),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: tpText(size: 15, w: FontWeight.w800, color: c)),
              if (sub != null && sub!.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(sub!, maxLines: 2, overflow: TextOverflow.ellipsis, style: tpText(size: 12.5, color: tpMuted)),
              ],
            ]),
          ),
          const SizedBox(width: 8),
          trailing ?? (danger ? const SizedBox.shrink() : const Icon(Icons.chevron_right_rounded, size: 20, color: Color(0xCCFFFFFF))),
        ]),
      ),
    );
  }
}

/// Champ de formulaire (.fl) avec message d'erreur sous le champ
class PfField extends StatelessWidget {
  final String label;
  final TextEditingController? controller;
  final String hint;
  final String? error;
  final String? note;
  final bool readOnly;
  final bool obscure;
  final Widget? suffix;
  final String? prefix;
  final TextInputType? keyboard;
  final List<TextInputFormatter>? formatters;
  final TextCapitalization caps;
  final ValueChanged<String>? onChanged;
  final Widget? noteWidget;
  const PfField({
    Key? key,
    required this.label,
    this.controller,
    this.hint = '',
    this.error,
    this.note,
    this.readOnly = false,
    this.obscure = false,
    this.suffix,
    this.prefix,
    this.keyboard,
    this.formatters,
    this.caps = TextCapitalization.none,
    this.onChanged,
    this.noteWidget,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bad = error != null && error!.isNotEmpty;
    OutlineInputBorder b(Color c) =>
        OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: c, width: 1.2));
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: tpText(size: 12, w: FontWeight.w700, color: const Color(0xB8FFFFFF))),
        const SizedBox(height: 6),
        Row(children: [
          if (prefix != null) ...[
            Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0x0FFFFFFF),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0x29FFFFFF)),
              ),
              child: Text(prefix!, style: tpText(size: 15, w: FontWeight.w700)),
            ),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: TextField(
              controller: controller,
              readOnly: readOnly,
              obscureText: obscure,
              keyboardType: keyboard,
              inputFormatters: formatters,
              textCapitalization: caps,
              onChanged: onChanged,
              cursorColor: Colors.white,
              style: tpText(size: 15, color: readOnly ? tpMuted : Colors.white),
              decoration: InputDecoration(
                isDense: true,
                hintText: hint,
                hintStyle: tpText(size: 15, color: const Color(0x59FFFFFF)),
                filled: true,
                fillColor: readOnly ? const Color(0x08FFFFFF) : const Color(0x0FFFFFFF),
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
                enabledBorder: b(bad ? tpErr : const Color(0x29FFFFFF)),
                focusedBorder: b(bad ? tpErr : Colors.white),
                suffixIcon: suffix,
              ),
            ),
          ),
        ]),
        if (bad)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(error!, style: tpText(size: 12, color: tpErr)),
          ),
        if (noteWidget != null) Padding(padding: const EdgeInsets.only(top: 6), child: noteWidget),
        if (note != null && noteWidget == null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(note!, style: tpText(size: 11.5, color: tpFaint)),
          ),
      ]),
    );
  }
}

/// Bouton « œil » pour afficher / masquer un mot de passe
class PfEye extends StatelessWidget {
  final bool shown;
  final VoidCallback onTap;
  const PfEye({Key? key, required this.shown, required this.onTap}) : super(key: key);
  @override
  Widget build(BuildContext context) => IconButton(
        onPressed: onTap,
        icon: Icon(shown ? Icons.visibility_off_outlined : Icons.visibility_outlined,
            size: 19, color: shown ? Colors.white : const Color(0x8CFFFFFF)),
      );
}
