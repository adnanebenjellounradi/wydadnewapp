import 'dart:convert';
import 'package:flutter/foundation.dart';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

/// Moyens de paiement de l'organisation — mêmes règles que le site
/// (source : GET ticketing.ma/api/customer/organization-setting?organization_id=20)
///
///   • interrupteurs : enable_cmi · enable_cashplus · enable_baas (carte) ·
///     enable_baas_wallet · enable_baas_agency   (absent → activé)
///   • payment_methods_order : moyens proposés ET leur ordre d'affichage
///     (liste vide → tous ceux activés)
///   • payment_methods_labels : libellé affiché pour chaque moyen
///
/// Clés API : cmi · cashplus · baas_card · baas_wallet · baas_agency
class TpPayConfig {
  final Map<String, bool> switches;
  final List<String> order;
  final Map<String, String> labels;
  final double cashplusFee; // commission_cashplus (%)
  final double buyerFeePct; // resale_buyer_fee_percentage : frais ajoutés à l'acheteur (Ticketplace)
  final double sellerFeePct; // resale_seller_fee_percentage : frais déduits au vendeur (Ticketplace)
  final bool walletTopupEnabled; // is_wallet_alimentation_enabled
  final double? walletTopupLeft; // total_amount_left_authorised : montant encore autorisé à l'alimentation
  final bool resaleEnabled; // enable_resale_ticket : Ticketplace (revente) ouverte

  /// Alimentation du wallet possible (activée et reste > 0)
  bool get walletTopupOpen => walletTopupEnabled && (walletTopupLeft == null || walletTopupLeft! > 0);

  const TpPayConfig({
    this.switches = const {},
    this.order = const [],
    this.labels = const {},
    this.cashplusFee = 3,
    this.buyerFeePct = 7,
    this.sellerFeePct = 5,
    this.walletTopupEnabled = true,
    this.walletTopupLeft,
    this.resaleEnabled = true,
  });

  static TpPayConfig _cached = const TpPayConfig();
  static TpPayConfig get cached => _cached;
  static set cached(TpPayConfig c) {
    _cached = c;
    walletSection.value = c.walletSectionOpen;
  }

  /// Section Wallet ouverte (enable_baas_wallet) — écoutée par l'accueil et la barre du bas
  static final ValueNotifier<bool> walletSection = ValueNotifier<bool>(true);

  /// Au démarrage : dernière valeur enregistrée tout de suite, puis valeur fraîche de l'API
  static Future<void> init() async {
    cached = await _fromPrefs();
    load().catchError((_) => cached);
  }

  static const _url = 'https://ticketing.ma/api/customer/organization-setting?organization_id=20';
  static const _prefKey = 'org_payment_settings';

  // Identifiants des écrans de l'appli → clés de l'API
  static const appToApi = {
    'wallet': 'baas_wallet',
    'card': 'cmi',
    'baas': 'baas_card',
    'cash': 'baas_agency',
    'cashplus': 'cashplus',
  };

  /// Moyen proposé : interrupteur actif et présent dans payment_methods_order (si renseigné)
  bool on(String apiKey) {
    if (!(switches[apiKey] ?? true)) return false;
    return order.isEmpty || order.contains(apiKey);
  }

  bool get wallet => on('baas_wallet');

  /// Section Wallet ouverte : enable_baas_wallet (organization-setting)
  bool get walletSectionOpen => wallet;

  /// Ticketplace ouverte : enable_resale_ticket ET wallet actif (les ventes sont versées sur le wallet)
  bool get ticketplaceOpen => resaleEnabled && wallet;
  bool get cmi => on('cmi');
  bool get chari => on('baas_card');
  bool get agency => on('baas_agency');
  bool get cashplus => on('cashplus');

  /// Libellé de l'API (payment_methods_labels), sinon [fallback]
  String label(String apiKey, String fallback) {
    final l = labels[apiKey] ?? '';
    return l.isNotEmpty ? l : fallback;
  }

