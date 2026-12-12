// ═══════════════════════════════════════════════════════════════
// Ticketplace — composants partagés (style maquette WAC-Ticketplace)
// ═══════════════════════════════════════════════════════════════
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'ticketplace_service.dart';
import '/wallet/wallet_service.dart';
import '/wallet/wallet_create_page.dart';
import '../l10n/l10n_global.dart';
import 'pay_config.dart';
import '../app_gate.dart';

// ─── Palette ──────────────────────────────────────────────────
const tpBg1 = Color(0xFF4A0710);
const tpBg2 = Color(0xFF23030A);
const tpBg3 = Color(0xFF120104);
const tpCard = Color(0xFF1A0207);
const tpLine = Color(0x17FFFFFF); // .09
const tpBrand = Color(0xFFA8161F);
const tpGold = Color(0xFFF2C66D);
const tpErr = Color(0xFFFF8A80);
const tpMuted = Color(0x9EFFFFFF); // .62
const tpFaint = Color(0x73FFFFFF); // .45
const tpFont = 'Inter'; // texte (maquette : --ui)
const tpTitleFont = 'Unbounded'; // titres (maquette : --title)

/// Frais Ticketplace venant de l'API organization-setting
/// (resale_seller_fee_percentage / resale_buyer_fee_percentage ; 5 % et 7 % par défaut)
double get tpSellFee => TpPayConfig.cached.sellerFeePct / 100;
double get tpBuyFee => TpPayConfig.cached.buyerFeePct / 100;

/// « 7 % », « 2,5 % »
String tpPct(double p) => '${p % 1 == 0 ? p.toStringAsFixed(0) : p.toStringAsFixed(1).replaceAll('.', ',')} %';
String get tpSellFeeLabel => tpPct(TpPayConfig.cached.sellerFeePct);
String get tpBuyFeeLabel => tpPct(TpPayConfig.cached.buyerFeePct);
const double tpCoef = 2;

// ─── Helpers numériques / dates ───────────────────────────────
double tpNum(dynamic v) {
  if (v is num) return v.toDouble();
  if (v == null) return 0;
  return double.tryParse(v.toString().replaceAll(' ', '').replaceAll(',', '.')) ?? 0;
}

int tpInt(dynamic v) => v is int ? v : int.tryParse(v?.toString() ?? '') ?? 0;

/// "1 234,50 MAD"
String tpMad(num v) {
  final neg = v < 0;
  final cents = (v.abs() * 100).round();
  final intPart = (cents ~/ 100).toString();
  final dec = (cents % 100).toString().padLeft(2, '0');
  final buf = StringBuffer();
  for (var i = 0; i < intPart.length; i++) {
    if (i > 0 && (intPart.length - i) % 3 == 0) buf.write(' ');
    buf.write(intPart[i]);
  }
  return '${neg ? '− ' : ''}$buf,$dec MAD';
}

/// Saisie utilisateur "560", "560,5" → 560.5 ; null si invalide
double? tpParsePrice(String raw) {
  final s = raw.trim().replaceAll(' ', '').replaceAll(' ', '').replaceAll(',', '.');
  if (s.isEmpty) return null;
  return double.tryParse(s);
}

DateTime? tpParseDate(dynamic raw) {
  if (raw == null) return null;
  return DateTime.tryParse(raw.toString().replaceAll('Z', ''));
}

String _cap(String s) => s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

/// "Sam. 22/11 · 20:00"
String tpEventDate(dynamic raw) {
  final d = tpParseDate(raw);
  if (d == null) return raw?.toString() ?? '';
  return _cap(DateFormat("EEE dd/MM/yyyy · HH:mm", 'fr_FR').format(d));
}

/// Fin de revente = coup d'envoi − 2 h
DateTime? tpCloseDate(dynamic eventDate) => tpParseDate(eventDate)?.subtract(const Duration(hours: 2));

/// "26/11 · 18:00"
String tpCloseShort(dynamic eventDate) {
  final d = tpCloseDate(eventDate);
  return d == null ? '' : DateFormat('dd/MM · HH:mm').format(d);
}

/// "sam. 26 nov. à 18:00"
String tpCloseLong(dynamic eventDate) {
  final d = tpCloseDate(eventDate);
  return d == null ? '' : DateFormat("EEE d MMM 'à' HH:mm", 'fr_FR').format(d);
}

String? tpEventImage(Map e) {
  for (final k in ['image', 'banner', 'image_url', 'picture', 'thumbnail', 'cover']) {
    final v = e[k]?.toString() ?? '';
    if (v.isEmpty) continue;
    if (v.startsWith('http')) return v;
    return 'https://ticketing.ma/${v.startsWith('/') ? v.substring(1) : v}';
  }
  return null;
}

// ─── Helpers annonces (my-listings) ───────────────────────────
// Statuts : 0 Disponible | 1 Vendu | 2 Annulé | 3 Réservé | 4 Expiré
int tpListingStatus(Map l) => tpInt(l['status']);
bool tpListingActive(Map l) {
  final s = tpListingStatus(l);
  return s == 0 || s == 3;
}

