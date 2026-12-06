// Vide les SharedPreferences (déconnexion…) en gardant les réglages de l'appareil :
// langue, son coupé, solde masqué.
import 'package:shared_preferences/shared_preferences.dart';
import 'secure/secure_store.dart';
import 'push/push_service.dart';

const kDevicePrefKeys = ['locale', 'launch_audio_muted', 'wallet_hide_balance', 'wallet_lock_enabled', 'fcm_token', 'deviceIdPrefrences', 'notif_push'];

Future<void> clearPrefsKeepingDeviceSettings(SharedPreferences prefs) async {
  // Ce téléphone ne doit plus recevoir les notifications du compte qui se déconnecte
  await PushService.unregisterToken();
  final saved = <String, Object?>{for (final k in kDevicePrefKeys) k: prefs.get(k)};
  await prefs.clear();
  await TokenStore.clear(); // jeton chiffré supprimé aussi
  for (final e in saved.entries) {
    final v = e.value;
    if (v is String) await prefs.setString(e.key, v);
    if (v is bool) await prefs.setBool(e.key, v);
  }
}
