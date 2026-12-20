// Mise à jour requise : vérifiée AVANT tout écran (même avant la vidéo de lancement).
//   Réglage : app_version de GET ticketing.ma/api/customer/organization-setting?organization_id=20
//   Bloquant si la version installée est différente de app_version (comparaison directe des textes).
//   Serveur injoignable (4 s) → dernière valeur connue (préférences).
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'ticketplace/tp_ui.dart';
import 'l10n/l10n_global.dart';

class AppGate {
  static String _installed = '';

  /// Version de l'appli installée sur le téléphone (pubspec : version), ex. « 28.0.0 »
  static Future<String> installedVersion() async {
    if (_installed.isEmpty) {
      try {
        _installed = (await PackageInfo.fromPlatform()).version;
      } catch (_) {}
    }
    return _installed;
  }

  static String currentVersion = '';
  static String requiredVersion = '';

  /// Maintenance : isOnMaintenance (booléen) de organization-setting (ticketing.ma). Absent → false
  static bool maintenance = false;

  static bool _bool(dynamic v) => v == true || v == 1 || ['true', '1'].contains(v?.toString().trim().toLowerCase());
  static String packageName = '';


  /// « 28.0.0 » vs « 28.1 » → −1 / 0 / 1
  static int compareVersions(String a, String b) {
    List<int> p(String v) =>
        v.trim().toLowerCase().replaceFirst(RegExp(r'^v'), '').split(RegExp(r'[.+-]')).map((x) => int.tryParse(x) ?? 0).toList();
    final x = p(a), y = p(b);
    for (var i = 0; i < 3; i++) {
      final d = (i < x.length ? x[i] : 0) - (i < y.length ? y[i] : 0);
      if (d != 0) return d < 0 ? -1 : 1;
    }
    return 0;
  }

  /// true → n'afficher QUE l'écran « Mise à jour requise »
  static Future<bool> updateRequired() async {
    try {
      final info = await PackageInfo.fromPlatform();
      // Version complète « 1.0.0+27 » (version + numéro de build du pubspec)
      currentVersion = info.buildNumber.trim().isEmpty ? info.version : '${info.version}+${info.buildNumber.trim()}';
      packageName = info.packageName;
    } catch (_) {}
    final prefs = await SharedPreferences.getInstance();
    String req = prefs.getString('app_version_required') ?? '';
    maintenance = prefs.getBool('is_on_maintenance') ?? false;
    try {
      final r = await http
          .get(Uri.parse('https://ticketing.ma/api/customer/organization-setting?organization_id=20'),
              headers: {'Accept': 'application/json'})
          .timeout(const Duration(seconds: 4));
      if (r.statusCode == 200) {
        final b = jsonDecode(r.body);
        final d = b is Map ? b['data'] : null;
        if (b is Map && b['success'] == true && d is Map) {
          req = (d['app_version'] ?? '').toString().trim();
          await prefs.setString('app_version_required', req);
          maintenance = _bool(d['isOnMaintenance']);
          await prefs.setBool('is_on_maintenance', maintenance);
        }
      }
    } catch (_) {} // réseau : on garde la dernière valeur connue
    requiredVersion = req;
    return isOlder(currentVersion, req);
  }

  /// Mise à jour obligatoire si la version installée est DIFFÉRENTE de app_version
  /// (comparaison directe des textes, ex. « 28.0.0 » ≠ « 27 »). app_version vide ou version inconnue → non
  static bool isOlder(String current, String required) {
    final req = required.trim(), cur = current.trim();
    if (req.isEmpty || cur.isEmpty) return false;
    // app_version avec « + » (ex. 1.0.0+27) → on compare version + build ;
    // sans « + » (ex. 1.0.0) → on compare seulement la version
    return req.contains('+') ? cur != req : cur.split('+').first != req;
  }
}

/// Écran plein écran, seul affiché quand une mise à jour est requise (retour désactivé)
class AppUpdateRequiredPage extends StatelessWidget {
  const AppUpdateRequiredPage({Key? key}) : super(key: key);

  Future<void> _openStore(BuildContext context) async {
    final id = AppGate.packageName.isNotEmpty ? AppGate.packageName : 'ma.wydad.ticketing';
    final ok = Platform.isAndroid &&
        (await launchUrl(Uri.parse('market://details?id=$id'), mode: LaunchMode.externalApplication).catchError((_) => false) ||
            await launchUrl(Uri.parse('https://play.google.com/store/apps/details?id=$id'),
                    mode: LaunchMode.externalApplication)
                .catchError((_) => false));
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.updateOpenStore)));
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
        canPop: false,
        child: Scaffold(
          backgroundColor: const Color(0xFF120104),
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF4A0710), Color(0xFF23030A), Color(0xFF120104)],
                stops: [0.0, 0.3, 1.0],
              ),
            ),
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Container(
                      width: 68,
                      height: 68,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.12),
                        border: Border.all(color: Colors.white.withOpacity(0.25)),
                      ),
                      child: const Icon(Icons.system_update_rounded, color: Colors.white, size: 34),
                    ),
                    const SizedBox(height: 28),
                    Text(l10n.updateRequiredTitle,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontFamily: tpTitleFont, fontSize: 24 * tpTitleFs, fontWeight: FontWeight.w700, color: Colors.white)),
                    const SizedBox(height: 14),
                    Text(l10n.updateRequiredMessage,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: tpFont, fontSize: 14, height: 1.5, color: Colors.white.withOpacity(0.75))),
                    const SizedBox(height: 10),
                    Text(l10n.homeVersionLine(AppGate.currentVersion, AppGate.requiredVersion.isEmpty ? '-' : AppGate.requiredVersion),
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: tpFont, fontSize: 12, color: Colors.white.withOpacity(0.55))),
                    const SizedBox(height: 32),
                    GestureDetector(
                      onTap: () => _openStore(context),
                      child: Container(
                        height: 48,
                        width: double.infinity,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          gradient: const LinearGradient(colors: [Color(0xFFD11A2A), Color(0xFFA8161F)]),
                        ),
                        child: Text(l10n.updateNow,
                            style: const TextStyle(fontFamily: tpFont, fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
                      ),
                    ),
                  ]),
                ),
              ),
            ),
          ),
        ),
      );
}