int tpListingEventId(Map l) => tpInt(l['event']?['id'] ?? l['event_id']);
int tpListingCount(Map l) {
  final n = tpInt(l['tickets_count']);
  return n > 0 ? n : tpListingChildIds(l).length.clamp(1, 99);
}

List<int> tpListingChildIds(Map l) {
  final raw = l['order_child_ids'] ?? l['ticket_ids'] ?? l['order_children'];
  if (raw is! List) return <int>[];
  return raw
      .map((e) => e is Map ? tpInt(e['id'] ?? e['order_child_id']) : tpInt(e))
      .where((e) => e > 0)
      .toList();
}

/// Montant total de l'offre : resale_price = prix TOTAL du lot (doc API)
double tpListingTotal(Map l) => tpNum(l['resale_price']);

double tpListingNet(Map l) {
  final n = l['seller_net_amount'];
  if (n != null) return tpNum(n);
  return tpListingTotal(l) * (1 - tpSellFee);
}

/// Prix d'origine total (original_price / ticket.price = prix facial unitaire)
double? tpListingOriginalTotal(Map l) {
  final u = l['original_price'] ?? l['ticket']?['price'];
  if (u != null && tpNum(u) > 0) return tpNum(u) * tpListingCount(l);
  return null;
}

/// Billets d'une annonce + prix d'origine, retrouvés depuis la commande
/// (my-listings ne renvoie pas les order_child_ids : les billets mis en vente ont status = 2)
class TpListingTickets {
  final List<int> ids;
  final double? originalTotal;
  const TpListingTickets(this.ids, this.originalTotal);
}

Future<TpListingTickets> tpResolveListingTickets(String token, Map l) async {
  final direct = tpListingChildIds(l);
  final eventId = tpListingEventId(l);
  final ticketId = tpInt(l['ticket']?['id'] ?? l['ticket_id']);
  final seatIds = ((l['seats'] as List?) ?? [])
      .whereType<Map>()
      .map((e) => tpInt(e['ticket_data_id']))
      .where((e) => e > 0)
      .toSet();
  final ids = <int>[...direct];
  double unit = 0;
  if (eventId > 0) {
    try {
      final uri = Uri.parse('https://ticketing.ma/api/customer/orders')
          .replace(queryParameters: {'event_id': '$eventId', 'offset': '0', 'limit': '50', 'appversion': await AppGate.installedVersion()});
      final res = await http.get(uri, headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      }).timeout(const Duration(seconds: 13));
      final data = jsonDecode(res.body);
      if (res.statusCode == 200 && data['success'] == true) {
        for (final o in (data['data'] as List? ?? [])) {
          if (o is! Map) continue;
          if (ticketId > 0 && tpInt(o['ticket']?['id']) != ticketId) continue;
          if (unit == 0) unit = tpNum(o['ticket']?['price']);
          if (direct.isNotEmpty) continue;
          for (final c in (o['order_child'] as List? ?? [])) {
            if (c is! Map) continue;
            final tdId = tpInt(c['ticket_data']?['id'] ?? c['ticket_data_id']);
            final match = seatIds.isNotEmpty ? seatIds.contains(tdId) : tpInt(c['status']) == 2;
            if (match && tpInt(c['id']) > 0) ids.add(tpInt(c['id']));
          }
        }
      }
    } catch (e) {
      debugPrint('tpResolveListingTickets: $e');
    }
  }
  final orig = tpListingOriginalTotal(l) ?? (unit > 0 ? unit * tpListingCount(l) : null);
  return TpListingTickets(ids, orig);
}

String tpListingRef(Map l) => (l['reference'] ?? l['ref'] ?? 'RSV-${l['id']}').toString();

// ─── Fond ─────────────────────────────────────────────────────
class TpBackground extends StatelessWidget {
  const TpBackground({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [tpBg1, tpBg2, tpBg3],
            stops: [0.0, 0.3, 1.0],
          ),
        ),
      ),
      Positioned(
        top: -140,
        left: 0,
        right: 0,
        child: Center(
          child: Container(
            width: 520,
            height: 520,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [const Color(0xFFC8172A).withOpacity(0.45), const Color(0x00C8172A)],
                stops: const [0.0, 0.62],
              ),
            ),
          ),
        ),
      ),
    ]);
  }
}

/// Écran standard : fond + SafeArea + contenu défilant + barre basse optionnelle
class TpScaffold extends StatelessWidget {
  final Widget body;
  final Widget? bottom;
  final Widget? overlay;
  const TpScaffold({Key? key, required this.body, this.bottom, this.overlay}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tpBg3,
      body: Stack(children: [
        const Positioned.fill(child: TpBackground()),
        SafeArea(
          bottom: false,
          child: Column(children: [
            Expanded(child: body),
            if (bottom != null) bottom!,
          ]),
        ),
        if (overlay != null) overlay!,
      ]),
    );
  }
}

// ─── En-tête intérieur (‹ + titre) ────────────────────────────
class TpHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;
  final Widget? trailing;
  const TpHeader({Key? key, this.title = '', this.onBack, this.trailing}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 6, 16, 0),
      child: SizedBox(
        height: 48,
        child: Row(children: [
          IconButton(
            onPressed: onBack ?? () => Navigator.maybePop(context),
            icon: const Icon(Icons.chevron_left_rounded, color: Colors.white, size: 30),
          ),
          Expanded(
            child: Text(title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    fontFamily: tpFont, fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
          ),
          if (trailing != null) trailing!,
        ]),
      ),
    );
  }
}

