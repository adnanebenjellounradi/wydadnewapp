// ═══════════════════════════════════════════════════════════════
// Règles communes : transfert et revente de billets
//   • Événement terminé (coup d'envoi + 2 h, comme « Matchs passés ») :
//     ni transfert ni revente, quel que soit le billet.
//   • Sinon, règles de transfert (tickets.dart d'origine) :
//     1. billet utilisé (status 3)            → non
//     2. billet imprimé (status 1)            → non
//     3. transfert accepté (billet ou commande transfer_status = 1) → oui
//     4. billet non transférable (is_transferable = 0) → non
//     5. transfert en attente (0) ou rejeté (2) → non
//     6. sinon, autorisé jusqu'à 6 h avant le coup d'envoi
//   • Avec l'événement (tickets.dart / swipetickets.dart) : QR code affiché → non,
//     et l'étape 6 devient « jusqu'à date_qr_code, sinon 5 h avant le coup d'envoi »
// ═══════════════════════════════════════════════════════════════

/// Date du coup d'envoi (heure locale, le « Z » éventuel est ignoré comme avant)
DateTime? tkEventDate(dynamic raw) {
  final s = raw?.toString().trim() ?? '';
  if (s.isEmpty) return null;
  return DateTime.tryParse(s.replaceAll('Z', ''));
}

/// L'événement est-il terminé ? (coup d'envoi + 2 h)
bool tkEventEnded(dynamic eventDate) {
  final d = tkEventDate(eventDate);
  return d != null && DateTime.now().isAfter(d.add(const Duration(hours: 2)));
}

/// Encore transférable : avant les 6 h qui précèdent le coup d'envoi
bool tkCanStillTransfer(dynamic eventDate) {
  final d = tkEventDate(eventDate);
  return d != null && DateTime.now().isBefore(d.subtract(const Duration(hours: 6)));
}

/// QR code affiché ? (règle de tickets.dart, heure du Maroc UTC+1)
///   • date_qr_code renseignée : de date_qr_code jusqu'à 1 h après le coup d'envoi
///   • sinon : à partir de 5 h avant le coup d'envoi
bool tkShouldShowQr(dynamic eventDate, dynamic dateQrCode) {
  try {
    // On utilise l'heure locale pour éviter les décalages UTC
    final now = DateTime.now();
    final ev = DateTime.parse(eventDate.toString());

    // Le QR code s'affiche jusqu'à 1 heure après le début du match
    final endShow = ev.add(const Duration(hours: 1));

    final q = dateQrCode?.toString().trim() ?? '';
    if (q.isNotEmpty) {
      final qr = DateTime.parse(q);
      // S'affiche à partir de la date qr et jusqu'à 1h après le début
      return !now.isBefore(qr) && now.isBefore(endShow);
    }

    // Fallback : s'affiche 5h avant et jusqu'à 1h après le début
    return now.isAfter(ev.subtract(const Duration(hours: 5))) && now.isBefore(endShow);
  } catch (_) {
    return false;
  }
}

/// Encore transférable (règle de tickets.dart) :
///   • date_qr_code renseignée : jusqu'à date_qr_code
///   • sinon : jusqu'à 5 h avant le coup d'envoi
bool tkCanStillTransferQr(dynamic eventDate, dynamic dateQrCode) {
  try {
    final now = DateTime.now();
    final q = dateQrCode?.toString().trim() ?? '';
    if (q.isNotEmpty) return now.isBefore(DateTime.parse(q));
    final ev = tkEventDate(eventDate);
    return ev != null && now.isBefore(ev.subtract(const Duration(hours: 5)));
  } catch (_) {
    return false;
  }
}

int _i(dynamic v, [int def = 0]) => v is int ? v : int.tryParse('${v ?? ''}') ?? def;

/// Le billet peut-il être transféré ?
bool tkTransferAllowed({
  required dynamic eventDate,
  required dynamic ticketStatus,
  required dynamic isTransferable,
  dynamic transferStatus,
  dynamic orderTransferStatus,
  /// Événement (Map) : si fourni, règles de tickets.dart avec QR code et date_qr_code
  Map? event,
}) {
  if (tkEventEnded(eventDate)) return false;
  // QR code déjà affiché → plus de transfert
  if (event != null && tkShouldShowQr(eventDate, event['date_qr_code'])) return false;
  final st = _i(ticketStatus);
  final ts = _i(transferStatus, 20);
  final ots = _i(orderTransferStatus, 20);
  if (st == 3) return false; // utilisé
  if (st == 1) return false; // imprimé
  if (ts == 1 || ots == 1) return true; // transfert accepté
  if (_i(isTransferable) == 0) return false; // non transférable
  if (ts == 0 || ts == 2) return false; // en attente / rejeté
  return event != null
      ? tkCanStillTransferQr(eventDate, event['date_qr_code'])
      : tkCanStillTransfer(eventDate);
}
