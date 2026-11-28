// Modal « Vente fermée » : affiché quand on veut acheter des billets
// pour un événement dont la vente est fermée (accueil, liste des événements).
import 'package:flutter/material.dart';

import 'l10n/l10n_global.dart';
import 'ticketplace/tp_ui.dart';

/// Vente ouverte : pas fermé, pas commencé, billetterie active
bool eventSaleOpen(Map? e) {
  if (e == null) return false;
  final closed = e['is_closed'] == true || e['is_closed'] == 1;
  final disabled = e['disable_ticket'] == 1 || e['disable_ticket'] == true;
  final date = DateTime.tryParse(e['date']?.toString() ?? '')?.toLocal();
  final started = date != null && !DateTime.now().isBefore(date);
  return !closed && !disabled && !started;
}

Future<void> showSaleClosedDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierColor: Colors.black.withOpacity(0.75),
    builder: (ctx) => Dialog(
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
            // Icône blanche dans un cercle à contour blanc
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: const Icon(Icons.event_busy_rounded, color: Colors.white, size: 30),
          ),
          const SizedBox(height: 18),
          Text(l10n.smSalesClosed,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontFamily: tpTitleFont, fontSize: 20 * tpTitleFs, fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 10),
          Text(l10n.saleClosedMessage,
              textAlign: TextAlign.center,
              style: TextStyle(fontFamily: tpFont, fontSize: 13.5, height: 1.45, color: Colors.white.withOpacity(0.75))),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            child: GestureDetector(
              onTap: () => Navigator.of(ctx).pop(),
              child: Container(
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: const LinearGradient(colors: [Color(0xFFD11A2A), Color(0xFFE6112A)]),
                ),
                child: Text(l10n.ok,
                    style: const TextStyle(fontFamily: tpFont, fontSize: 15, fontWeight: FontWeight.w800, color: Colors.white)),
              ),
            ),
          ),
        ]),
      ),
    ),
  );
}
