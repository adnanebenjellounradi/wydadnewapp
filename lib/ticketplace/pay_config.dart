import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

/// Moyens de paiement activés pour l'organisation
/// (source : GET quizzbackoff.ma/api/public/organisation/{id}, comme l'accueil).
class TpPayConfig {
  final bool wallet; // isactifpaiementbywallet → Wydad Pay
  final bool cmi; // activatedcmi → carte bancaire CMI
  final bool chari; // activatedchari → BAAS_CARD (carte Chari)
  final String label; // labelpaiment → libellé de l'option CMI

  const TpPayConfig({this.wallet = true, this.cmi = true, this.chari = false, this.label = ''});

  static TpPayConfig cached = const TpPayConfig();

  static const _url = 'https://quizzbackoff.ma/api/public/organisation/5';
  static const _uid = 'dsqqqqqlkkkkljlkwwwwwww';

  static TpPayConfig _fromMap(Map d) => TpPayConfig(
        wallet: d['isactifpaiementbywallet'] == true,
        cmi: d['activatedcmi'] == true,
        chari: d['activatedchari'] == true,
        label: (d['labelpaiment'] ?? '').toString().trim(),
      );

  /// Enregistre les flags (appelé aussi depuis l'accueil)
  static Future<void> save(Map d) async {
    final p = await SharedPreferences.getInstance();
    await p.setBool('isactifpaiementbywallet', d['isactifpaiementbywallet'] == true);
    await p.setBool('activatedcmi', d['activatedcmi'] == true);
    await p.setBool('activatedchari', d['activatedchari'] == true);
    await p.setString('labelpaiment', (d['labelpaiment'] ?? '').toString());
    cached = _fromMap(d);
  }

  static Future<TpPayConfig> _fromPrefs() async {
    final p = await SharedPreferences.getInstance();
    return TpPayConfig(
      wallet: p.getBool('isactifpaiementbywallet') ?? true,
      cmi: p.getBool('activatedcmi') ?? true,
      chari: p.getBool('activatedchari') ?? false,
      label: p.getString('labelpaiment') ?? '',
    );
  }

  /// Config à jour depuis l'API ; sinon dernière valeur enregistrée.
  static Future<TpPayConfig> load() async {
    try {
      final uri = Uri.parse(_url).replace(queryParameters: {'mobileApp': 'true', 'unique_id': _uid});
      final r = await http.get(uri).timeout(const Duration(seconds: 13));
      if (r.statusCode == 200) {
        final j = jsonDecode(r.body);
        if (j is Map && j['success'] == true && j['data'] is Map) {
          await save(j['data'] as Map);
          return cached;
        }
      }
    } catch (_) {}
    cached = await _fromPrefs();
    return cached;
  }
}
