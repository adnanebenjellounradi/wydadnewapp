// ═══════════════════════════════════════════════════════════════
// API "Ticket Transfers" — https://ticketing.ma/docs/customer#tag/ticket-transfers
//   GET  /api/customer/search?email=        → destinataire (id, name, last_name, email, organization_id)
//   POST /api/customer/send-ticket          → { order_child_id, customer_id, transfer_note? }
//   POST /api/customer/bulkTransfert        → { recipients: [{ customer_id, order_child_ids[] }], transfer_note? }
//   POST /api/customer/accept-transfer      → { order_id, fan_id? (si enable_fan_id = 1) }
//   POST /api/customer/reject-transfer      → { order_id }
//   POST /api/customer/cancel-send-ticket   → { order_child_id }
//   POST /api/customer/send-invitation      → { email }
//   GET  /api/customer/transfer-history     → ?event_id&limit&offset
// Réponses : { success, message, data, status } — erreurs 400 (métier) / 422 (validation)
// ═══════════════════════════════════════════════════════════════
import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'l10n/l10n_global.dart';

const String _base = 'https://ticketing.ma/api/customer';
const Duration _timeout = Duration(seconds: 13);

class TransferResult {
  final bool ok;
  final String message;
  final dynamic data;
  final int statusCode;
  const TransferResult(this.ok, this.message, this.data, this.statusCode);
}

/// Résultat de la vérification d'un email destinataire
class RecipientCheck {
  final Map<String, dynamic>? customer; // trouvé
  final bool notFound; // aucun compte avec cet email → proposer une invitation
  final String? error; // message à afficher
  const RecipientCheck({this.customer, this.notFound = false, this.error});

  dynamic get customerId => customer?['id'];
  String get displayName {
    final c = customer;
    if (c == null) return '';
    return [c['name'], c['last_name']].where((e) => e != null && '$e'.trim().isNotEmpty).join(' ');
  }
}

class TransferApi {
  static Map<String, String> _headers(String token) => {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

  /// Extrait le message d'erreur de l'API (message, errors{champ:[...]})
  static String _message(dynamic body, String fallback) {
    if (body is Map) {
      final errors = body['errors'];
      if (errors is Map && errors.isNotEmpty) {
        final first = errors.values.first;
        if (first is List && first.isNotEmpty) return first.first.toString();
        if (first != null) return first.toString();
      }
      final m = body['message']?.toString();
      if (m != null && m.isNotEmpty) return m;
    }
    return fallback;
  }

  static Future<TransferResult> _send(Future<http.Response> req, String fallback) async {
    try {
      final res = await req.timeout(_timeout);
      dynamic body;
      try {
        body = jsonDecode(res.body);
      } catch (_) {}
      final ok = res.statusCode >= 200 && res.statusCode < 300 && body is Map && body['success'] == true;
      return TransferResult(ok, ok ? (body['message']?.toString() ?? '') : _message(body, fallback),
          body is Map ? body['data'] : null, res.statusCode);
    } on TimeoutException {
      return TransferResult(false, l10n.wpErrServer, null, 0);
    } catch (e) {
      debugPrint('TransferApi error: $e');
      return TransferResult(false, l10n.wpErrNetwork, null, 0);
    }
  }

  static Future<TransferResult> _post(String token, String path, Map<String, dynamic> body, String fallback) =>
      _send(http.post(Uri.parse('$_base/$path'), headers: _headers(token), body: jsonEncode(body)), fallback);

  // ─── Vérifier le destinataire ───
  /// [myEmail] : bloque l'envoi à soi-même. [organizationId] : si connu, le destinataire doit être du même club.
  static Future<RecipientCheck> searchRecipient({
    required String token,
    required String email,
    String? myEmail,
    String? organizationId,
  }) async {
    final e = email.trim().toLowerCase();
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(e)) {
      return RecipientCheck(error: l10n.trInvalidEmail);
    }
    if (myEmail != null && myEmail.trim().toLowerCase() == e) {
      return RecipientCheck(error: l10n.trNotToYourself);
    }
    final r = await _send(
      http.get(Uri.parse('$_base/search').replace(queryParameters: {'email': e}), headers: _headers(token)),
      l10n.trCannotVerifyEmail,
    );
    if (r.ok && r.data is Map && (r.data as Map)['id'] != null) {
      final c = Map<String, dynamic>.from(r.data as Map);
      final org = organizationId?.trim() ?? '';
      if (org.isNotEmpty && org != 'null' && c['organization_id'] != null && '${c['organization_id']}' != org) {
        return RecipientCheck(error: l10n.trNotRegistered);
      }
      return RecipientCheck(customer: c);
    }
    // 200 sans data, 400 "introuvable" ou 404 → pas de compte
    if (r.statusCode == 200 || r.statusCode == 400 || r.statusCode == 404) {
      return const RecipientCheck(notFound: true);
    }
    if (r.statusCode == 422) return RecipientCheck(error: r.message);
    return RecipientCheck(error: r.message);
  }

  static Future<TransferResult> sendInvitation({required String token, required String email}) =>
      _post(token, 'send-invitation', {'email': email.trim().toLowerCase()}, l10n.trInviteFailed);

  // ─── Envoyer ───
  static Future<TransferResult> bulkTransfer({
    required String token,
    required dynamic customerId,
    required List<int> orderChildIds,
    String? note,
  }) =>
      _post(
        token,
        'bulkTransfert',
        {
          'recipients': [
            {'customer_id': customerId, 'order_child_ids': orderChildIds.toSet().toList()}
          ],
          if (note != null && note.trim().isNotEmpty) 'transfer_note': note.trim(),
        },
        l10n.trTransferFailed,
      );

  static Future<TransferResult> sendTicket({
    required String token,
    required int orderChildId,
    required dynamic customerId,
    String? note,
  }) =>
      _post(
        token,
        'send-ticket',
        {
          'order_child_id': orderChildId,
          'customer_id': customerId,
          if (note != null && note.trim().isNotEmpty) 'transfer_note': note.trim(),
        },
        l10n.trTransferFailed,
      );

  static Future<TransferResult> cancelSendTicket({required String token, required int orderChildId}) =>
      _post(token, 'cancel-send-ticket', {'order_child_id': orderChildId}, l10n.trCannotCancel);

  // ─── Recevoir ───
  static Future<TransferResult> acceptTransfer({required String token, required int orderId, String? fanId}) =>
      _post(
        token,
        'accept-transfer',
        {'order_id': orderId, if (fanId != null && fanId.trim().isNotEmpty) 'fan_id': fanId.trim()},
        l10n.trCannotAccept,
      );

  static Future<TransferResult> rejectTransfer({required String token, required int orderId}) =>
      _post(token, 'reject-transfer', {'order_id': orderId}, l10n.trCannotReject);
}