// ─── Typo ─────────────────────────────────────────────────────
class TpLab extends StatelessWidget {
  final String text;
  final Color color;
  const TpLab(this.text, {Key? key, this.color = tpFaint}) : super(key: key);
  @override
  Widget build(BuildContext context) => Text(text,
      style: TextStyle(
          fontFamily: tpFont, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.2, color: color));
}

class TpTitle extends StatelessWidget {
  final String text;
  final double size;
  final TextAlign align;
  const TpTitle(this.text, {Key? key, this.size = 20, this.align = TextAlign.start}) : super(key: key);
  @override
  Widget build(BuildContext context) => Text(text,
      textAlign: align,
      style: tpTitleText(size: size));
}

class TpSub extends StatelessWidget {
  final String text;
  const TpSub(this.text, {Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(text, style: const TextStyle(fontFamily: tpFont, fontSize: 12, color: Color(0xCCFFFFFF))),
      );
}

class TpSh2 extends StatelessWidget {
  final String text;
  const TpSh2(this.text, {Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 24),
        child: Text(text.toUpperCase(),
            style: const TextStyle(
                fontFamily: tpFont,
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
                color: Colors.white)),
      );
}

/// Échelle globale des textes (Inter) et des titres (Unbounded) — appli mobile compacte
const double tpFs = 0.9;
const double tpTitleFs = 0.82;

TextStyle tpText({double size = 14, FontWeight w = FontWeight.w500, Color color = Colors.white, double? h}) =>
    TextStyle(fontFamily: tpFont, fontSize: size * tpFs, fontWeight: w, color: color, height: h);

/// Titres et montants mis en avant (Unbounded 700, letter-spacing -0.01em)
TextStyle tpTitleText({double size = 16, Color color = Colors.white, FontWeight w = FontWeight.w700}) =>
    TextStyle(
        fontFamily: tpTitleFont,
        fontSize: size * tpTitleFs,
        fontWeight: w,
        color: color,
        height: 1.15,
        letterSpacing: -0.01 * size * tpTitleFs);

// ═══════════════════════════════════════════════════════════════
// FILTRE PAR SPORT (Événements + Ticketplace, partagé)
// ═══════════════════════════════════════════════════════════════
final ValueNotifier<String> tpSport = ValueNotifier<String>('all');

/// 'foot' | 'basket' | 'other' à partir du champ type / sport de l'événement
String tpSportOf(Map e) {
  final t = '${e['sport'] ?? e['type'] ?? e['event_type'] ?? e['category'] ?? ''}'.toLowerCase();
  if (t.contains('basket')) return 'basket';
  if (t.contains('foot') || t.contains('soccer') || t.isEmpty) return 'foot';
  return 'other';
}

bool tpSportMatch(Map e) => tpSport.value == 'all' || tpSportOf(e) == tpSport.value;

List<List<Object>> get tpSports => [
  ['all', l10n.tpAll, Icons.grid_view_rounded],
  ['foot', l10n.tpFootball, Icons.sports_soccer],
  ['basket', l10n.tpBasketball, Icons.sports_basketball],
];

/// En-tête « Événements » + pastille de filtre (.hd .sfb / .smenu)
class TpEventsHeader extends StatelessWidget {
  final VoidCallback? onChanged;
  const TpEventsHeader({Key? key, this.onChanged}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: tpSport,
      builder: (context, sp, _) {
        final cur = tpSports.firstWhere((x) => x[0] == sp, orElse: () => tpSports.first);
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 4),
          child: Row(children: [
            Expanded(child: Text(l10n.tpEvents, style: tpTitleText(size: 24))),
            PopupMenuButton<String>(
              offset: const Offset(0, 44),
              color: const Color(0xFF2A060C),
              elevation: 18,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: const BorderSide(color: Color(0x24FFFFFF)),
              ),
              onSelected: (v) {
                tpSport.value = v;
                onChanged?.call();
              },
              itemBuilder: (_) => [
                PopupMenuItem<String>(
                  enabled: false,
                  height: 30,
                  child: Text(l10n.tpEventTypeCaps,
                      style: tpText(size: 11, w: FontWeight.w800, color: tpFaint).copyWith(letterSpacing: 1.3)),
                ),
                for (final x in tpSports)
                  PopupMenuItem<String>(
                    value: x[0] as String,
                    height: 42,
                    child: Row(children: [
                      Icon(x[2] as IconData, size: 16, color: Colors.white),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(x[1] as String,
                            style: tpText(size: 14, w: sp == x[0] ? FontWeight.w800 : FontWeight.w600)),
                      ),
                      if (sp == x[0]) const Icon(Icons.check_rounded, size: 16, color: Colors.white),
                    ]),
                  ),
              ],
              child: Container(
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: const Color(0x14FFFFFF),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0x40FFFFFF)),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.tune_rounded, size: 15, color: Colors.white),
                  const SizedBox(width: 6),
                  Text(cur[1] as String, style: tpText(size: 13, w: FontWeight.w700)),
                  const SizedBox(width: 4),
                  const Icon(Icons.keyboard_arrow_down_rounded, size: 16, color: Colors.white),
                ]),
              ),
            ),
          ]),
        );
      },
    );
  }
}

