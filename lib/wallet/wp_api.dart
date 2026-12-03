// ═══════════════════════════════════════════════════════════════
// Wydad Pay (Chari Money / BaaS) — appels API
// Doc : https://ticketing.ma/docs/customer#tag/wallet-baas-chari-money
// Réponses : { success, message, data, status } · erreurs 400/401/403/422/423
// ═══════════════════════════════════════════════════════════════
import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../l10n/l10n_global.dart';

const String _wpBase = 'https://ticketing.ma/api/customer/wallet';

class WpRes {
  final bool ok;
  final String message;
  final dynamic data;
  final int code;
  final Map<String, dynamic> raw;
  const WpRes(this.ok, this.message, this.data, this.code, this.raw);

  Map<String, dynamic> get map => data is Map ? Map<String, dynamic>.from(data) : <String, dynamic>{};

  /// 401 PIN incorrect : remaining_attempts / locked
  int? get remainingAttempts {
    final r = raw['remaining_attempts'] ?? map['remaining_attempts'];
    return r == null ? null : int.tryParse('$r');
  }

  bool get locked => code == 423 || raw['locked'] == true || map['locked'] == true;
}

class WpApi {
  static Map<String, String> _h(String token) => {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

  static String _msg(dynamic body, String fallback) {
    if (body is Map) {
      final errors = body['errors'];
      if (errors is Map && errors.isNotEmpty) {
        final f = errors.values.first;
        if (f is List && f.isNotEmpty) return f.first.toString();
        if (f != null) return f.toString();
      }
      final m = body['message']?.toString();
      if (m != null && m.isNotEmpty) return m;
    }
    return fallback;
  }

  static Future<WpRes> _run(Future<http.Response> req, String fallback) async {
    try {
      final res = await req.timeout(const Duration(seconds: 30));
      dynamic body;
      try {
        body = jsonDecode(res.body);
      } catch (_) {}
      final raw = body is Map ? Map<String, dynamic>.from(body) : <String, dynamic>{};
      final ok = res.statusCode >= 200 && res.statusCode < 300 && raw['success'] != false;
      return WpRes(ok, ok ? (raw['message']?.toString() ?? '') : _msg(body, fallback), raw['data'], res.statusCode, raw);
    } on TimeoutException {
      return WpRes(false, l10n.wpErrServer, null, 0, {});
    } catch (e) {
      debugPrint('WpApi: $e');
      return WpRes(false, l10n.wpErrNetwork, null, 0, {});
    }
  }

  static Future<WpRes> _get(String token, String path, [String? fb]) =>
      _run(http.get(Uri.parse('$_wpBase$path'), headers: _h(token)), fb ?? l10n.wpErrLoad);

  static Future<WpRes> _post(String token, String path, Map<String, dynamic> body, [String? fb]) =>
      _run(http.post(Uri.parse('$_wpBase$path'), headers: _h(token), body: jsonEncode(body)), fb ?? l10n.wpErrOperation);

  static Future<WpRes> _delete(String token, String path, [String? fb]) =>
      _run(http.delete(Uri.parse('$_wpBase$path'), headers: _h(token)), fb ?? l10n.wpErrDelete);

  // ─── Compte ───
  static Future<WpRes> info(String t) => _get(t, '');
  static Future<WpRes> rib(String t) => _get(t, '/rib');
  /// GET /wallet/transactions — les [limit] dernières opérations
  /// (limit / per_page / size envoyés : le serveur lit celui qu'il prend en charge)
  static Future<WpRes> transactions(String t, {int limit = 50}) => _run(
      http.get(
          Uri.parse('$_wpBase/transactions').replace(queryParameters: {
            'limit': '$limit',
            'per_page': '$limit',
            'size': '$limit',
            'page': '1',
            'offset': '0',
          }),
          headers: _h(t)),
      l10n.wpErrLoad);

  static Future<WpRes> register(String t, {required String phone, required String firstName, required String lastName, required String cin}) =>
      _post(t, '/register', {'phone': phone, 'first_name': firstName, 'last_name': lastName, 'cin': cin},
          l10n.wpErrCreate);
  static Future<WpRes> verifyOtp(String t, {required String phone, required String otp}) =>
      _post(t, '/verify-otp', {'phone': phone, 'otp': otp}, l10n.wpErrOtp);
  static Future<WpRes> setPin(String t, {required String phone, required String pin}) =>
      _post(t, '/set-pin', {'phone': phone, 'pin': pin}, l10n.wpErrSetPin);
  static Future<WpRes> login(String t, {required String phone, required String pin}) =>
      _post(t, '/login', {'phone': phone, 'pin': pin}, l10n.wpErrLogin);
  static Future<WpRes> forgotPin(String t, {String? phone}) =>
      _post(t, '/forgot-pin', {if (phone != null) 'phone': phone}, l10n.wpErrSendCode);
  static Future<WpRes> resetPin(String t, {required String otp, required String pin, String? phone}) =>
      _post(t, '/reset-pin', {'otp': otp, 'pin': pin, 'pin_confirmation': pin, if (phone != null) 'phone': phone},
          l10n.wpErrResetPin);
  static Future<WpRes> changePin(String t, {required String oldPin, required String newPin}) =>
      _post(t, '/change-pin', {'old_pin': oldPin, 'new_pin': newPin, 'new_pin_confirmation': newPin},
          l10n.wpErrChangePin);
  static Future<WpRes> logout(String t) => _post(t, '/logout', {}, l10n.wpErrLogout);
  static Future<WpRes> closeAccount(String t, {int reason = 1}) =>
      _post(t, '/close-account', {'reason': reason}, l10n.wpErrClose);

  // ─── Alimenter ───
  static Future<WpRes> rechargePreview(String t, double amount) => _post(t, '/recharge/preview', {'amount': amount});
  static Future<WpRes> rechargeCard(
    String t, {
    required double amount,
    int? cardId,
    required String cvv,
    String? firstName,
    String? lastName,
    String? pan,
    String? expiry,
    String redirectUrl = 'https://ticketing.ma/api/customer/wallet/return',
  }) =>
      _post(
          t,
          '/recharge',
          {
            'amount': amount,
            if (cardId != null) 'customerTokenizedCardId': cardId,
            'baas_card_cvv': cvv,
            if (cardId == null) ...{
              'baas_card_first_name': firstName,
              'baas_card_last_name': lastName,
              'baas_card_pan': pan,
              'baas_card_expiry': expiry,
            },
            'redirect_url': redirectUrl,
          },
          l10n.wpErrCardTopup);
  static Future<WpRes> rechargeAgency(String t, double amount) =>
      _post(t, '/recharge/agency', {'amount': amount}, l10n.wpErrReference);

  // ─── Transférer ───
  /// Transfert vers un numéro : une erreur 500 du serveur = numéro inconnu
  static WpRes _numberNotFoundOn500(WpRes r) =>
      !r.ok && r.code >= 500 ? WpRes(false, l10n.wpErrNumberNotFound, r.data, r.code, r.raw) : r;

  static Future<WpRes> transferPreview(String t, {required String phone, required double amount}) =>
      _post(t, '/transfer/preview', {'recipient_phone': phone, 'amount': amount}, l10n.wpErrRecipient)
          .then(_numberNotFoundOn500);
  static Future<WpRes> transfer(String t, {required String phone, required double amount, required String pin, String? note}) =>
      _post(t, '/transfer', {
        'recipient_phone': phone,
        'amount': amount,
        'pin': pin,
        if (note != null && note.trim().isNotEmpty) 'note': note.trim(),
      }, l10n.wpErrSend).then(_numberNotFoundOn500);

  // ─── Retirer / virement RIB ───
  static Future<WpRes> cashoutPreview(String t, {required double amount, required String rib, required String name}) =>
      _post(t, '/cashout/preview', {'amount': amount, 'rib': rib, 'beneficiary_name': name}, l10n.wpErrTransferImpossible);
  static Future<WpRes> cashout(String t, {required double amount, required String rib, required String name, required String pin}) =>
      _post(t, '/cashout', {'amount': amount, 'rib': rib, 'beneficiary_name': name, 'pin': pin}, l10n.wpErrTransfer);
  static Future<WpRes> cashoutAgency(String t, {required double amount, required String pin}) =>
      _post(t, '/cashout/agency', {'amount': amount, 'pin': pin}, l10n.wpErrWithdrawCode);

  // ─── Bénéficiaires ───
  static Future<WpRes> beneficiaries(String t) => _get(t, '/beneficiaries');
  static Future<WpRes> addBeneficiary(String t, {required String name, String? rib, String? phone}) =>
      _post(t, '/beneficiaries', {'name': name, 'rib': rib, 'recipient_phone': phone}, l10n.wpErrAddAccount);
  static Future<WpRes> deleteBeneficiary(String t, int id) => _delete(t, '/beneficiaries/$id');

  // ─── Cartes ───
  static Future<WpRes> cards(String t) => _get(t, '/cards');
  static Future<WpRes> deleteCard(String t, int id) => _delete(t, '/cards/$id');

  // ─── KYC / niveau ───
  static Future<WpRes> kycAuth(String t, {int level = 2}) => _post(t, '/kyc/auth', {'level': level}, l10n.wpErrKyc);
  static Future<WpRes> kycStatus(String t, String kycToken) =>
      _run(http.get(Uri.parse('$_wpBase/kyc/status').replace(queryParameters: {'token': kycToken}), headers: _h(t)),
          l10n.wpErrStatus);
  /// [state] : jeton « state » renvoyé par /kyc/auth (ou par le retour ShareID), comme sur le site
  static Future<WpRes> kycUpgrade(String t, {int level = 2, String? state}) =>
      _post(t, '/kyc/upgrade', {'level': level, if (state != null && state.isNotEmpty) 'state': state}, l10n.wpErrUpgrade);

  // ─── Helpers de lecture ───
  static List<Map<String, dynamic>> listOf(dynamic data, [List<String> keys = const ['items', 'data', 'transactions', 'cards', 'beneficiaries']]) {
    if (data is List) return data.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList();
    if (data is Map) {
      for (final k in keys) {
        if (data[k] is List) return listOf(data[k], keys);
      }
    }
    return [];
  }

  /// Code / référence renvoyé par les opérations en agence
  static String refOf(dynamic data) {
    if (data is Map) {
      for (final k in ['reference', 'code', 'deposit_code', 'withdrawal_code', 'agency_reference', 'cash_reference']) {
        final v = data[k]?.toString() ?? '';
        if (v.isNotEmpty) return v;
      }
    }
    return '';
  }
}
