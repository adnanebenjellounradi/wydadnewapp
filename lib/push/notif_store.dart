// Notifications reçues (push FCM) gardées sur le téléphone : liste, non lues, compteur.
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../secure/secure_store.dart';

class NotifItem {
  final String id;
  final String title;
  final String body;
  final Map<String, dynamic> data;
  final DateTime date;
  final String image; // image de la notification (API)
  final String link; // lien à ouvrir (API)
  bool read;

  NotifItem({
    required this.id,
    required this.title,
    required this.body,
    this.data = const {},
    required this.date,
    this.read = false,
    this.image = '',
    this.link = '',
  });

  /// Élément de GET /api/customer/notifications
  static NotifItem fromApi(Map m) => NotifItem(
        id: '${m['id'] ?? ''}',
        title: '${m['title'] ?? ''}',
        body: '${m['body'] ?? ''}',
        data: m['data'] is Map ? Map<String, dynamic>.from(m['data']) : const {},
        date: DateTime.tryParse('${m['created_at'] ?? ''}') ?? DateTime.now(),
        read: m['is_read'] == true,
        image: '${m['image'] ?? ''}'.trim(),
        link: '${m['link'] ?? ''}'.trim(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'body': body,
        'data': data,
        'date': date.toIso8601String(),
        'read': read,
        'image': image,
        'link': link,
      };

  static NotifItem fromJson(Map m) => NotifItem(
        id: '${m['id'] ?? ''}',
        title: '${m['title'] ?? ''}',
        body: '${m['body'] ?? ''}',
        data: m['data'] is Map ? Map<String, dynamic>.from(m['data']) : const {},
        date: DateTime.tryParse('${m['date'] ?? ''}') ?? DateTime.now(),
        read: m['read'] == true,
        image: '${m['image'] ?? ''}',
        link: '${m['link'] ?? ''}',
      );
}

class NotifStore {
  static const _key = 'push_notifications';
  static const _max = 100;

  static final ValueNotifier<List<NotifItem>> items = ValueNotifier(const []);
  static final ValueNotifier<int> unread = ValueNotifier(0);

  static Future<List<NotifItem>> _read() async {
    final p = await SharedPreferences.getInstance();
    await p.reload(); // messages ajoutés en arrière-plan (autre isolate)
    final raw = p.getString(_key);
    if (raw == null) return [];
    try {
      final l = jsonDecode(raw);
      if (l is List) return l.whereType<Map>().map(NotifItem.fromJson).toList();
    } catch (_) {}
    return [];
  }

  static Future<void> _write(List<NotifItem> l) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_key, jsonEncode(l.take(_max).map((e) => e.toJson()).toList()));
    _publish(l);
  }

  static void _publish(List<NotifItem> l) {
    items.value = List.unmodifiable(l);
    unread.value = l.where((e) => !e.read).length;
  }

  static const _api = 'https://ticketing.ma/api/customer/notifications';

  static Future<Map<String, String>?> _headers() async {
    final t = await TokenStore.read();
    if (t == null || t.isEmpty) return null;
    return {'Authorization': 'Bearer $t', 'Accept': 'application/json', 'Content-Type': 'application/json'};
  }

  /// Liste à jour : GET /api/customer/notifications (client connecté), sinon copie locale
  static Future<void> load() async {
    final local = await _read();
    _publish(local);
    final h = await _headers();
    if (h == null) return;
    try {
      final r = await http.get(Uri.parse('$_api?limit=50&offset=0'), headers: h).timeout(const Duration(seconds: 13));
      final j = jsonDecode(r.body);
      if (r.statusCode == 200 && j is Map && j['data'] is Map) {
        final d = j['data'] as Map;
        final list = (d['notifications'] as List? ?? const []).whereType<Map>().map(NotifItem.fromApi).toList();
        await _write(list);
        if (d['unread_count'] != null) unread.value = int.tryParse('${d['unread_count']}') ?? unread.value;
      }
    } catch (_) {}
  }

  /// Ajoute une notification (en tête) ; ignore un doublon (même id)
  static Future<void> add(NotifItem n) async {
    final l = await _read();
    if (n.id.isNotEmpty && l.any((e) => e.id == n.id)) return;
    l.insert(0, n);
    await _write(l);
  }

  static Future<void> markRead(String id) async {
    final h = await _headers();
    if (h != null) {
      // POST /api/customer/notifications/{id}/read
      http.post(Uri.parse('$_api/$id/read'), headers: h).timeout(const Duration(seconds: 13)).catchError((_) => http.Response('', 0));
    }
    final l = await _read();
    for (final e in l) {
      if (e.id == id) e.read = true;
    }
    await _write(l);
  }

  static Future<void> markAllRead() async {
    final h = await _headers();
    if (h != null) {
      // POST /api/customer/notifications/read-all
      http.post(Uri.parse('$_api/read-all'), headers: h).timeout(const Duration(seconds: 13)).catchError((_) => http.Response('', 0));
    }
    final l = await _read();
    for (final e in l) {
      e.read = true;
    }
    await _write(l);
  }

  static Future<void> clear() async => _write([]);
}
