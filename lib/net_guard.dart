// Connexion internet : surveillée en continu.
//   • hors connexion → écran plein écran « Pas de connexion internet », sans bouton (rien n'est cliquable dessous)
//   • internet revenu (et fonctionnel) → l'écran disparaît tout seul et l'appli reprend là où elle était
//   Test : connexion réelle à ticketing.ma:443 (3 s max) — toutes les 5 s en ligne, toutes les 2 s hors ligne,
//   et à chaque retour au premier plan. Deux échecs de suite avant d'afficher l'écran (évite les faux positifs).
//   Branché dans MaterialApp.builder (main.dart) via NetGuard.wrap.
import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'ticketplace/tp_ui.dart';
import 'l10n/l10n_global.dart';

class NetGuard {
  /// true = hors connexion (écran affiché)
  static final ValueNotifier<bool> offline = ValueNotifier<bool>(false);

  static Widget wrap(Widget app) => _NetGuardHost(child: app);

  /// Internet réellement joignable ? (DNS + connexion TCP au serveur de l'appli)
  static Future<bool> online() async {
    try {
      final s = await Socket.connect('ticketing.ma', 443, timeout: const Duration(seconds: 3));
      s.destroy();
      return true;
    } catch (_) {
      return false;
    }
  }
}

class _NetGuardHost extends StatefulWidget {
  final Widget child;
  const _NetGuardHost({required this.child});
  @override
  State<_NetGuardHost> createState() => _NetGuardHostState();
}

class _NetGuardHostState extends State<_NetGuardHost> with WidgetsBindingObserver {
  Timer? _timer;
  bool _checking = false;
  int _fails = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _check();
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _check();
  }

  Future<void> _check() async {
    if (_checking) return;
    _checking = true;
    _timer?.cancel();
    final ok = await NetGuard.online();
    _checking = false;
    if (!mounted) return;
    if (ok) {
      _fails = 0;
      if (NetGuard.offline.value) setState(() => NetGuard.offline.value = false);
    } else {
      _fails++;
      if (_fails >= 2 && !NetGuard.offline.value) setState(() => NetGuard.offline.value = true);
    }
    // Hors ligne : on revérifie vite pour rendre la main dès que possible
    final next = NetGuard.offline.value || _fails > 0 ? const Duration(seconds: 2) : const Duration(seconds: 5);
    _timer = Timer(next, _check);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      widget.child,
      if (NetGuard.offline.value) const Positioned.fill(child: _OfflineScreen()),
    ]);
  }
}

/// Écran plein écran, sans bouton ; bloque toute interaction avec l'appli en dessous
class _OfflineScreen extends StatelessWidget {
  const _OfflineScreen();

  @override
  Widget build(BuildContext context) => AbsorbPointer(
        child: Material(
          color: tpBg3,
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [tpBg1, tpBg2, tpBg3],
                stops: [0.0, 0.35, 1.0],
              ),
            ),
            child: SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Container(
                      width: 76,
                      height: 76,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.10),
                        border: Border.all(color: Colors.white.withOpacity(0.25)),
                      ),
                      child: const Icon(Icons.wifi_off_rounded, color: Colors.white, size: 36),
                    ),
                    const SizedBox(height: 26),
                    Text(l10n.netOffTitle,
                        textAlign: TextAlign.center,
                        style: tpTitleText(size: 21)),
                    const SizedBox(height: 12),
                    Text(l10n.netOffMsg,
                        textAlign: TextAlign.center,
                        style: tpText(size: 14, color: tpMuted, h: 1.5)),
                    const SizedBox(height: 30),
                    const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(strokeWidth: 2.2, color: Colors.white),
                    ),
                    const SizedBox(height: 12),
                    Text(l10n.netOffWaiting,
                        textAlign: TextAlign.center,
                        style: tpText(size: 12, color: tpFaint)),
                  ]),
                ),
              ),
            ),
          ),
        ),
      );
}
