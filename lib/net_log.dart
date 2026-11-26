// Journal des appels API (console Run) — données sensibles masquées.
import 'dart:convert';
import 'package:flutter/foundation.dart';

const _secretKeys = {'pin', 'baas_card_cvv', 'cvv', 'password', 'otp'};

dynamic _mask(dynamic v) {
  if (v is Map) {
    return v.map((k, val) {
      final key = k.toString();
      if (_secretKeys.contains(key)) return MapEntry(key, '***');
      if (key == 'baas_card_pan' || key == 'pan') {
        final s = val.toString();
        return MapEntry(key, s.length > 4 ? '${'*' * (s.length - 4)}${s.substring(s.length - 4)}' : '***');
      }
      return MapEntry(key, _mask(val));
    });
  }
  if (v is List) return v.map(_mask).toList();
  return v;
}

Map<String, String> _maskHeaders(Map<String, String>? h) {
  if (h == null) return {};
  return h.map((k, v) {
    if (k.toLowerCase() == 'authorization' && v.length > 20) {
      return MapEntry(k, '${v.substring(0, 14)}…${v.substring(v.length - 6)}');
    }
    return MapEntry(k, v);
  });
}

/// Requête : ⇢ POST https://… · headers · body
void apiLogReq(String method, String url, {Map<String, String>? headers, Object? body}) {
  if (!kDebugMode) return;
  dynamic b = body;
  if (b is String) {
    try {
      b = jsonDecode(b);
    } catch (_) {}
  }
  debugPrint('⇢ $method $url');
  if (headers != null) debugPrint('   headers: ${jsonEncode(_maskHeaders(headers))}');
  if (b != null) debugPrint('   body: ${jsonEncode(_mask(b))}');
}

/// Réponse : ⇠ 200 POST https://… · body
void apiLogRes(String method, String url, int status, String body) {
  if (!kDebugMode) return;
  debugPrint('⇠ $status $method $url');
  debugPrint('   response: $body');
}
