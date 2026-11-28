// ═══════════════════════════════════════════════════════════════
// Retour vers l'accueil depuis les pages principales
// (Événements, Boutique, Wydad Pay, Profil) : chaque retour → Accueil
// ═══════════════════════════════════════════════════════════════
import 'package:flutter/material.dart';

/// Revient à l'accueil : dépile jusqu'à '/acceuil' s'il est dans la pile,
/// sinon remplace la page courante par l'accueil.
void goHomeRoot(BuildContext context, {String? token, String? organizationId}) {
  final nav = Navigator.of(context);
  var found = false;
  nav.popUntil((r) {
    if (r.settings.name == '/acceuil' || r.settings.name == '/home') {
      found = true;
      return true;
    }
    return r.isFirst;
  });
  if (!found) {
    nav.pushReplacementNamed('/acceuil', arguments: {
      'token': token ?? '',
      'organizationId': organizationId,
    });
  }
}

/// Enveloppe une page principale : le bouton / geste retour ramène à l'accueil.
class BackToHome extends StatelessWidget {
  final Widget child;
  final String? token;
  final String? organizationId;
  const BackToHome({Key? key, required this.child, this.token, this.organizationId}) : super(key: key);

  @override
  Widget build(BuildContext context) => PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) return;
          goHomeRoot(context, token: token, organizationId: organizationId);
        },
        child: child,
      );
}