/// Onglets Billetterie | Ticketplace (.seg)
class TpSegTabs extends StatelessWidget {
  final bool ticketplace;
  final VoidCallback? onBilletterie;
  final VoidCallback? onTicketplace;
  const TpSegTabs({Key? key, required this.ticketplace, this.onBilletterie, this.onTicketplace}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    Widget tab(String label, bool on, VoidCallback? onTap) => Expanded(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: on ? null : onTap,
            child: Container(
              decoration: BoxDecoration(
                color: on ? const Color(0x1FFFFFFF) : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: Text(label,
                  style: tpText(
                      size: 14,
                      w: on ? FontWeight.w700 : FontWeight.w500,
                      color: on ? Colors.white : const Color(0x99FFFFFF))),
            ),
          ),
        );
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      height: 38,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: const Color(0x0DFFFFFF),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0x1AFFFFFF)),
      ),
      child: Row(children: [
        tab(l10n.tpTicketing, !ticketplace, onBilletterie),
        tab('Ticketplace', ticketplace, onTicketplace),
      ]),
    );
  }
}

// ─── Récapitulatif (.rc) ──────────────────────────────────────
class TpKv {
  final String k;
  final String v;
  const TpKv(this.k, this.v);
}

class TpRecap extends StatelessWidget {
  final List<TpKv> rows;
  final TpKv? total;
  final bool boxed;
  const TpRecap({Key? key, required this.rows, this.total, this.boxed = true}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final items = <Widget>[];
    for (var i = 0; i < rows.length; i++) {
      final last = i == rows.length - 1 && total == null;
      items.add(Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
            border: last ? null : const Border(bottom: BorderSide(color: Color(0x14FFFFFF)))),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(rows[i].k, style: tpText(color: tpMuted)),
          const SizedBox(width: 12),
          Expanded(
              child: Text(rows[i].v,
                  textAlign: TextAlign.right, style: tpText(w: FontWeight.w700))),
        ]),
      ));
    }
    if (total != null) {
      items.add(Padding(
        padding: const EdgeInsets.fromLTRB(0, 12, 0, 14),
        child: boxed
            ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(total!.k, style: tpText(size: 13.5, w: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(total!.v, style: tpTitleText(size: 22)),
              ])
            : Row(children: [
                Expanded(child: Text(total!.k, style: tpText(w: FontWeight.w800))),
                Text(total!.v, style: tpTitleText(size: 16)),
              ]),
      ));
    }
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: EdgeInsets.symmetric(horizontal: boxed ? 14 : 0, vertical: 4),
      decoration: boxed
          ? BoxDecoration(
              borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0x29FFFFFF)))
          : null,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: items),
    );
  }
}

/// Bandeau "Prix par billet"
class TpPpb extends StatelessWidget {
  final String label;
  final String value;
  const TpPpb(this.label, this.value, {Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(top: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0x40FFFFFF))),
        child: Row(children: [
          const Icon(Icons.info_outline_rounded, size: 16, color: tpMuted),
          const SizedBox(width: 8),
          Expanded(child: Text(label, style: tpText(size: 13.5, color: tpMuted))),
          Text(value, style: tpText(size: 13.5, w: FontWeight.w800)),
        ]),
      );
}

// ─── Messages ─────────────────────────────────────────────────
class TpInfo extends StatelessWidget {
  final String text;
  final IconData icon;
  final Widget? rich;
  const TpInfo(this.text, {Key? key, this.icon = Icons.info_outline_rounded, this.rich}) : super(key: key);
  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(top: 14),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(color: const Color(0x0FFFFFFF), borderRadius: BorderRadius.circular(12)),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, size: 17, color: const Color(0xC7FFFFFF)),
          const SizedBox(width: 10),
          Expanded(
              child: rich ?? Text(text, style: tpText(size: 12.5, color: const Color(0xC7FFFFFF), h: 1.45))),
        ]),
      );
}

class TpNote extends StatelessWidget {
  final String text;
  const TpNote(this.text, {Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 18),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Icon(Icons.info_outline_rounded, size: 17, color: Color(0xB8FFFFFF)),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: tpText(size: 13, color: const Color(0xB8FFFFFF), h: 1.45))),
        ]),
      );
}

