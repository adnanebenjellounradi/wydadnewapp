// Modal unique de l'appli (erreur, succès, alerte, info) — même UI que « Vente fermée » :
// fond bordeaux sombre, icône blanche dans un cercle à contour, titre Unbounded, bouton rouge.
import 'package:flutter/material.dart';
import 'ticketplace/tp_ui.dart';
import 'l10n/l10n_global.dart';

enum TpDialogKind { error, success, warning, info }

/// Modal « Bientôt disponible » (section désactivée : Wallet, Ticketplace…)
Future<void> showComingSoonDialog(BuildContext context, String title) => showTpDialog<void>(
      context,
      title: title,
      message: l10n.featureComingSoon,
      kind: TpDialogKind.info,
      icon: Icons.schedule_rounded,
    );

Future<T?> showTpDialog<T>(
  BuildContext context, {
  required String title,
  String? message,
  TpDialogKind kind = TpDialogKind.error,
  IconData? icon,
  Widget? extra, // contenu supplémentaire sous le message
  String? primaryLabel, // défaut : « Fermer »
  VoidCallback? onPrimary, // défaut : fermer le modal
  String? secondaryLabel,
  VoidCallback? onSecondary,
  bool dismissible = true,
}) {
  final ic = icon ??
      switch (kind) {
        TpDialogKind.error => Icons.error_outline_rounded,
        TpDialogKind.success => Icons.check_rounded,
        TpDialogKind.warning => Icons.warning_amber_rounded,
        TpDialogKind.info => Icons.info_outline_rounded,
      };
  // Accent discret selon le type (contour de l'icône)
  final accent = switch (kind) {
    TpDialogKind.success => const Color(0xFF7EE2A8),
    TpDialogKind.warning => tpGold,
    _ => Colors.white,
  };
  return showDialog<T>(
    context: context,
    barrierDismissible: dismissible,
    barrierColor: Colors.black.withOpacity(0.75),
    builder: (ctx) => PopScope(
      canPop: dismissible,
      child: Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: Container(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
          decoration: BoxDecoration(
            color: const Color(0xFF1A0306),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.08)),
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: accent, width: 2)),
              child: Icon(ic, color: accent, size: 30),
            ),
            const SizedBox(height: 18),
            Text(title,
                textAlign: TextAlign.center,
                // Titre : Unbounded, plus petit que l'ancien (20 → 15)
                style: const TextStyle(
                    fontFamily: tpTitleFont, fontSize: 15 * tpTitleFs, fontWeight: FontWeight.w700, color: Colors.white, height: 1.3)),
            if (message != null && message.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(message,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontFamily: tpFont, fontSize: 13.5, height: 1.45, color: Colors.white.withOpacity(0.75))),
            ],
            if (extra != null) ...[const SizedBox(height: 14), extra],
            const SizedBox(height: 22),
            _TpDialogButton(
              label: primaryLabel ?? l10n.close,
              filled: true,
              onTap: () {
                if (onPrimary != null) {
                  onPrimary();
                } else {
                  Navigator.of(ctx).pop();
                }
              },
            ),
            if (secondaryLabel != null) ...[
              const SizedBox(height: 10),
              _TpDialogButton(
                label: secondaryLabel,
                filled: false,
                onTap: () {
                  if (onSecondary != null) {
                    onSecondary();
                  } else {
                    Navigator.of(ctx).pop();
                  }
                },
              ),
            ],
          ]),
        ),
      ),
    ),
  );
}

/// Encadré d'information (fond blanc translucide) à mettre dans [extra]
class TpDialogNote extends StatelessWidget {
  final String text;
  final IconData icon;
  const TpDialogNote(this.text, {Key? key, this.icon = Icons.info_outline_rounded}) : super(key: key);
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.06),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.14)),
        ),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, color: Colors.white, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text,
                style: TextStyle(fontFamily: tpFont, fontSize: 12.5, height: 1.45, color: Colors.white.withOpacity(0.85))),
          ),
        ]),
      );
}

class _TpDialogButton extends StatelessWidget {
  final String label;
  final bool filled;
  final VoidCallback onTap;
  const _TpDialogButton({required this.label, required this.filled, required this.onTap});
  @override
  Widget build(BuildContext context) => SizedBox(
        width: double.infinity,
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: filled ? const LinearGradient(colors: [Color(0xFFD11A2A), Color(0xFFE6112A)]) : null,
              border: filled ? null : Border.all(color: Colors.white.withOpacity(0.3)),
            ),
            child: Text(label,
                style: const TextStyle(fontFamily: tpFont, fontSize: 15, fontWeight: FontWeight.w800, color: Colors.white)),
          ),
        ),
      );
}

/// Chargement plein écran (même style que les modals) ; fermer avec Navigator.of(context, rootNavigator: true).pop()
void showTpLoader(BuildContext context) {
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withOpacity(0.6),
    useRootNavigator: true,
    builder: (_) => PopScope(
      canPop: false,
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFF1A0306),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.08)),
          ),
          child: const CircularProgressIndicator(color: Colors.white),
        ),
      ),
    ),
  );
}
