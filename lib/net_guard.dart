// Connexion internet absente : après un clic n'importe où dans l'appli, modal
// « Pas de connexion internet » puis retour à l'accueil.
//   • détection : résolution DNS de ticketing.ma (3 s max), au plus une fois toutes les 2 s
//   • branché dans MaterialApp.builder (main.dart) via NetGuard.wrap
import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'push/push_service.dart' show appNavigatorKey;
import 'secure/secure_store.dart';
import 'tp_dialog.dart';
import 'l10n/l10n_global.dart';

class NetGuard {
  static bool _showing = false;
  static bool _checking = false;
  static DateTime _lastCheck = DateTime.fromMillisecondsSinceEpoch(0);

  /// Enveloppe toute l'appli : chaque clic déclenche une vérification (sans bloquer le clic)
  static Widget wrap(Widget app) => Listener(
        behavior: HitTestBehavior.translucent,
        onPointerUp: (_) => _onTap(),
        child: app,
      );

  /// Internet joignable ?
  static Future<bool> online() async {
    try {
      final r = await InternetAddress.lookup('ticketing.ma').timeout(const Duration(seconds: 3));
      return r.isNotEmpty && r.first.rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  static Future<void> _onTap() async {
    if (_showing || _checking) return;
    if (DateTime.now().difference(_lastCheck) < const Duration(seconds: 2)) return;
    _checking = true;
    _lastCheck = DateTime.now();
    final ok = await online();
    _checking = false;
    if (ok || _showing) return;
    // Contexte SOUS le Navigator (overlay) : nécessaire pour ouvrir un modal
    final ctx = appNavigatorKey.currentState?.overlay?.context;
    if (ctx == null) return;
    _showing = true;
    await showTpDialog<void>(
      ctx,
      title: l10n.netOffTitle,
      message: l10n.netOffMsg,
      kind: TpDialogKind.warning,
      icon: Icons.wifi_off_rounded,
      primaryLabel: l10n.netOffHome,
      dismissible: false,
      onPrimary: _goHome,
    );
    _showing = false;
  }

  /// Retour à l'accueil (pile de navigation vidée)
  static Future<void> _goHome() async {
    final token = await TokenStore.read() ?? '';
    final nav = appNavigatorKey.currentState;
    if (nav == null) return;
    nav.pushNamedAndRemoveUntil('/acceuil', (_) => false, arguments: {
      'token': token,
      'organizationId': 20,
    });
  }
}