class TpAlert extends StatelessWidget {
  final String text;
  const TpAlert(this.text, {Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(color: tpErr.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
        child: Text(text, style: tpText(size: 13, color: const Color(0xFFFFB3AC), h: 1.45)),
      );
}

class TpToast extends StatelessWidget {
  final String text;
  const TpToast(this.text, {Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        margin: const EdgeInsets.only(top: 14),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(color: const Color(0x1AFFFFFF), borderRadius: BorderRadius.circular(12)),
        child: Text(text, style: tpText(size: 13.5, h: 1.45)),
      );
}

// ─── Boutons ──────────────────────────────────────────────────
class TpCta extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool enabled;
  final IconData? icon;
  final bool red;
  final bool loading;
  const TpCta(
      {Key? key,
      required this.label,
      this.onTap,
      this.enabled = true,
      this.icon,
      this.red = false,
      this.loading = false})
      : super(key: key);
  @override
  Widget build(BuildContext context) {
    final active = enabled && !loading && onTap != null;
    final fg = red ? Colors.white : tpBrand;
    return Opacity(
      opacity: enabled ? 1 : 0.45,
      child: GestureDetector(
        onTap: active ? onTap : null,
        child: Container(
          height: 54,
          width: double.infinity,
          decoration: BoxDecoration(
            color: red ? const Color(0xFFC62828) : Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: const [BoxShadow(color: Color(0x73000000), blurRadius: 30, offset: Offset(0, 12))],
          ),
          alignment: Alignment.center,
          child: loading
              ? SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.4, color: fg))
              : Row(mainAxisSize: MainAxisSize.min, children: [
                  if (icon != null) ...[Icon(icon, size: 19, color: fg), const SizedBox(width: 8)],
                  Flexible(
                    child: Text(label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: tpText(size: 16, w: FontWeight.w800, color: fg)),
                  ),
                ]),
        ),
      ),
    );
  }
}

class TpCta2 extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const TpCta2({Key? key, required this.label, required this.onTap}) : super(key: key);
  @override
  Widget build(BuildContext context) => Center(
        child: TextButton(
          onPressed: onTap,
          child: Text(label, style: tpText(size: 14, w: FontWeight.w600, color: const Color(0xCCFFFFFF))),
        ),
      );
}

class TpHint extends StatelessWidget {
  final String text;
  const TpHint(this.text, {Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(text, textAlign: TextAlign.center, style: tpText(size: 12, color: tpFaint)),
      );
}

/// Barre basse "collante" avec dégradé (.bottom)
class TpBottom extends StatelessWidget {
  final List<Widget> children;
  /// Espace (px) entre le bouton et le bas de l'écran, AU-DESSUS de la barre système
  final double bottomGap;
  const TpBottom({Key? key, required this.children, this.bottomGap = 50}) : super(key: key);
  @override
  Widget build(BuildContext context) => Container(
        padding: EdgeInsets.fromLTRB(20, 18, 20, bottomGap + MediaQuery.of(context).viewPadding.bottom),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0x00120104), Color(0xFF140105)],
            stops: [0.0, 0.38],
          ),
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: children),
      );
}

class TpWhiteBtn extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final double height;
  final double fontSize;
  final bool enabled;
  const TpWhiteBtn(
      {Key? key, required this.label, this.onTap, this.height = 36, this.fontSize = 13, this.enabled = true})
      : super(key: key);
  @override
  Widget build(BuildContext context) => Opacity(
        opacity: enabled ? 1 : 0.4,
        child: GestureDetector(
          onTap: enabled ? onTap : null,
          child: Container(
            height: height,
            padding: EdgeInsets.symmetric(horizontal: height < 40 ? 8 : 14),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
            child: Row(mainAxisSize: MainAxisSize.min, mainAxisAlignment: MainAxisAlignment.center, children: [
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(label, maxLines: 1, style: tpText(size: fontSize, w: FontWeight.w800, color: tpBrand)),
                ),
              ),
            ]),
          ),
        ),
      );
}

class TpOutlineBtn extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  const TpOutlineBtn({Key? key, required this.label, this.onTap}) : super(key: key);
  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          height: 42,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0x73FFFFFF))),
          child: Row(mainAxisSize: MainAxisSize.min, mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(label, style: tpText(size: 14, w: FontWeight.w800)),
          ]),
        ),
      );
}

class TpLink extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final Color color;
  final IconData? icon;
  final double size;
  const TpLink(
      {Key? key, required this.label, this.onTap, this.color = Colors.white, this.icon, this.size = 13})
      : super(key: key);
  @override
  Widget build(BuildContext context) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Opacity(
          opacity: onTap == null ? 0.4 : 1,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              if (icon != null) ...[Icon(icon, size: 16, color: color), const SizedBox(width: 6)],
              Text(label, style: tpText(size: size, w: FontWeight.w700, color: color)),
            ]),
          ),
        ),
      );
}

class TpTile extends StatelessWidget {
  final IconData icon;
  final double size;
  final Color bg;
  final Color color;
  const TpTile(this.icon,
      {Key? key, this.size = 42, this.bg = const Color(0x14FFFFFF), this.color = Colors.white})
      : super(key: key);
  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(size * 0.26)),
        child: Icon(icon, color: color, size: size * 0.48),
      );
}

class TpChip extends StatelessWidget {
  final String label;
  final bool on;
  final VoidCallback onTap;
  const TpChip({Key? key, required this.label, required this.on, required this.onTap}) : super(key: key);
  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          height: 34,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: on ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: on ? Colors.white : const Color(0x33FFFFFF)),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Text(label, style: tpText(size: 12.5, w: FontWeight.w700, color: on ? tpBrand : Colors.white)),
          ]),
        ),
      );
}

