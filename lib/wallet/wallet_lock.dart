// Verrou de Wydad Pay : empreinte / Face ID / code du téléphone avant d'afficher le wallet.
// Désactivé par défaut (préférence « wallet_lock_enabled », réglable dans Profil › Sécurité › Sécurité du wallet).
// Une fois déverrouillé, l'accès reste ouvert 2 min ; il se referme quand l'app passe en arrière-plan.
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../secure/secure_store.dart';
import 'wp_ui.dart';
import '../l10n/l10n_global.dart';

class WalletLock {
  static const prefKey = 'wallet_lock_enabled';
  static const _grace = Duration(minutes: 2);
  static DateTime? _unlockedAt;
  static _LockObserver? _observer;

  static bool get recentlyUnlocked => _unlockedAt != null && DateTime.now().difference(_unlockedAt!) < _grace;
  static void markUnlocked() => _unlockedAt = DateTime.now();
  static void relock() => _unlockedAt = null;

  static Future<bool> enabled() async {
    final p = await SharedPreferences.getInstance();
    return p.getBool(prefKey) ?? false; // désactivé par défaut
  }

  static Future<void> setEnabled(bool v) async {
    final p = await SharedPreferences.getInstance();
    await p.setBool(prefKey, v);
  }

  /// Verrou nécessaire maintenant ? (activé, téléphone protégé, pas de déverrouillage récent)
  static Future<bool> needed() async {
    if (recentlyUnlocked) return false;
    if (!await enabled()) return false;
    return DeviceAuth.available();
  }

  static Future<bool> prompt() async {
    final ok = await DeviceAuth.authenticate(title: l10n.wlPromptTitle, subtitle: l10n.wlPromptSub);
    if (ok) markUnlocked();
    return ok;
  }

  static void _watchLifecycle() {
    if (_observer != null) return;
    _observer = _LockObserver();
    WidgetsBinding.instance.addObserver(_observer!);
  }
}

class _LockObserver with WidgetsBindingObserver {
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // App en arrière-plan : le wallet se reverrouille
    if (state == AppLifecycleState.paused || state == AppLifecycleState.hidden) WalletLock.relock();
  }
}

/// N'affiche [child] (et ne charge ses données) qu'une fois l'utilisateur reconnu
class WalletLockGate extends StatefulWidget {
  final Widget child;
  const WalletLockGate({Key? key, required this.child}) : super(key: key);
  @override
  State<WalletLockGate> createState() => _WalletLockGateState();
}

class _WalletLockGateState extends State<WalletLockGate> {
  bool? _locked; // null = vérification en cours
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    WalletLock._watchLifecycle();
    WalletLock.needed().then((n) {
      if (!mounted) return;
      setState(() => _locked = n);
      if (n) _unlock();
    });
  }

  Future<void> _unlock() async {
    if (_busy) return;
    setState(() => _busy = true);
    final ok = await WalletLock.prompt();
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (ok) _locked = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_locked == false) return widget.child;
    return TpScaffold(
      body: SafeArea(
        child: Column(children: [
          TpHeader(onBack: () => Navigator.maybePop(context)),
          Expanded(
            child: _locked == null
                ? const Center(child: CircularProgressIndicator(color: Colors.white))
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Container(
                        width: 84,
                        height: 84,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.08),
                          border: Border.all(color: Colors.white.withOpacity(0.25)),
                        ),
                        child: const Icon(Icons.fingerprint_rounded, size: 46, color: Colors.white),
                      ),
                      const SizedBox(height: 20),
                      Text(l10n.wlLockedTitle, textAlign: TextAlign.center, style: tpTitleText(size: 20)),
                      const SizedBox(height: 10),
                      Text(l10n.wlLockedText,
                          textAlign: TextAlign.center, style: tpText(size: 13.5, color: tpMuted, h: 1.5)),
                      const SizedBox(height: 26),
                      TpCta(label: l10n.wlUnlock, loading: _busy, onTap: _unlock),
                    ]),
                  ),
          ),
        ]),
      ),
    );
  }
}