  /// Libellé d'un payment_type de commande (BAAS_CARD, CMI, CASHPLUS…) via payment_methods_labels
  String labelForType(String? type) {
    final t = (type ?? '').trim().toUpperCase();
    const map = {
      'BAAS_WALLET': 'baas_wallet',
      'BAAS_CARD': 'baas_card',
      'CMI': 'cmi',
      'CASHPLUS': 'cashplus',
      'BAAS_AGENCY': 'baas_agency',
    };
    final k = map[t];
    return k == null ? (type ?? '') : label(k, type ?? '');
  }

  /// Ids de l'appli, filtrés (moyens proposés) et triés selon payment_methods_order
  List<String> ordered(List<String> appIds) {
    final ids = appIds.where((id) => on(appToApi[id] ?? id)).toList();
    int rank(String id) {
      final i = order.indexOf(appToApi[id] ?? id);
      return i < 0 ? order.length : i;
    }
    final idx = {for (var i = 0; i < ids.length; i++) ids[i]: i};
    ids.sort((a, b) {
      final r = rank(a).compareTo(rank(b));
      return r != 0 ? r : idx[a]!.compareTo(idx[b]!);
    });
    return ids;
  }

  static bool? _bool(dynamic v) {
    if (v == null) return null;
    if (v is bool) return v;
    if (v is num) return v != 0;
    final t = v.toString().trim().toLowerCase();
    if (t.isEmpty) return null;
    return !(t == 'false' || t == '0' || t == 'no' || t == 'off');
  }

  static String _plain(dynamic v) => v is String
      ? v.replaceAll(RegExp(r'<[^>]*>'), ' ').replaceAll('&nbsp;', ' ').replaceAll('&amp;', '&').replaceAll(RegExp(r'\s+'), ' ').trim()
      : '';

  static TpPayConfig fromSettings(Map d) {
    final sw = <String, bool>{};
    void put(String k, String field) {
      final b = _bool(d[field]);
      if (b != null) sw[k] = b;
    }
    put('cmi', 'enable_cmi');
    put('cashplus', 'enable_cashplus');
    put('baas_card', 'enable_baas');
    put('baas_wallet', 'enable_baas_wallet');
    put('baas_agency', 'enable_baas_agency');
    final ord = (d['payment_methods_order'] is List ? d['payment_methods_order'] as List : const [])
        .whereType<String>()
        .toList();
    final lb = <String, String>{};
    final raw = d['payment_methods_labels'];
    if (raw is Map) {
      raw.forEach((k, v) {
        final t = _plain(v);
        if (t.isNotEmpty) lb[k.toString()] = t;
      });
    }
    double? num(String k) => double.tryParse('${d[k] ?? ''}');
    return TpPayConfig(
      switches: sw,
      order: ord,
      labels: lb,
      cashplusFee: num('commission_cashplus') ?? 3,
      buyerFeePct: num('resale_buyer_fee_percentage') ?? 7,
      sellerFeePct: num('resale_seller_fee_percentage') ?? 5,
      walletTopupEnabled: _bool(d['is_wallet_alimentation_enabled']) ?? true,
      walletTopupLeft: num('total_amount_left_authorised'),
      resaleEnabled: _bool(d['enable_resale_ticket']) ?? true,
    );
  }

  /// Enregistre les réglages (appelé aussi depuis l'accueil après organization-setting)
  static Future<void> save(Map d) async {
    cached = fromSettings(d);
    try {
      final p = await SharedPreferences.getInstance();
      await p.setString(_prefKey, jsonEncode(d));
    } catch (_) {}
  }

  static Future<TpPayConfig> _fromPrefs() async {
    try {
      final p = await SharedPreferences.getInstance();
      final s = p.getString(_prefKey);
      if (s != null) {
        final d = jsonDecode(s);
        if (d is Map) return fromSettings(d);
      }
    } catch (_) {}
    return cached;
  }

  /// Pour un clic (Wallet / Ticketplace) : API si elle répond en 5 s, sinon dernière valeur enregistrée
  static Future<TpPayConfig> quick() => load().timeout(const Duration(seconds: 5), onTimeout: () async {
        cached = await _fromPrefs();
        return cached;
      });

  /// Config à jour depuis l'API ; sinon dernière valeur enregistrée.
  static Future<TpPayConfig> load() async {
    try {
      final r = await http.get(Uri.parse(_url), headers: {'Accept': 'application/json'}).timeout(const Duration(seconds: 13));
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