// ─── Cases à cocher / radios (.chk) ───────────────────────────
class TpBox extends StatelessWidget {
  final bool on;
  const TpBox(this.on, {Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Container(
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          color: on ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: on ? Colors.white : const Color(0x73FFFFFF), width: 2),
        ),
        child: on ? const Icon(Icons.check_rounded, size: 15, color: tpBrand) : null,
      );
}

class TpRadio extends StatelessWidget {
  final bool on;
  const TpRadio(this.on, {Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Container(
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: on ? Colors.white : const Color(0x73FFFFFF), width: on ? 6 : 2),
        ),
      );
}

/// Ligne cochable. [card] = style encadré (.chk.tk)
class TpCheckRow extends StatelessWidget {
  final bool on;
  final VoidCallback? onTap;
  final Widget leading;
  final Widget child;
  final Widget? trailing;
  final bool card;
  const TpCheckRow({
    Key? key,
    required this.on,
    required this.onTap,
    required this.leading,
    required this.child,
    this.trailing,
    this.card = true,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          margin: EdgeInsets.only(top: card ? 8 : 0),
          padding: card ? const EdgeInsets.symmetric(horizontal: 14, vertical: 12) : const EdgeInsets.symmetric(vertical: 10),
          decoration: card
              ? BoxDecoration(
                  color: on ? const Color(0x14FFFFFF) : Colors.transparent,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: on ? Colors.white : const Color(0x29FFFFFF)),
                )
              : null,
          child: Row(crossAxisAlignment: card ? CrossAxisAlignment.center : CrossAxisAlignment.start, children: [
            leading,
            const SizedBox(width: 12),
            Expanded(child: child),
            if (trailing != null) ...[const SizedBox(width: 10), trailing!],
          ]),
        ),
      );
}

// ─── Champ de prix (.field) ───────────────────────────────────
class TpPriceField extends StatelessWidget {
  final TextEditingController controller;
  final bool error;
  final String hint;
  final bool enabled;
  final ValueChanged<String> onChanged;
  const TpPriceField({
    Key? key,
    required this.controller,
    required this.onChanged,
    this.error = false,
    this.hint = '',
    this.enabled = true,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) => Opacity(
        opacity: enabled ? 1 : 0.5,
        child: Container(
          margin: const EdgeInsets.only(top: 10),
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: const Color(0x14FFFFFF),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: error ? tpErr : Colors.transparent, width: 1.5),
          ),
          child: Row(children: [
            Expanded(
              child: TextField(
                controller: controller,
                enabled: enabled,
                onChanged: onChanged,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
                cursorColor: Colors.white,
                style: tpText(size: 24, w: FontWeight.w800),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: hint,
                  hintStyle: tpText(size: 24, w: FontWeight.w800, color: const Color(0x4DFFFFFF)),
                ),
              ),
            ),
            Text('MAD', style: tpText(size: 14, w: FontWeight.w700, color: tpMuted)),
          ]),
        ),
      );
}

// ─── Étapes (Billets / Prix / Vérification) ───────────────────
class TpStepper extends StatelessWidget {
  final int step;
  const TpStepper(this.step, {Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final labels = [l10n.tpTickets, l10n.tpPrice, l10n.tpReview];
    final items = <Widget>[];
    for (var i = 0; i < 3; i++) {
      final n = i + 1;
      final on = n == step, ok = n < step;
      if (i > 0) items.add(Container(width: 14, height: 1, color: const Color(0x40FFFFFF), margin: const EdgeInsets.symmetric(horizontal: 8)));
      items.add(Row(mainAxisSize: MainAxisSize.min, children: [
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: on ? Colors.white : ok ? const Color(0x2EFFFFFF) : Colors.transparent,
            border: Border.all(color: on ? Colors.white : ok ? Colors.transparent : const Color(0x59FFFFFF), width: 1.5),
          ),
          alignment: Alignment.center,
          child: Text(ok ? '✓' : '$n',
              style: tpText(size: 11, w: FontWeight.w800, color: on ? tpBrand : Colors.white)),
        ),
        const SizedBox(width: 6),
        Text(labels[i], style: tpText(size: 12.5, w: FontWeight.w700, color: on ? Colors.white : tpFaint)),
      ]));
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(mainAxisSize: MainAxisSize.min, children: items),
      ),
    );
  }
}

// ─── Héros de confirmation (.hero) ────────────────────────────
class TpHero extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? big;
  final String? text;
  final double top;
  final bool whiteBadge;
  const TpHero({
    Key? key,
    this.icon = Icons.check_rounded,
    required this.title,
    this.big,
    this.text,
    this.top = 60,
    this.whiteBadge = true,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.fromLTRB(24, top, 24, 0),
        child: Column(children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
                shape: BoxShape.circle, color: whiteBadge ? Colors.white : const Color(0x1FFFFFFF)),
            child: Icon(icon, size: 32, color: whiteBadge ? tpBrand : Colors.white),
          ),
          const SizedBox(height: 16),
          TpTitle(title, size: 22, align: TextAlign.center),
          if (big != null) ...[
            const SizedBox(height: 10),
            Text(big!, style: tpTitleText(size: 30)),
          ],
          if (text != null) ...[
            const SizedBox(height: 10),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 300),
              child: Text(text!, textAlign: TextAlign.center, style: tpText(size: 14, color: tpMuted, h: 1.5)),
            ),
          ],
        ]),
      );
}

