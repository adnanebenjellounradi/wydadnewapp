// Stockage chiffré (Android Keystore / iOS Keychain) et verrou du téléphone
// (empreinte, Face ID, code) — canal natif « wac/secure » (MainActivity.kt / AppDelegate.swift).
// Autres plateformes (Windows…) : repli sur SharedPreferences, sans verrou.
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SecureStore {
  static const _ch = MethodChannel('wac/secure');

  static Future<bool> write(String key, String value) async {
    try {
      return await _ch.invokeMethod<bool>('write', {'key': key, 'value': value}) ?? false;
    } catch (_) {
      return false;
    }
  }

  static Future<String?> read(String key) async {
    try {
      return await _ch.invokeMethod<String>('read', {'key': key});
    } catch (_) {
      return null;
    }
  }

  static Future<void> delete(String key) async {
    try {
      await _ch.invokeMethod('delete', {'key': key});
    } catch (_) {}
  }
}

/// Empreinte / Face ID / code du téléphone
class DeviceAuth {
  static const _ch = MethodChannel('wac/secure');

  /// Le téléphone a-t-il un moyen de verrouillage (empreinte, visage ou code) ?
  static Future<bool> available() async {
    try {
      return await _ch.invokeMethod<bool>('canAuth') ?? false;
    } catch (_) {
      return false;
    }
  }

  /// Affiche la fenêtre système ; true si l'utilisateur est reconnu
  static Future<bool> authenticate({required String title, String subtitle = ''}) async {
    try {
      return await _ch.invokeMethod<bool>('auth', {'title': title, 'subtitle': subtitle}) ?? false;
    } catch (_) {
      return false;
    }
  }
}

/// Jeton de connexion : stocké chiffré (plus en clair dans les préférences)
class TokenStore {
  static const _key = 'token';

  static Future<void> save(String token) async {
    final p = await SharedPreferences.getInstance();
    if (await SecureStore.write(_key, token)) {
      await p.remove(_key); // plus de copie en clair
    } else {
      await p.setString(_key, token); // plateforme sans stockage chiffré
    }
  }

  /// Lit le jeton ; migre un ancien jeton en clair vers le stockage chiffré
  static Future<String?> read() async {
    final s = await SecureStore.read(_key);
    if (s != null && s.isNotEmpty) return s;
    final p = await SharedPreferences.getInstance();
    final old = p.getString(_key);
    if (old != null && old.isNotEmpty && await SecureStore.write(_key, old)) {
      await p.remove(_key);
    }
    return old;
  }

  static Future<void> clear() async {
    await SecureStore.delete(_key);
    final p = await SharedPreferences.getInstance();
    await p.remove(_key);
  }
}
