// Cache simple des réponses d'API (SharedPreferences), avec durée de validité.
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class ApiCache {
  static const _prefix = 'api_cache_';

  /// Donnée en cache si elle a moins de [maxAge], sinon null
  static Future<dynamic> get(String key, Duration maxAge) async {
    try {
      final p = await SharedPreferences.getInstance();
      final raw = p.getString('$_prefix$key');
      if (raw == null) return null;
      final m = jsonDecode(raw);
      if (m is! Map || m['t'] is! int) return null;
      final age = DateTime.now().millisecondsSinceEpoch - (m['t'] as int);
      if (age < 0 || age > maxAge.inMilliseconds) return null;
      return m['data'];
    } catch (_) {
      return null;
    }
  }

  /// Enregistre [data] (JSON) avec l'heure actuelle
  static Future<void> put(String key, dynamic data) async {
    try {
      final p = await SharedPreferences.getInstance();
      await p.setString('$_prefix$key', jsonEncode({'t': DateTime.now().millisecondsSinceEpoch, 'data': data}));
    } catch (_) {}
  }

  /// Vide une entrée (ou tout le cache si [key] est null)
  static Future<void> clear([String? key]) async {
    final p = await SharedPreferences.getInstance();
    for (final k in p.getKeys().where((k) => k.startsWith(_prefix)).toList()) {
      if (key == null || k == '$_prefix$key') await p.remove(k);
    }
  }
}