// ─── Bottom sheet (.sheet) ────────────────────────────────────
Future<T?> showTpSheet<T>(BuildContext context, {required WidgetBuilder builder}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: const Color(0xB3000000),
    builder: (ctx) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
      child: Container(
        constraints: BoxConstraints(maxHeight: MediaQuery.of(ctx).size.height * 0.88),
        decoration: const BoxDecoration(
          color: Color(0xFF22030A),
          borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
          border: Border(top: BorderSide(color: Color(0x1FFFFFFF))),
        ),
        child: SafeArea(
          top: false, // ajoute la hauteur de la barre système
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 50), // bouton à 50 px du bas
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(color: const Color(0x40FFFFFF), borderRadius: BorderRadius.circular(2)),
                ),
              ),
              builder(ctx),
            ]),
          ),
        ),
      ),
    ),
  );
}

/// Clavier PIN Wydad Pay → renvoie le code à 4 chiffres (ou null)
Future<String?> showTpPinSheet(BuildContext context, {required double amount}) {
  return showTpSheet<String>(context, builder: (ctx) {
    String pin = '';
    return StatefulBuilder(builder: (ctx, setS) {
      void key(String k) {
        setS(() {
          if (k == '⌫') {
            if (pin.isNotEmpty) pin = pin.substring(0, pin.length - 1);
          } else if (pin.length < 4) {
            pin += k;
          }
        });
        if (pin.length == 4) {
          Future.delayed(const Duration(milliseconds: 350), () {
            if (Navigator.of(ctx).canPop()) Navigator.of(ctx).pop(pin);
          });
        }
      }

      const keys = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '', '0', '⌫'];
      return Column(mainAxisSize: MainAxisSize.min, children: [
        TpTitle(l10n.tpPinCode, size: 18, align: TextAlign.center),
        const SizedBox(height: 8),
        Text.rich(
          TextSpan(children: [
            TextSpan(text: l10n.tpEnterPinToPay),
            TextSpan(text: tpMad(amount), style: tpText(w: FontWeight.w800)),
            TextSpan(text: l10n.tpWithWydadPay),
          ]),
          textAlign: TextAlign.center,
          style: tpText(size: 14, color: tpMuted),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
              4,
              (i) => Container(
                    width: 16,
                    height: 16,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: i < pin.length ? Colors.white : Colors.transparent,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  )),
        ),
        const SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 2.2,
          mainAxisSpacing: 6,
          crossAxisSpacing: 6,
          children: keys
              .map((k) => k.isEmpty
                  ? const SizedBox()
                  : InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => key(k),
                      child: Center(child: Text(k, style: tpText(size: 24, w: FontWeight.w600))),
                    ))
              .toList(),
        ),
        const SizedBox(height: 8),
        Text(l10n.tpNothingDebited, style: tpText(size: 12, color: tpMuted)),
      ]);
    });
  });
}

// ═══════════════════════════════════════════════════════════════
// ACTIONS VENDEUR PARTAGÉES (Mes annonces + Commande)
// ═══════════════════════════════════════════════════════════════

/// Feuille "Retirer l'offre ?" → true si l'offre a été retirée
Future<bool> tpCancelListing(BuildContext context, {required String token, required Map listing}) async {
  final ok = await showTpSheet<bool>(context, builder: (ctx) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      TpTitle(l10n.tpRemoveOfferQ, size: 18),
      const SizedBox(height: 8),
      Text(
          l10n.tpRemoveOfferText,
          style: tpText(size: 14, color: tpMuted, h: 1.5)),
      const SizedBox(height: 18),
      TpCta(label: l10n.tpRemoveOffer, red: true, onTap: () => Navigator.pop(ctx, true)),
      TpCta2(label: l10n.tpKeepOffer, onTap: () => Navigator.pop(ctx, false)),
    ]);
  });
  if (ok != true) return false;
  final res = await TicketplaceService.cancelResale(token: token, resaleTicketId: tpInt(listing['id']));
  if (res != null && res['success'] == true) return true;
  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(res?['message']?.toString() ?? l10n.tpRemoveOfferFailed),
      backgroundColor: const Color(0xFFC62828),
    ));
  }
  return false;
}

/// Feuille "Modifier le prix" → nouveau montant si enregistré
/// (pas d'endpoint PATCH : retrait puis republication avec les mêmes billets)
Future<double?> tpEditListingPrice(BuildContext context,
    {required String token, required Map listing, String title = '', TpListingTickets? known}) async {
  final resolved = known ?? await tpResolveListingTickets(token, listing);
  if (!context.mounted) return null;
  final ids = resolved.ids;
  final n = tpListingCount(listing);
  final origT = resolved.originalTotal;
  final mn = (origT != null && origT > 0) ? origT : null;
  final mx = mn != null ? mn * tpCoef : null;
  final ctrl = TextEditingController(text: tpListingTotal(listing).toStringAsFixed(0));
  final cat = listing['ticket']?['name']?.toString() ?? listing['ticket_name']?.toString() ?? '';

  final value = await showTpSheet<double>(context, builder: (ctx) {
    return StatefulBuilder(builder: (ctx, setS) {
      final t = tpParsePrice(ctrl.text);
      String e = '';
      if (t == null || t <= 0) {
        e = l10n.tpEnterValidAmount;
      } else if (mn != null && t < mn) {
        e = l10n.tpMinimumX('${tpMad(mn)}');
      } else if (mx != null && t > mx) {
        e = l10n.tpMaximumX('${tpMad(mx)}');
      }
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        TpTitle(l10n.tpEditPrice, size: 18),
        const SizedBox(height: 4),
        Text(
            [
              if (title.isNotEmpty) title,
              '$n × $cat',
              if (mn != null && mx != null) l10n.tpBetweenXY('${tpMad(mn)}', '${tpMad(mx)}'),
            ].join(' · '),
            style: tpText(size: 13, color: tpMuted)),
        TpPriceField(controller: ctrl, error: e.isNotEmpty, onChanged: (_) => setS(() {})),
        if (e.isNotEmpty)
          TpAlert(e)
        else
          TpRecap(boxed: false, rows: [
            TpKv(l10n.tpServiceFeeX(tpSellFeeLabel), '− ${tpMad(t! * tpSellFee)}'),
          ], total: TpKv(l10n.tpYouWillReceive, tpMad(t * (1 - tpSellFee)))),
        const SizedBox(height: 16),
        TpCta(
          label: l10n.tpSavePrice,
          enabled: e.isEmpty,
          onTap: () => Navigator.pop(ctx, t),
        ),
      ]);
    });
  });
  if (value == null) return null;
  if (ids.isEmpty) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(l10n.tpEditImpossible)));
    }
    return null;
  }
  final c = await TicketplaceService.cancelResale(token: token, resaleTicketId: tpInt(listing['id']));
  if (c == null || c['success'] != true) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(c?['message']?.toString() ?? l10n.tpEditFailed),
          backgroundColor: const Color(0xFFC62828)));
    }
    return null;
  }
  final p = await TicketplaceService.publishResale(token: token, orderChildIds: ids, resalePrice: value);
  if (p == null || p['success'] != true) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(p?['message']?.toString() ?? l10n.tpRepublishFailed),
          backgroundColor: const Color(0xFFC62828)));
    }
    return null;
  }
  return value;
}

// ═══════════════════════════════════════════════════════════════
// PRÉ-REQUIS WALLET (V4) : il faut un Wydad Pay pour revendre
// ═══════════════════════════════════════════════════════════════

/// true si l'utilisateur a un Wydad Pay (sinon affiche l'écran d'activation)
Future<bool> tpEnsureWallet(BuildContext context, {required String token, String? organizationId}) async {
  Map<String, dynamic>? info;
  try {
    info = await WalletService.getWalletInfo(token).timeout(const Duration(seconds: 13));
  } catch (_) {}
  if (info != null && info['is_verified'] == true) return true;
  if (!context.mounted) return false;
  final r = await Navigator.push<bool>(
    context,
    MaterialPageRoute(builder: (_) => TpWalletGatePage(token: token, organizationId: organizationId)),
  );
  return r == true;
}

class TpWalletGatePage extends StatelessWidget {
  final String token;
  final String? organizationId;
  const TpWalletGatePage({Key? key, required this.token, this.organizationId}) : super(key: key);

  Widget _perk(IconData i, String t, String s) => Padding(
        padding: const EdgeInsets.only(top: 18),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          TpTile(i, size: 40),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(t, style: tpText(size: 14, w: FontWeight.w800)),
              const SizedBox(height: 2),
              Text(s, style: tpText(size: 13, color: tpMuted, h: 1.4)),
            ]),
          ),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    return TpScaffold(
      body: ListView(children: [
        TpHeader(title: l10n.tpResellTickets),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const TpTile(Icons.account_balance_wallet_outlined, size: 52, bg: Color(0x1FFFFFFF)),
            const SizedBox(height: 14),
            TpTitle(l10n.tpNeedWalletTitle, size: 22),
            const SizedBox(height: 8),
            Text(
                l10n.tpNeedWalletText,
                style: tpText(size: 14, color: tpMuted, h: 1.5)),
            _perk(Icons.bolt_rounded, l10n.tpPaidOnSale,
                l10n.tpPaidOnSaleText),
            _perk(Icons.monetization_on_outlined, l10n.tpUsableEverywhere,
                l10n.tpUsableEverywhereText),
            _perk(Icons.shield_outlined, l10n.tpPinSecured,
                l10n.tpPinSecuredText),
          ]),
        ),
      ]),
      bottom: TpBottom(children: [
        TpCta(
          label: l10n.wpCreateMyWallet,
          onTap: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => WalletCreatePage(token: token, organizationId: organizationId),
              ),
            );
            Map<String, dynamic>? info;
            try {
              info = await WalletService.getWalletInfo(token);
            } catch (_) {}
            if (context.mounted && info != null && info['is_verified'] == true) Navigator.pop(context, true);
          },
        ),
        TpHint(l10n.tpOpensCreation),
        TpCta2(label: l10n.tpLater, onTap: () => Navigator.pop(context, false)),
      ]),
    );
  }
}
