// ═══════════════════════════════════════════════════════════════
// Plan du stade à l'achat (même expérience que le site billetterie)
//   • StadiumLayout  : zones cliquables (GET /customer/events/{id} → stadium_map,
//                      sinon plan par défaut du site)
//   • StadiumMapView : plan zoomable, une zone = une catégorie
//   • SeatPickerPage : sièges numérotés (is_plan = 1)
//                      GET /customer/seats-map/ticket/{id} → map_json + map_background
// ═══════════════════════════════════════════════════════════════
import 'dart:convert';
import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'ticketplace/tp_ui.dart';
import 'l10n/l10n_global.dart';
import 'net_log.dart';

part 'mv5_plan.dart';

/// Rouge de sélection (zone / siège choisis)
const kSeatPrimary = Color(0xFFE6112A);
const _kZoneOff = Color(0xFF2A2D31); // zone sans catégorie / non réservable
const _kNoColor = Color(0xFF555555);
const _kStdRange = [Color(0xFF3A4654), Color(0xFF64768C)];
const _kVipRange = [Color(0xFFA58A4C), Color(0xFFC9AE6A)];

double _n(dynamic v) => v is num ? v.toDouble() : double.tryParse('${v ?? ''}'.trim()) ?? 0;

// ─────────────────────────────────────────────────────────────
// Chemin SVG → Path (M L H V C S Q T A Z, absolus et relatifs)
// ─────────────────────────────────────────────────────────────
Path svgPathToPath(String d) {
  final path = Path();
  final tokens = RegExp(r'[MmLlHhVvCcSsQqTtAaZz]|[-+]?(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?')
      .allMatches(d)
      .map((m) => m.group(0)!)
      .toList();
  bool isCmd(String t) => RegExp(r'^[A-Za-z]$').hasMatch(t);
  var i = 0;
  var cmd = 'M';
  double cx = 0, cy = 0, sx = 0, sy = 0;
  double? qx, qy; // dernier point de contrôle (S / T)
  double n() => double.parse(tokens[i++]);
  while (i < tokens.length) {
    if (isCmd(tokens[i])) {
      cmd = tokens[i++];
    } else if (cmd == 'Z' || cmd == 'z') {
      break; // nombres inattendus après Z
    }
    final rel = cmd == cmd.toLowerCase();
    final ox = rel ? cx : 0.0, oy = rel ? cy : 0.0;
    switch (cmd.toUpperCase()) {
      case 'M':
        final x = n() + ox, y = n() + oy;
        path.moveTo(x, y);
        cx = sx = x;
        cy = sy = y;
        qx = qy = null;
        cmd = rel ? 'l' : 'L'; // paires suivantes = lignes
        break;
      case 'L':
        final x = n() + ox, y = n() + oy;
        path.lineTo(x, y);
        cx = x;
        cy = y;
        qx = qy = null;
        break;
      case 'H':
        final x = n() + ox;
        path.lineTo(x, cy);
        cx = x;
        qx = qy = null;
        break;
      case 'V':
        final y = n() + oy;
        path.lineTo(cx, y);
        cy = y;
        qx = qy = null;
        break;
      case 'C':
        final x1 = n() + ox, y1 = n() + oy, x2 = n() + ox, y2 = n() + oy, x = n() + ox, y = n() + oy;
        path.cubicTo(x1, y1, x2, y2, x, y);
        qx = x2;
        qy = y2;
        cx = x;
        cy = y;
        break;
      case 'S':
        final x2 = n() + ox, y2 = n() + oy, x = n() + ox, y = n() + oy;
        final x1 = qx != null ? 2 * cx - qx! : cx, y1 = qy != null ? 2 * cy - qy! : cy;
        path.cubicTo(x1, y1, x2, y2, x, y);
        qx = x2;
        qy = y2;
        cx = x;
        cy = y;
        break;
      case 'Q':
        final x1 = n() + ox, y1 = n() + oy, x = n() + ox, y = n() + oy;
        path.quadraticBezierTo(x1, y1, x, y);
        qx = x1;
        qy = y1;
        cx = x;
        cy = y;
        break;
      case 'T':
        final x = n() + ox, y = n() + oy;
        final x1 = qx != null ? 2 * cx - qx! : cx, y1 = qy != null ? 2 * cy - qy! : cy;
        path.quadraticBezierTo(x1, y1, x, y);
        qx = x1;
        qy = y1;
        cx = x;
        cy = y;
        break;
      case 'A':
        final rx = n(), ry = n(), rot = n(), large = n(), sweep = n();
        final x = n() + ox, y = n() + oy;
        path.arcToPoint(Offset(x, y),
            radius: Radius.elliptical(rx.abs(), ry.abs()), rotation: rot, largeArc: large != 0, clockwise: sweep != 0);
        cx = x;
        cy = y;
        qx = qy = null;
        break;
      case 'Z':
        path.close();
        cx = sx;
        cy = sy;
        qx = qy = null;
        break;
      default:
        i++;
    }
  }
  return path;
}

// ─────────────────────────────────────────────────────────────
// Plan du stade (zones)
// ─────────────────────────────────────────────────────────────
class StadiumZone {
  final String code, name;
  final Path path;
  final double labelX, labelY;
  final bool small;
  final int? ticketId;
  const StadiumZone(this.code, this.name, this.path, this.labelX, this.labelY, this.small, this.ticketId);
}

class StadiumLayout {
  final double width, height;
  final Rect? pitch;
  final List<StadiumZone> zones;
  /// true : plan venu du stadium_map de l'événement (false : plan par défaut)
  final bool fromApi;
  const StadiumLayout(this.width, this.height, this.pitch, this.zones, {this.fromApi = false});

  /// Le plan correspond aux catégories de l'événement : plan de l'API, et chaque
  /// catégorie est rattachée à au moins un bloc du plan. Sinon le plan n'est pas affiché.
  bool matches(List<Map<String, dynamic>> tickets) {
    if (!fromApi || tickets.isEmpty) return false;
    final onPlan = _Mv5.i.ticketsFor(this).whereType<int>().toSet();
    if (onPlan.isEmpty) return false;
    return tickets.every((t) => onPlan.contains(tpInt(t['id'])));
  }

  /// Couleur de zone du plan 2D (plan de référence) pour chaque catégorie rattachée à une zone
  Map<int, Color> mv5Colors() {
    final m = _Mv5.i, ids = m.ticketsFor(this);
    final out = <int, Color>{};
    for (var k = 0; k < m.blocks.length; k++) {
      final id = ids[k];
      if (id != null) out.putIfAbsent(id, () => m.blocks[k].color);
    }
    return out;
  }

  /// stadium_map de l'événement ; à défaut, plan par défaut (comme le site)
  static StadiumLayout fromEvent(Map? event, List<Map<String, dynamic>> tickets) {
    dynamic raw = event?['stadium_map'];
    if (raw is String && raw.trim().isNotEmpty) {
      try {
        raw = jsonDecode(raw);
      } catch (_) {
        raw = null;
      }
    }
    return (raw is Map ? _parse(raw, tickets) : null) ?? _fallback(tickets);
  }

  static StadiumLayout? _parse(Map m, List<Map<String, dynamic>> tickets) {
    final w = _n(m['width']), h = _n(m['height']);
    final zonesRaw = m['zones'];
    if (w <= 0 || h <= 0 || zonesRaw is! List) return null;
    final ids = tickets.map((t) => tpInt(t['id'])).toSet();
    final zones = <StadiumZone>[];
    final codes = <String>{};
    for (final z in zonesRaw) {
      if (z is! Map) continue;
      final code = (z['code'] ?? '').toString().trim();
      final name = (z['name'] ?? '').toString().trim();
      final d = (z['path'] ?? '').toString().trim();
      if (code.isEmpty || name.isEmpty || d.isEmpty || codes.contains(code)) continue;
      Path p;
      try {
        p = svgPathToPath(d);
      } catch (_) {
        continue;
      }
      codes.add(code);
      // Catégorie de la zone : ticket.id, sinon category_id = ticket.zone
      int? tid;
      final t = z['ticket'];
      final direct = t is Map ? tpInt(t['id']) : 0;
      if (direct > 0 && ids.contains(direct)) {
        tid = direct;
      } else if (z['category_id'] != null) {
        final cat = _n(z['category_id']);
        for (final tk in tickets) {
          final zone = '${tk['zone'] ?? ''}'.trim();
          if (zone.isNotEmpty && _n(zone) == cat) {
            tid = tpInt(tk['id']);
            break;
          }
        }
      }
      zones.add(StadiumZone(code, name, p, _n(z['label_x']), _n(z['label_y']),
          (z['label_size'] ?? '').toString() == 'small', tid));
    }
    if (zones.isEmpty) return null;
    Rect? pitch;
    final pm = m['pitch'];
    if (pm is Map && pm['visible'] != false && '${pm['visible']}' != '0') {
      final pw = _n(pm['width']), ph = _n(pm['height']);
      if (pw > 0 && ph > 0) pitch = Rect.fromLTWH(_n(pm['x']), _n(pm['y']), pw, ph);
    }
    return StadiumLayout(w, h, pitch, zones, fromApi: true);
  }

  /// Plan par défaut du site (anneau en secteurs) ; zone ↔ catégorie par le nom
  static StadiumLayout _fallback(List<Map<String, dynamic>> tickets) {
    Offset pt(double a, double rx, double ry) {
      final r = a * math.pi / 180;
      return Offset(380 + rx * math.cos(r), 230 + ry * math.sin(r));
    }

    int? match(String name, String family) {
      final n = _norm(name);
      for (final t in tickets) {
        if (_norm('${t['name'] ?? ''}') == n) return tpInt(t['id']);
      }
      for (final t in tickets) {
        if (_norm('${t['name'] ?? ''}') == family) return tpInt(t['id']);
      }
      return null;
    }

    StadiumZone sector(String code, String name, String family, double a1, double a2, {bool small = false}) {
      final u = pt(a1, 330, 182), d = pt(a2, 330, 182), c = pt(a2, 215, 112), m = pt(a1, 215, 112);
      final f = a2 - a1 > 180 ? 1 : 0;
      String s(Offset o) => '${o.dx.toStringAsFixed(2)} ${o.dy.toStringAsFixed(2)}';
      final p = svgPathToPath('M ${s(u)} A 330 182 0 $f 1 ${s(d)} L ${s(c)} A 215 112 0 $f 0 ${s(m)} Z');
      final l = pt((a1 + a2) / 2, 273, 147);
      return StadiumZone(code, name, p, l.dx, l.dy, small, match(name, family));
    }

    return StadiumLayout(760, 460, const Rect.fromLTWH(232, 157, 296, 146), [
      sector('virage-nord', 'Virage Nord', 'virage', 315, 405),
      sector('pelouse-nord', 'Pelouse Nord', 'pelouse', 45, 90),
      sector('pelouse-sud', 'Pelouse Sud', 'pelouse', 90, 135),
      sector('virage-sud', 'Virage Sud', 'virage', 135, 225),
      sector('tribune-sud', 'Tribune Sud', 'tribune', 225, 248),
      sector('vip-sud', 'VIP Sud', 'vip', 248, 260, small: true),
      sector('vvip', 'VVIP', 'vvip', 260, 280, small: true),
      sector('vip-nord', 'VIP Nord', 'vip', 280, 292, small: true),
      sector('tribune-nord', 'Tribune Nord', 'tribune', 292, 315),
      StadiumZone('loge', 'Loge', svgPathToPath('M 250 43 L 270 14 Q 380 -1 490 14 L 510 43 Z'), 380, 24, true,
          match('Loge', 'loge')),
    ]);
  }
}

String _norm(String s) {
  const from = 'àâäáãåçéèêëíìîïñóòôöõúùûüýÿ';
  const to = 'aaaaaaceeeeiiiinooooouuuuyy';
  final b = StringBuffer();
  for (final ch in s.toLowerCase().split('')) {
    final k = from.indexOf(ch);
    b.write(k >= 0 ? to[k] : ch);
  }
  return b.toString().replaceAll(RegExp(r'\s+'), ' ').trim();
}

/// Abréviation de zone sur mobile (comme le site) : « Zone 4 » → Z4, « VIP Nord » → VIPN
String stadiumZoneShort(String name) {
  final w = name.trim().split(RegExp(r'\s+'));
  if (w.length == 1) {
    final e = w.first;
    return e == e.toUpperCase() ? e : e.substring(0, math.min(2, e.length)).toUpperCase();
  }
  return w
      .map((e) => RegExp(r'^\d+$').hasMatch(e) || (e.length > 1 && e == e.toUpperCase()) ? e : e[0].toUpperCase())
      .join();
}

// ─────────────────────────────────────────────────────────────
// Catégories : état réservable + couleurs (dégradé par prix, comme le site)
// ─────────────────────────────────────────────────────────────
/// bookable · sold-out · unavailable · sales-closed
String stadiumTicketState(Map t, {bool salesClosed = false}) {
  if (salesClosed) return 'sales-closed';
  final avail = t['available_quantity'] == null ? 999 : tpInt(t['available_quantity']);
  if (avail <= 0) return 'sold-out';
  return t['is_available'] == true || t['is_available'] == 1 ? 'bookable' : 'unavailable';
}

bool stadiumIsNumbered(Map? t) => t != null && tpInt(t['is_plan']) == 1;

Color _lerpHex(Color a, Color b, double t) => Color.fromARGB(
    255,
    (a.red + (b.red - a.red) * t).round(),
    (a.green + (b.green - a.green) * t).round(),
    (a.blue + (b.blue - a.blue) * t).round());

Map<double, Color> _scale(Iterable<double> prices, List<Color> range) {
  final u = prices.toSet().toList()..sort();
  return {
    for (var i = 0; i < u.length; i++) u[i]: _lerpHex(range[0], range[1], u.length == 1 ? 0 : i / (u.length - 1)),
  };
}

/// Couleur de chaque catégorie : gris-bleu (classiques), doré (numérotées), gris (non réservables)
Map<int, Color> stadiumTicketColors(List<Map<String, dynamic>> tickets, {bool salesClosed = false}) {
  final bookable = tickets.where((t) => stadiumTicketState(t) == 'bookable').toList();
  final allNumbered = bookable.isNotEmpty && bookable.every(stadiumIsNumbered);
  bool vip(Map t) => stadiumIsNumbered(t) && !allNumbered;
  final std = _scale(bookable.where((t) => !vip(t)).map((t) => tpNum(t['price'])), _kStdRange);
  final gold = _scale(bookable.where(vip).map((t) => tpNum(t['price'])), _kVipRange);
  return {
    for (final t in tickets)
      tpInt(t['id']): stadiumTicketState(t) != 'bookable'
          ? _kNoColor
          : ((vip(t) ? gold : std)[tpNum(t['price'])] ?? _kStdRange[0]),
  };
}

double _luminance(Color c) {
  double ch(int v) {
    final t = v / 255;
    return t <= .03928 ? t / 12.92 : math.pow((t + .055) / 1.055, 2.4).toDouble();
  }

  return .2126 * ch(c.red) + .7152 * ch(c.green) + .0722 * ch(c.blue);
}

void _drawText(Canvas canvas, String text, Offset anchor, double size, Color color,
    {FontWeight w = FontWeight.w700, TextAlign align = TextAlign.center, bool middle = false}) {
  final tp = TextPainter(
    text: TextSpan(text: text, style: TextStyle(fontFamily: tpFont, fontSize: size, fontWeight: w, color: color)),
    textDirection: TextDirection.ltr,
  )..layout();
  final dx = align == TextAlign.center ? anchor.dx - tp.width / 2 : (align == TextAlign.end ? anchor.dx - tp.width : anchor.dx);
  final dy = middle ? anchor.dy - tp.height / 2 : anchor.dy - tp.computeDistanceToActualBaseline(TextBaseline.alphabetic);
  tp.paint(canvas, Offset(dx, dy));
}

// ─────────────────────────────────────────────────────────────
// Boutons de zoom (+ / − / plan entier)
// ─────────────────────────────────────────────────────────────
class _ZoomButtons extends StatelessWidget {
  final VoidCallback onIn, onOut, onReset;
  final bool dark;
  const _ZoomButtons({required this.onIn, required this.onOut, required this.onReset, this.dark = false});

  @override
  Widget build(BuildContext context) {
    Widget b(IconData i, VoidCallback t) => GestureDetector(
          onTap: t,
          child: Container(
            width: 36,
            height: 36,
            margin: const EdgeInsets.only(top: 6),
            decoration: BoxDecoration(
              color: dark ? Colors.black : const Color(0xCC120104),
              borderRadius: BorderRadius.circular(9),
              border: Border.all(color: dark ? const Color(0xFF303030) : const Color(0x33FFFFFF)),
            ),
            child: Icon(i, color: Colors.white, size: 18),
          ),
        );
    return Column(mainAxisSize: MainAxisSize.min, children: [
      b(Icons.add, onIn),
      b(Icons.remove, onOut),
      b(Icons.open_in_full_rounded, onReset),
    ]);
  }
}

/// Zoom (facteur [k]) autour d'un point de l'écran, borné au contenu
Matrix4 _zoomAround(Matrix4 current, Offset viewportPoint, double k, Size size, {double maxScale = 6}) {
  k = k.clamp(1.0, maxScale);
  final scene = MatrixUtils.transformPoint(Matrix4.inverted(current), viewportPoint);
  var tx = viewportPoint.dx - scene.dx * k, ty = viewportPoint.dy - scene.dy * k;
  tx = tx.clamp(size.width * (1 - k), 0.0);
  ty = ty.clamp(size.height * (1 - k), 0.0);
  return Matrix4.identity()
    ..translate(tx, ty)
    ..scale(k);
}

// ─────────────────────────────────────────────────────────────
// Plan du stade : une zone = une catégorie
// ─────────────────────────────────────────────────────────────
Color _shade(Color c, double f) {
  // f > 0 : éclaircit, f < 0 : assombrit
  int ch(int v) => (f >= 0 ? v + (255 - v) * f : v * (1 + f)).round().clamp(0, 255);
  return Color.fromARGB(c.alpha, ch(c.red), ch(c.green), ch(c.blue));
}

/// Prix court sur le plan : « 2 DH », « 12,50 DH »
String _shortPrice(double p) =>
    p == p.roundToDouble() ? '${p.toInt()} DH' : '${p.toStringAsFixed(2).replaceAll('.', ',')} DH';

/// Limites exactes d'un chemin (échantillonné le long du tracé)
Rect _tightBounds(Path p) {
  double l = double.infinity, t = double.infinity, r = -double.infinity, b = -double.infinity;
  for (final m in p.computeMetrics()) {
    for (var d = 0.0; d <= m.length; d += 1.5) {
      final o = m.getTangentForOffset(d)?.position;
      if (o == null) continue;
      if (o.dx < l) l = o.dx;
      if (o.dx > r) r = o.dx;
      if (o.dy < t) t = o.dy;
      if (o.dy > b) b = o.dy;
    }
  }
  return l.isFinite ? Rect.fromLTRB(l, t, r, b) : p.getBounds();
}

/// Géométrie de l'enceinte (centre, anneau des gradins) déduite du plan
class _Bowl {
  final Offset c;
  final double outerX, outerY, innerX, innerY;
  _Bowl(this.c, this.outerX, this.outerY, this.innerX, this.innerY);

  static final _cache = Expando<_Bowl>();
  static _Bowl of(StadiumLayout l) => _cache[l] ??= _compute(l);

  static _Bowl _compute(StadiumLayout l) {
    final p = l.pitch;
    final c = p?.center ?? Offset(l.width / 2, l.height / 2);
    var ox = 0.0, oy = 0.0;
    for (final z in l.zones) {
      // limites réelles (getBounds inclut les points de contrôle des arcs)
      final b = _tightBounds(z.path);
      ox = math.max(ox, math.max((b.left - c.dx).abs(), (b.right - c.dx).abs()));
      oy = math.max(oy, b.bottom - c.dy);
    }
    if (ox <= 0 || oy <= 0) {
      ox = l.width * .43;
      oy = l.height * .4;
    }
    final ix = p != null ? p.width * .72 : ox * .66;
    final iy = p != null ? p.height * .8 : oy * .64;
    return _Bowl(c, ox, oy, math.min(ix, ox * .9), math.min(iy, oy * .9));
  }

  Offset at(double t, double a) => Offset(
      c.dx + (innerX + (outerX - innerX) * t) * math.cos(a), c.dy + (innerY + (outerY - innerY) * t) * math.sin(a));
}

// ═════════════════════════════════════════════════════════════
// PLAN DU STADE (v2) — zones réparties en sections propres, relief,
// plan vertical sur mobile, zoom animé vers la zone choisie
// ═════════════════════════════════════════════════════════════

/// Palette des catégories (du moins cher au plus cher)
const _kPalette = [
  Color(0xFF3CCF4E), // vert
  Color(0xFF4FC3F7), // bleu
  Color(0xFFF2C94C), // jaune
  Color(0xFFC49BFF), // violet
  Color(0xFFFF9F43), // orange
  Color(0xFFFF6B8A), // rose
  Color(0xFF2DD4BF), // turquoise
  Color(0xFF9AE66E), // vert clair
];
const _kOff = Color(0xFF3A4254); // zone non réservable (bien visible sur le fond)
const _kBg = Color(0xFF0A1020);

Map<int, Color> stadiumCategoryColors(List<Map<String, dynamic>> tickets, {bool salesClosed = false}) {
  final bookable = tickets.where((t) => stadiumTicketState(t, salesClosed: salesClosed) == 'bookable').toList();
  final prices = bookable.map((t) => tpNum(t['price'])).toSet().toList()..sort();
  return {
    for (final t in tickets)
      tpInt(t['id']): stadiumTicketState(t, salesClosed: salesClosed) != 'bookable'
          ? _kOff
          : _kPalette[prices.indexOf(tpNum(t['price'])) % _kPalette.length],
  };
}

/// Une zone dessinée : secteur régulier de l'anneau (ou forme libre, ex. Loge)
class _Sector {
  final StadiumZone zone;
  final Path path;
  final Offset label; // position du libellé (coordonnées du plan)
  final double width; // largeur utile pour le texte (unités du plan)
  final double order; // ordre d'apparition 0..1
  _Sector(this.zone, this.path, this.label, this.width, this.order);

  static final _cache = Expando<List<_Sector>>();
  static List<_Sector> of(StadiumLayout l) => _cache[l] ??= _build(l, _Bowl.of(l));

  static List<_Sector> _build(StadiumLayout l, _Bowl b) {
    const step = .5;
    StadiumZone? at(double deg) {
      // léger décalage : évite les points pile sur l'axe (bords des arcs)
      final p = b.at(.5, (deg + .137) * math.pi / 180);
      for (final z in l.zones.reversed) {
        if (z.path.contains(p)) return z;
      }
      return null;
    }

    // Plages angulaires de chaque zone sur l'anneau
    final runs = <(StadiumZone, double, double)>[];
    StadiumZone? cur;
    var start = 0.0;
    for (var d = 0.0; d <= 360.0001; d += step) {
      final z = d < 360 ? at(d) : null;
      if (z != cur) {
        if (cur != null) runs.add((cur, start - step / 2, d - step / 2));
        cur = z;
        start = d;
      }
    }
    if (runs.length > 1 && runs.first.$1 == runs.last.$1 && runs.first.$2 <= 0 && runs.last.$3 >= 359) {
      final f = runs.removeAt(0), la = runs.removeLast();
      runs.add((f.$1, la.$2, f.$3 + 360));
    }

    final out = <_Sector>[];
    for (final r in runs) {
      final span = r.$3 - r.$2;
      if (span < 2) continue;
      const gOut = 1.1; // allée (degrés) côté extérieur
      final gIn = gOut * b.outerX / b.innerX; // même largeur visuelle côté intérieur
      Path sector(double t0, double t1) {
        final p = Path();
        const n = 28;
        for (var k = 0; k <= n; k++) {
          final a = (r.$2 + gOut + (span - 2 * gOut) * k / n) * math.pi / 180;
          final q = b.at(t1, a);
          k == 0 ? p.moveTo(q.dx, q.dy) : p.lineTo(q.dx, q.dy);
        }
        for (var k = n; k >= 0; k--) {
          final a = (r.$2 + gIn + (span - 2 * gIn) * k / n) * math.pi / 180;
          final q = b.at(t0, a);
          p.lineTo(q.dx, q.dy);
        }
        return p..close();
      }

      final mid = (r.$2 + r.$3) / 2 * math.pi / 180;
      final midR = (b.innerX + b.outerX) / 2;
      final w = 2 * midR * math.sin(math.min(span, 170) / 2 * math.pi / 180);
      out.add(_Sector(r.$1, sector(0, 1), b.at(.5, mid), math.min(w, (b.outerX - b.innerX) * 1.6),
          ((r.$2 % 360) + 360) % 360 / 360));
    }
    // Zones hors anneau (ex. Loge)
    final done = {for (final s in out) s.zone.code};
    for (final z in l.zones) {
      if (done.contains(z.code)) continue;
      final bb = z.path.getBounds();
      out.add(_Sector(z, z.path, Offset(z.labelX, z.labelY), bb.width, .5));
    }
    return out;
  }
}

/// Repère d'affichage : plan horizontal ou tourné (vertical sur téléphone)
class _View {
  final StadiumLayout l;
  final bool portrait;
  final double s; // échelle plan → écran
  _View(this.l, this.portrait, this.s);
  Size get size => portrait ? Size(l.height * s, l.width * s) : Size(l.width * s, l.height * s);

  /// plan → écran
  Offset toView(Offset p) => portrait ? Offset(p.dy * s, (l.width - p.dx) * s) : p * s;

  /// écran → plan
  Offset toLayout(Offset v) => portrait ? Offset(l.width - v.dy / s, v.dx / s) : v / s;

  void apply(Canvas c) {
    c.scale(s);
    if (portrait) {
      c.translate(0, l.width);
      c.rotate(-math.pi / 2);
    }
  }

  /// « vers le bas de l'écran », exprimé dans le plan (pour le relief)
  Offset down(double d) => portrait ? Offset(-d, 0) : Offset(0, d);
}

class StadiumMapView extends StatefulWidget {
  final StadiumLayout layout;
  final List<Map<String, dynamic>> tickets;
  final Map<int, Color> colors;
  final int? selectedId;
  final bool salesClosed;
  final String? caption;
  final ValueChanged<Map<String, dynamic>> onSelect;
  const StadiumMapView({
    Key? key,
    required this.layout,
    required this.tickets,
    required this.colors,
    required this.selectedId,
    required this.onSelect,
    this.salesClosed = false,
    this.caption,
  }) : super(key: key);

  @override
  State<StadiumMapView> createState() => _Mv5MapState(); // plan 2D Mohammed V
}

class _StadiumMapViewState extends State<StadiumMapView> with TickerProviderStateMixin {
  final _tc = TransformationController();
  late final AnimationController _pulse, _intro, _fly;
  Animation<Matrix4>? _flyAnim;
  _View? _view;
  String? _pressed;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))..repeat(reverse: true);
    _intro = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..forward();
    _fly = AnimationController(vsync: this, duration: const Duration(milliseconds: 550))
      ..addListener(() {
        final a = _flyAnim;
        if (a != null) _tc.value = a.value;
      });
  }

  @override
  void didUpdateWidget(covariant StadiumMapView old) {
    super.didUpdateWidget(old);
    if (old.selectedId != widget.selectedId) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _flyTo(widget.selectedId));
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    _intro.dispose();
    _fly.dispose();
    _tc.dispose();
    super.dispose();
  }

  Map<String, dynamic>? _ticket(int? id) {
    if (id == null) return null;
    for (final t in widget.tickets) {
      if (tpInt(t['id']) == id) return t;
    }
    return null;
  }

  void _tap(Offset local) {
    final v = _view;
    if (v == null) return;
    final p = v.toLayout(local);
    for (final z in widget.layout.zones.reversed) {
      if (!z.path.contains(p)) continue;
      final t = _ticket(z.ticketId);
      if (t != null && stadiumTicketState(t, salesClosed: widget.salesClosed) == 'bookable') {
        setState(() => _pressed = z.code);
        Future.delayed(const Duration(milliseconds: 200), () {
          if (mounted) setState(() => _pressed = null);
        });
        widget.onSelect(t);
      }
      return;
    }
  }

  /// Zoom fluide sur la zone choisie (plan entier si aucune)
  void _flyTo(int? id) {
    final v = _view;
    if (!mounted || v == null) return;
    final size = v.size;
    var target = Matrix4.identity();
    if (id != null) {
      Rect? r;
      for (final s in _Sector.of(widget.layout)) {
        if (s.zone.ticketId != id) continue;
        final bb = _tightBounds(s.path);
        final a = v.toView(bb.topLeft), b = v.toView(bb.bottomRight);
        final vr = Rect.fromPoints(a, b);
        r = r == null ? vr : r.expandToInclude(vr);
      }
      if (r != null) {
        final k = math.min(size.width / (r.width * 1.7), size.height / (r.height * 1.7)).clamp(1.0, 2.0);
        final tx = (size.width / 2 - r.center.dx * k).clamp(size.width * (1 - k), 0.0);
        final ty = (size.height / 2 - r.center.dy * k).clamp(size.height * (1 - k), 0.0);
        target = Matrix4.identity()
          ..translate(tx, ty)
          ..scale(k);
      }
    }
    _flyAnim = Matrix4Tween(begin: _tc.value.clone(), end: target)
        .animate(CurvedAnimation(parent: _fly, curve: Curves.easeInOutCubic));
    _fly.forward(from: 0);
  }

  void _zoom(double f) {
    final v = _view;
    if (v == null) return;
    _tc.value = _zoomAround(_tc.value, v.size.center(Offset.zero), _tc.value.getMaxScaleOnAxis() * f, v.size, maxScale: 3);
  }

  List<(String, Color)> _legendCats(Map<int, Color> colors) {
    final seen = <double>{};
    final out = <(String, Color)>[];
    final sorted = [...widget.tickets]..sort((a, b) => tpNum(a['price']).compareTo(tpNum(b['price'])));
    for (final t in sorted) {
      if (stadiumTicketState(t, salesClosed: widget.salesClosed) != 'bookable') continue;
      final p = tpNum(t['price']);
      if (seen.add(p)) out.add((_shortPrice(p), colors[tpInt(t['id'])] ?? _kOff));
    }
    return out;
  }

  Widget _chip(Color c, String t) => Container(
        padding: const EdgeInsets.fromLTRB(6, 4, 9, 4),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(.08)),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: c,
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: c.withOpacity(.6), blurRadius: 6)],
            ),
          ),
          const SizedBox(width: 6),
          Text(t, style: tpText(size: 11.5, w: FontWeight.w700, color: const Color(0xD9FFFFFF))),
        ]),
      );

  Widget _round(IconData i, VoidCallback onTap) => GestureDetector(
        onTap: onTap,
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: const Color(0xCC0A1020),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withOpacity(.16)),
            boxShadow: const [BoxShadow(color: Color(0x80000000), blurRadius: 10)],
          ),
          child: Icon(i, color: Colors.white, size: 18),
        ),
      );

  Widget _selected() {
    final t = _ticket(widget.selectedId);
    if (t == null) return const SizedBox(key: ValueKey('none'));
    final c = widget.colors[widget.selectedId] ?? kSeatPrimary;
    return Container(
      key: ValueKey(widget.selectedId),
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.fromLTRB(10, 9, 12, 9),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white.withOpacity(.05),
        border: Border.all(color: c.withOpacity(.6)),
        boxShadow: [BoxShadow(color: c.withOpacity(.25), blurRadius: 16)],
      ),
      child: Row(children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(9)),
          child: const Icon(Icons.event_seat_rounded, color: Colors.white, size: 17),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text((t['name'] ?? '').toString().toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: tpText(size: 14, w: FontWeight.w800).copyWith(letterSpacing: .4)),
        ),
        Text(tpMad(tpNum(t['price'])), style: tpText(size: 15, w: FontWeight.w800, color: Colors.white)),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = widget.layout;
    final tickets = {for (final t in widget.tickets) tpInt(t['id']): t};
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withOpacity(.09)),
        color: _kBg,
        boxShadow: const [BoxShadow(color: Color(0x73000000), blurRadius: 34, offset: Offset(0, 16))],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        // En-tête
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 12, 4),
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l10n.smStadiumMap, style: tpText(size: 11, w: FontWeight.w800).copyWith(letterSpacing: 1.6)),
                const SizedBox(height: 2),
                Text(l10n.smTapZone, style: tpText(size: 11, color: const Color(0x99FFFFFF))),
              ]),
            ),
            _round(Icons.remove_rounded, () => _zoom(1 / 1.5)),
            const SizedBox(width: 6),
            _round(Icons.add_rounded, () => _zoom(1.5)),
            const SizedBox(width: 6),
            _round(Icons.fullscreen_exit_rounded, () => _flyTo(null)),
          ]),
        ),
        // Plan
        LayoutBuilder(builder: (context, c) {
          const portrait = false; // plan toujours horizontal
          final s = portrait ? c.maxWidth / l.height : c.maxWidth / l.width;
          final v = _view = _View(l, portrait, s);
          final size = v.size;
          return SizedBox(
            width: size.width,
            height: size.height,
            child: Stack(children: [
              Positioned.fill(
                child: InteractiveViewer(
                  transformationController: _tc,
                  minScale: 1,
                  maxScale: 3,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTapUp: (d) => _tap(d.localPosition),
                    child: Stack(children: [
                      RepaintBoundary(
                        child: CustomPaint(
                          size: size,
                          painter: _MapPainter(
                            view: v,
                            tickets: tickets,
                            colors: widget.colors,
                            selectedId: widget.selectedId,
                            salesClosed: widget.salesClosed,
                            pressed: _pressed,
                            intro: _intro,
                            soldOut: l10n.smSoldOut,
                            unavailable: l10n.smUnavailable,
                          ),
                        ),
                      ),
                      IgnorePointer(
                        child: CustomPaint(
                          size: size,
                          painter: _HaloPainter(view: v, selectedId: widget.selectedId, pulse: _pulse),
                        ),
                      ),
                    ]),
                  ),
                ),
              ),
            ]),
          );
        }),
        // Légende + sélection
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Wrap(spacing: 6, runSpacing: 6, children: [
              for (final e in _legendCats(widget.colors)) _chip(e.$2, e.$1),
              _chip(_kOff, l10n.smUnavailable),
            ]),
            AnimatedSwitcher(duration: const Duration(milliseconds: 250), child: _selected()),
          ]),
        ),
      ]),
    );
  }
}

class _MapPainter extends CustomPainter {
  final _View view;
  final Map<int, Map<String, dynamic>> tickets;
  final Map<int, Color> colors;
  final int? selectedId;
  final bool salesClosed;
  final String? pressed;
  final Animation<double> intro;
  final String soldOut, unavailable;
  _MapPainter({
    required this.view,
    required this.tickets,
    required this.colors,
    required this.selectedId,
    required this.salesClosed,
    required this.pressed,
    required this.intro,
    required this.soldOut,
    required this.unavailable,
  }) : super(repaint: intro);

  StadiumLayout get l => view.l;

  String _state(StadiumZone z) {
    final t = z.ticketId != null ? tickets[z.ticketId] : null;
    return t == null ? 'not-on-sale' : stadiumTicketState(t, salesClosed: salesClosed);
  }

  double _k(_Sector s) => (intro.value * 1.7 - s.order * .7).clamp(0.0, 1.0);

  @override
  void paint(Canvas canvas, Size size) {
    // Fond : halo bleu nuit
    final full = Offset.zero & size;
    canvas.drawRect(
        full,
        Paint()
          ..shader = const RadialGradient(
            radius: .8,
            colors: [Color(0xFF1A2A4A), Color(0xFF101A30), _kBg],
            stops: [0, .5, 1],
          ).createShader(full));

    canvas.save();
    view.apply(canvas);
    final b = _Bowl.of(l);
    final sectors = _Sector.of(l);

    // Ombre de l'enceinte
    canvas.drawOval(
        Rect.fromCenter(center: b.c + view.down(10), width: b.outerX * 2.08, height: b.outerY * 2.12),
        Paint()
          ..color = Colors.black.withOpacity(.6)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18));
    // Fosse (piste sombre) autour de la pelouse
    final pit = Rect.fromCenter(center: b.c, width: b.innerX * 2 + 6, height: b.innerY * 2 + 6);
    canvas.drawOval(
        pit,
        Paint()
          ..shader = const RadialGradient(colors: [Color(0xFF15202E), Color(0xFF0C141F)], stops: [.6, 1]).createShader(pit));
    final p = l.pitch;
    if (p != null) _pitch(canvas, p);

    // Sections
    for (final s in sectors) {
      final k = _k(s);
      if (k <= 0) continue;
      final st = _state(s.zone);
      final ok = st == 'bookable';
      final sel = s.zone.ticketId != null && s.zone.ticketId == selectedId;
      var base = ok ? (colors[s.zone.ticketId] ?? _kPalette[1]) : _kOff;
      if (ok && selectedId != null && !sel) base = Color.lerp(base, const Color(0xFF1A2236), .55)!;
      if (sel) base = _shade(base, .1);
      final e = Curves.easeOutCubic.transform(k);
      canvas.save();
      if (k < 1) {
        // apparition : glisse depuis la pelouse
        final o = (s.label - b.c) * (1 - e) * -.12;
        canvas.translate(o.dx, o.dy);
      }
      final lift = sel ? 7.0 : 4.5; // épaisseur (relief)
      final round = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.2
        ..strokeJoin = StrokeJoin.round;
      // ombre portée
      canvas.drawPath(
          s.path.shift(view.down(lift + 3)),
          Paint()
            ..color = Colors.black.withOpacity(.55 * e)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6));
      // flanc
      final side = s.path.shift(view.down(lift));
      final sideC = _shade(base, -.5).withOpacity(e);
      canvas.drawPath(side, Paint()..color = sideC);
      canvas.drawPath(side, round..color = sideC);
      // face : plus claire vers l'extérieur (gradins qui montent)
      final faceShader = RadialGradient(
        center: Alignment.center,
        radius: .5,
        colors: [_shade(base, -.12), base, _shade(base, .16)],
        stops: const [.55, .8, 1],
      ).createShader(Rect.fromCenter(center: b.c, width: b.outerX * 2, height: b.outerY * 2));
      canvas.saveLayer(null, Paint()..color = Colors.black.withOpacity(e));
      canvas.drawPath(s.path, Paint()..shader = faceShader);
      canvas.drawPath(s.path, round..shader = faceShader);
      round.shader = null;
      // rangées de sièges (texture fine)
      canvas.save();
      canvas.clipPath(s.path);
      final row = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = .7
        ..color = Colors.black.withOpacity(ok ? .16 : .12);
      for (var t = .1; t < 1; t += .1) {
        canvas.drawOval(
            Rect.fromCenter(
                center: b.c,
                width: 2 * (b.innerX + (b.outerX - b.innerX) * t),
                height: 2 * (b.innerY + (b.outerY - b.innerY) * t)),
            row);
      }
      // coursive entre l'anneau bas et l'anneau haut
      canvas.drawOval(
          Rect.fromCenter(
              center: b.c,
              width: 2 * (b.innerX + (b.outerX - b.innerX) * .5),
              height: 2 * (b.innerY + (b.outerY - b.innerY) * .5)),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.4
            ..color = Colors.black.withOpacity(.28));
      if (!ok) {
        final bb = s.path.getBounds();
        final hp = Paint()
          ..color = Colors.white.withOpacity(.06)
          ..strokeWidth = 1.6;
        for (var x = bb.left - bb.height; x < bb.right; x += 7) {
          canvas.drawLine(Offset(x, bb.bottom), Offset(x + bb.height, bb.top), hp);
        }
      }
      canvas.restore();
      // arête lumineuse
      canvas.drawPath(
          s.path,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = sel ? 1.8 : 1
            ..strokeJoin = StrokeJoin.round
            ..color = Colors.white.withOpacity(sel ? .95 : (ok ? .32 : .14)));
      if (pressed == s.zone.code) canvas.drawPath(s.path, Paint()..color = Colors.white.withOpacity(.25));
      canvas.restore(); // saveLayer
      canvas.restore();
    }
    canvas.restore();

    // Libellés, toujours droits à l'écran
    for (final s in sectors) {
      final k = _k(s);
      if (k < .7) continue;
      final st = _state(s.zone);
      final ok = st == 'bookable';
      final sel = s.zone.ticketId != null && s.zone.ticketId == selectedId;
      final faded = ok && selectedId != null && !sel;
      final t = s.zone.ticketId != null ? tickets[s.zone.ticketId] : null;
      final at = view.toView(s.label);
      final maxW = s.width * view.s * .92;
      final name = s.zone.name.toUpperCase();
      final sub = ok
          ? _shortPrice(tpNum(t!['price']))
          : (st == 'sold-out' ? soldOut.toUpperCase() : unavailable.toUpperCase());
      _labels(canvas, at, maxW, name, sub, ok, sel, faded, ((k - .7) / .3).clamp(0.0, 1.0));
    }
  }

  void _labels(Canvas canvas, Offset at, double maxW, String name, String sub, bool ok, bool sel, bool faded, double a) {
    final s = view.s;
    var fs = 25.0 * s;
    TextPainter tp(String t, double size, FontWeight w, Color c) => TextPainter(
          text: TextSpan(
            text: t,
            style: TextStyle(
              fontFamily: 'BarlowCondensed',
              fontSize: size,
              fontWeight: w,
              height: 1,
              letterSpacing: .3,
              color: c,
              shadows: [Shadow(color: Colors.black.withOpacity(.55 * a), blurRadius: size * .25, offset: Offset(0, size * .07))],
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
    final nameC = (ok ? Colors.white : const Color(0xFFAEB6C6)).withOpacity((faded ? .5 : 1) * a);
    var n = tp(name, fs, FontWeight.w800, nameC);
    if (n.width > maxW) {
      // nom trop long : abréviation
      final short = stadiumZoneShort(name);
      n = tp(short, fs, FontWeight.w800, nameC);
      if (n.width > maxW) {
        fs = math.max(7, fs * maxW / n.width);
        n = tp(short, fs, FontWeight.w800, nameC);
      }
    }
    final pfs = fs * .62;
    final pt = tp(sub, pfs, FontWeight.w700, sel ? const Color(0xFF111111) : Colors.white.withOpacity((ok ? (faded ? .55 : 1) : .55) * a));
    final pillW = pt.width + pfs * 1.1, pillH = pt.height + pfs * .5;
    final showPill = pillW <= maxW * 1.08; // pas de place : nom seul
    final total = n.height + (showPill ? 3 + pillH : 0);
    final top = at.dy - total / 2;
    n.paint(canvas, Offset(at.dx - n.width / 2, top));
    if (!showPill) return;
    final pill = RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(at.dx, top + n.height + 3 + pillH / 2), width: pillW, height: pillH),
        Radius.circular(pillH / 2));
    canvas.drawRRect(
        pill,
        Paint()
          ..color = sel
              ? Colors.white.withOpacity(a)
              : Colors.black.withOpacity((ok ? .38 : .3) * a));
    pt.paint(canvas, Offset(at.dx - pt.width / 2, pill.center.dy - pt.height / 2));
  }

  void _pitch(Canvas canvas, Rect r) {
    const w = 232.0, h = 132.0;
    r = Rect.fromCenter(center: r.center, width: r.width * .88, height: r.height * .86); // de l'air autour
    canvas.drawRRect(
        RRect.fromRectAndRadius(r.inflate(5).shift(view.down(3)), const Radius.circular(5)),
        Paint()
          ..color = Colors.black.withOpacity(.55)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7));
    canvas.drawRRect(RRect.fromRectAndRadius(r.inflate(5), const Radius.circular(5)), Paint()..color = const Color(0xFF1E6E36));
    canvas.save();
    canvas.translate(r.left, r.top);
    canvas.scale(r.width / w, r.height / h);
    for (var i = 0; i < 12; i++) {
      canvas.drawRect(Rect.fromLTWH(i * w / 12, 0, w / 12 + .5, h),
          Paint()..color = i.isOdd ? const Color(0xFF2B8F47) : const Color(0xFF33A052));
    }
    canvas.drawRect(
        const Rect.fromLTWH(0, 0, w, h),
        Paint()
          ..shader = const RadialGradient(colors: [Color(0x40FFFFFF), Color(0x00FFFFFF), Color(0x47000000)], stops: [0, .55, 1])
              .createShader(const Rect.fromLTWH(0, 0, w, h)));
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..color = Colors.white.withOpacity(.92);
    canvas.drawRect(const Rect.fromLTWH(0, 0, w, h), line);
    canvas.drawLine(const Offset(w / 2, 0), const Offset(w / 2, h), line);
    canvas.drawCircle(const Offset(w / 2, h / 2), 19, line);
    for (final d in [
      'M0 28h36v76h-36',
      'M0 49h13v34h-13',
      'M36 53a17 17 0 0 1 0 26',
      'M232 28h-36v76h36',
      'M232 49h-13v34h13',
      'M196 53a17 17 0 0 0 0 26',
    ]) {
      canvas.drawPath(svgPathToPath(d), line);
    }
    final dot = Paint()..color = Colors.white;
    canvas.drawCircle(const Offset(w / 2, h / 2), 2, dot);
    canvas.drawCircle(const Offset(26, h / 2), 1.4, dot);
    canvas.drawCircle(const Offset(w - 26, h / 2), 1.4, dot);
    canvas.drawRect(const Rect.fromLTWH(-3.5, h / 2 - 9, 3.5, 18), dot);
    canvas.drawRect(const Rect.fromLTWH(w, h / 2 - 9, 3.5, 18), dot);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _MapPainter o) =>
      o.selectedId != selectedId ||
      o.pressed != pressed ||
      o.view.s != view.s ||
      o.view.portrait != view.portrait ||
      o.view.l != view.l ||
      o.salesClosed != salesClosed;
}

/// Halo animé autour de la zone choisie
class _HaloPainter extends CustomPainter {
  final _View view;
  final int? selectedId;
  final Animation<double> pulse;
  _HaloPainter({required this.view, required this.selectedId, required this.pulse}) : super(repaint: pulse);

  @override
  void paint(Canvas canvas, Size size) {
    if (selectedId == null) return;
    final ss = _Sector.of(view.l).where((s) => s.zone.ticketId == selectedId).toList();
    if (ss.isEmpty) return;
    final v = Curves.easeInOut.transform(pulse.value);
    canvas.save();
    view.apply(canvas);
    for (final s in ss) {
      canvas.drawPath(
          s.path,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 6 + 6 * v
            ..strokeJoin = StrokeJoin.round
            ..color = Colors.white.withOpacity(.10 + .16 * v)
            ..maskFilter = MaskFilter.blur(BlurStyle.normal, 6 + 5 * v));
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _HaloPainter o) => o.selectedId != selectedId || o.view.s != view.s;
}

// ─────────────────────────────────────────────────────────────
// ─────────────────────────────────────────────────────────────
// Sièges numérotés
// ─────────────────────────────────────────────────────────────
class SeatInfo {
  final int id;
  final String label;
  final double x, y, price;
  final bool available;
  const SeatInfo(this.id, this.label, this.x, this.y, this.price, this.available);
}

class SeatMapData {
  final double width, height;
  final String? image;
  final List<SeatInfo> seats;
  const SeatMapData(this.width, this.height, this.image, this.seats);
}

/// GET /api/customer/seats-map/ticket/{id} (statut en temps réel). Lève une exception en cas d'échec.
Future<SeatMapData> fetchSeatMap(String token, int ticketId, double fallbackPrice, {String? category}) async {
  final url = 'https://ticketing.ma/api/customer/seats-map/ticket/$ticketId';
  final headers = {'Authorization': 'Bearer $token', 'Accept': 'application/json'};
  apiLogReq('GET', url, headers: headers);
  final r = await http.get(Uri.parse(url), headers: headers).timeout(const Duration(seconds: 20));
  apiLogRes('GET', url, r.statusCode, r.body.length > 1500 ? '${r.body.substring(0, 1500)}…' : r.body);
  final j = jsonDecode(r.body);
  if (r.statusCode != 200 || j is! Map || j['success'] == false || j['data'] is! Map) {
    throw Exception(j is Map && j['message'] != null ? j['message'].toString() : 'HTTP ${r.statusCode}');
  }
  final data = j['data'] as Map;
  dynamic mj = data['map_json'];
  if (mj is String) mj = jsonDecode(mj);
  if (mj is! Map) throw Exception('map_json');
  final raw = (mj['seats'] as List? ?? const []).whereType<Map>().toList();
  // La commande n'envoie que le libellé (« A1 ») : un libellé en double est ambigu → non réservable
  final count = <String, int>{};
  for (final s in raw) {
    final l = (s['label'] ?? '').toString().trim();
    count[l] = (count[l] ?? 0) + 1;
  }
  final cat = _norm(category ?? '');
  final seats = <SeatInfo>[];
  for (final s in raw) {
    final label = (s['label'] ?? '').toString().trim();
    // Prix du siège s'il est renseigné (> 0), sinon prix de la catégorie
    final p = s['price'] == null ? 0.0 : _n(s['price']);
    final price = p > 0 ? p : fallbackPrice;
    final seatCat = _norm((s['category'] ?? '').toString());
    // Seuls les sièges de la catégorie du billet (ex. « VVIP ») sont réservables
    final ok = (s['status'] ?? '').toString() == 'available' &&
        label.isNotEmpty &&
        count[label] == 1 &&
        (cat.isEmpty || seatCat.isEmpty || seatCat == cat);
    seats.add(SeatInfo(tpInt(s['id']), label, _n(s['x']), _n(s['y']), price, ok));
  }
  final img = (data['map_background'] ?? mj['background'] ?? '').toString().trim();
  return SeatMapData(_n(mj['width']), _n(mj['height']), img.isEmpty ? null : img, seats);
}

/// Taille des sièges : distance médiane au plus proche voisin (algorithme du site)
({double base, Map<int, double> byId}) _seatSizes(List<SeatInfo> seats, double w, double h) {
  final step = math.max(1, seats.length ~/ 200);
  final d = <double>[];
  for (var t = 0; t < seats.length; t += step) {
    var r = double.infinity;
    for (final a in seats) {
      final s = math.sqrt(math.pow(seats[t].x - a.x, 2) + math.pow(seats[t].y - a.y, 2));
      if (s > 0 && s < r) r = s;
    }
    if (r < double.infinity) d.add(r);
  }
  d.sort();
  final a = d.isEmpty ? math.min(w, h) / 40 : d[d.length ~/ 2];
  final grid = <String, List<SeatInfo>>{};
  String key(double x, double y) => '${(x / a).floor()}:${(y / a).floor()}';
  for (final s in seats) {
    grid.putIfAbsent(key(s.x, s.y), () => []).add(s);
  }
  final byId = <int, double>{};
  for (final s in seats) {
    final gx = (s.x / a).floor(), gy = (s.y / a).floor();
    var n = a;
    for (var i = -1; i <= 1; i++) {
      for (var j = -1; j <= 1; j++) {
        for (final o in grid['${gx + i}:${gy + j}'] ?? const <SeatInfo>[]) {
          final e = math.sqrt(math.pow(s.x - o.x, 2) + math.pow(s.y - o.y, 2));
          if (e > 0 && e < n) n = e;
        }
      }
    }
    byId[s.id] = .8 * n;
  }
  return (base: .8 * a, byId: byId);
}

/// Lettres de rangée à gauche de chaque bloc
List<({String text, double x, double y, double size})> _rowLabels(
    List<SeatInfo> seats, ({double base, Map<int, double> byId}) sz) {
  final re = RegExp(r'^\s*([A-Za-z]{1,3})\s*-?\s*\d+');
  final rows = <String, List<SeatInfo>>{};
  for (final s in seats) {
    final m = re.firstMatch(s.label);
    if (m != null) rows.putIfAbsent(m.group(1)!.toUpperCase(), () => []).add(s);
  }
  final out = <({String text, double x, double y, double size})>[];
  rows.forEach((row, list) {
    final r = [...list]..sort((a, b) => a.x.compareTo(b.x));
    for (var n = 0; n < r.length; n++) {
      if (n > 0 && r[n].x - r[n - 1].x <= 3.5 * sz.base) continue;
      final size = sz.byId[r[n].id] ?? sz.base;
      out.add((text: row, x: r[n].x - .85 * size, y: r[n].y, size: size));
    }
  });
  return out;
}

/// Ouvre le choix des sièges ; renvoie la sélection validée (null si fermé sans valider)
Future<List<SeatInfo>?> openSeatPicker(
  BuildContext context, {
  required String token,
  required Map<String, dynamic> ticket,
  required int maxSeats,
  List<int> initial = const [],
}) =>
    Navigator.push<List<SeatInfo>>(
      context,
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => SeatPickerPage(token: token, ticket: ticket, maxSeats: maxSeats, initial: initial),
      ),
    );

class SeatPickerPage extends StatefulWidget {
  final String token;
  final Map<String, dynamic> ticket;
  final int maxSeats;
  final List<int> initial;
  const SeatPickerPage({Key? key, required this.token, required this.ticket, required this.maxSeats, this.initial = const []})
      : super(key: key);

  @override
  State<SeatPickerPage> createState() => _SeatPickerPageState();
}

class _SeatPickerPageState extends State<SeatPickerPage> {
  final _tc = TransformationController();
  SeatMapData? _map;
  ({double base, Map<int, double> byId})? _sizes;
  List<({String text, double x, double y, double size})> _labels = const [];
  String _error = '';
  bool _loading = true;
  late List<int> _sel = [...widget.initial];
  String _msg = '';
  double _zoom = 1;
  Size _view = Size.zero;

  @override
  void initState() {
    super.initState();
    _tc.addListener(() {
      final k = _tc.value.getMaxScaleOnAxis();
      if ((k >= 2) != (_zoom >= 2) && mounted) setState(() => _zoom = k);
      _zoom = k;
    });
    _load();
  }

  @override
  void dispose() {
    _tc.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = '';
    });
    try {
      final m = await fetchSeatMap(widget.token, tpInt(widget.ticket['id']), tpNum(widget.ticket['price']),
          category: (widget.ticket['name'] ?? '').toString());
      if (!mounted) return;
      // Image de fond entièrement chargée avant d'afficher le plan
      if (m.image != null) {
        try {
          await precacheImage(NetworkImage(m.image!), context).timeout(const Duration(seconds: 20));
        } catch (_) {}
        if (!mounted) return;
      }
      await Future<void>.delayed(Duration.zero);
      final sz = _seatSizes(m.seats, m.width, m.height);
      setState(() {
        _map = m;
        _sizes = sz;
        _labels = _rowLabels(m.seats, sz);
        // Sièges déjà pris depuis : retirés de la sélection
        final free = {for (final s in m.seats) if (s.available) s.id};
        _sel = _sel.where(free.contains).toList();
        _loading = false;
      });
    } catch (e) {
      debugPrint('seats-map : $e');
      if (mounted) {
        setState(() {
          _loading = false;
          _error = l10n.smMapError;
        });
      }
    }
  }

  SeatInfo? _seat(int id) {
    for (final s in _map?.seats ?? const <SeatInfo>[]) {
      if (s.id == id) return s;
    }
    return null;
  }

  List<SeatInfo> get _chosen => _sel.map(_seat).whereType<SeatInfo>().toList();

  void _toggle(SeatInfo s) {
    setState(() {
      _msg = '';
      if (_sel.contains(s.id)) {
        _sel.remove(s.id);
      } else if (s.available) {
        if (_sel.length >= widget.maxSeats) {
          _msg = l10n.smMaxSeats('${widget.maxSeats}');
        } else {
          _sel.add(s.id);
        }
      }
    });
  }

  /// Toucher : au plan entier → zoom sur le bloc ; zoomé → choix du siège
  void _onTap(TapUpDetails d, Offset origin, double fs) {
    final m = _map, sz = _sizes;
    if (m == null || sz == null) return;
    if (_tc.value.getMaxScaleOnAxis() < 2) {
      final vp = MatrixUtils.transformPoint(_tc.value, d.localPosition);
      _tc.value = _zoomAround(_tc.value, vp, 2.6, _view);
      return;
    }
    final p = (d.localPosition - origin) / fs;
    SeatInfo? best;
    var bestD = double.infinity;
    for (final s in m.seats) {
      final r = (sz.byId[s.id] ?? sz.base) / 2;
      final dx = (p.dx - s.x).abs(), dy = (p.dy - s.y).abs();
      if (dx <= r * 1.15 && dy <= r * 1.15) {
        final dist = dx * dx + dy * dy;
        if (dist < bestD) {
          bestD = dist;
          best = s;
        }
      }
    }
    if (best != null) _toggle(best);
  }

  void _zoomBy(double f) =>
      _tc.value = _zoomAround(_tc.value, _view.center(Offset.zero), _tc.value.getMaxScaleOnAxis() * f, _view);

  @override
  Widget build(BuildContext context) {
    final name = (widget.ticket['name'] ?? '').toString();
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(children: [
          // En-tête
          Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 6, 10),
            decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFF262626)))),
            child: Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l10n.smPlacementNumbered,
                      style: tpText(size: 11, w: FontWeight.w800, color: kSeatPrimary).copyWith(letterSpacing: .6)),
                  const SizedBox(height: 2),
                  Text(l10n.smChooseSeatsTitle(name),
                      maxLines: 1, overflow: TextOverflow.ellipsis, style: tpTitleText(size: 18)),
                ]),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close_rounded, color: Colors.white, size: 26),
              ),
            ]),
          ),
          // Plan
          Expanded(child: _mapArea()),
          // Sélection
          _panel(),
        ]),
      ),
    );
  }

  Widget _mapArea() {
    if (_loading) {
      return Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const CircularProgressIndicator(color: Colors.white),
          const SizedBox(height: 12),
          Text(l10n.smLoadingMap, style: tpText(size: 13, color: tpMuted)),
        ]),
      );
    }
    final m = _map;
    if (m == null || _error.isNotEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(_error.isNotEmpty ? _error : l10n.smMapError,
                textAlign: TextAlign.center, style: tpText(size: 14, color: tpMuted)),
            TpLink(label: l10n.btRetry, onTap: _load),
          ]),
        ),
      );
    }
    if (m.seats.isEmpty || m.width <= 0 || m.height <= 0) {
      return Center(child: Text(l10n.smNoSeats, style: tpText(size: 14, color: tpMuted)));
    }
    return LayoutBuilder(builder: (context, c) {
      _view = Size(c.maxWidth, c.maxHeight);
      final fs = math.min(c.maxWidth / m.width, c.maxHeight / m.height);
      final w = m.width * fs, h = m.height * fs;
      final origin = Offset((c.maxWidth - w) / 2, (c.maxHeight - h) / 2);
      return Stack(children: [
        ClipRect(
          child: InteractiveViewer(
            transformationController: _tc,
            minScale: 1,
            maxScale: 6,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapUp: (d) => _onTap(d, origin, fs),
              child: SizedBox(
                width: c.maxWidth,
                height: c.maxHeight,
                child: Stack(children: [
                  Positioned(
                    left: origin.dx,
                    top: origin.dy,
                    width: w,
                    height: h,
                    child: Stack(fit: StackFit.expand, children: [
                      if (m.image != null)
                        ColorFiltered(
                          // grayscale(1) brightness(0.14) contrast(1.15)
                          colorFilter: const ColorFilter.matrix([
                            .0342, .1152, .0116, 0, -19.1,
                            .0342, .1152, .0116, 0, -19.1,
                            .0342, .1152, .0116, 0, -19.1,
                            0, 0, 0, 1, 0,
                          ]),
                          child: Image.network(m.image!, fit: BoxFit.fill, errorBuilder: (_, __, ___) => const SizedBox()),
                        ),
                      CustomPaint(
                        painter: _SeatPainter(
                          seats: m.seats,
                          sizes: _sizes!,
                          labels: _labels,
                          selected: _sel.toSet(),
                          scale: fs,
                        ),
                      ),
                    ]),
                  ),
                ]),
              ),
            ),
          ),
        ),
        Positioned(
          left: 10,
          top: 10,
          child: IgnorePointer(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: const Color(0xFF303030)),
              ),
              child: Text(_zoom < 2 ? l10n.smTapBlockToZoom : l10n.smTapAvailableSeats,
                  style: tpText(size: 12, color: const Color(0xFFD0D0D0))),
            ),
          ),
        ),
        Positioned(
          right: 10,
          bottom: 10,
          child: _ZoomButtons(
            dark: true,
            onIn: () => _zoomBy(1.5),
            onOut: () => _zoomBy(1 / 1.5),
            onReset: () => _tc.value = Matrix4.identity(),
          ),
        ),
      ]);
    });
  }

  Widget _panel() {
    final chosen = _chosen;
    final total = chosen.fold(0.0, (a, s) => a + s.price);
    Widget legend(Color c, String t) => Row(mainAxisSize: MainAxisSize.min, children: [
          Container(width: 13, height: 13, decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(3))),
          const SizedBox(width: 6),
          Text(t, style: tpText(size: 12, color: const Color(0xCCFFFFFF))),
        ]);
    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * .44),
      decoration: const BoxDecoration(
        color: Color(0xFF0E0E10),
        border: Border(top: BorderSide(color: Color(0xFF262626))),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFF262626)),
            ),
            child: Row(children: [
              Expanded(child: Text(l10n.smSeatsChosen, style: tpText(size: 14, color: const Color(0xCCFFFFFF)))),
              Text('${_sel.length} / ${widget.maxSeats}',
                  style: tpText(size: 18, w: FontWeight.w800, color: kSeatPrimary)),
            ]),
          ),
          const SizedBox(height: 8),
          Wrap(spacing: 12, runSpacing: 4, children: [
            legend(const Color(0xFFAEB4BC), l10n.smAvailable),
            legend(kSeatPrimary, l10n.smYourSelection),
            legend(const Color(0xFF3C3F44), l10n.smAlreadyReserved),
          ]),
          const SizedBox(height: 8),
          if (chosen.isEmpty)
            Text(l10n.smSelectUpTo('${widget.maxSeats}'), style: tpText(size: 13, color: tpMuted))
          else
            Wrap(spacing: 6, runSpacing: 6, children: [
              for (final s in chosen)
                Semantics(
                  button: true,
                  label: l10n.smRemoveSeat(s.label),
                  child: GestureDetector(
                    onTap: () => _toggle(s),
                    child: Container(
                      height: 38,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFF303030)),
                      ),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Text(s.label, style: tpText(size: 13, w: FontWeight.w800, color: kSeatPrimary)),
                        const SizedBox(width: 6),
                        const Icon(Icons.close_rounded, size: 16, color: kSeatPrimary),
                      ]),
                    ),
                  ),
                ),
            ]),
          if (_msg.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(_msg, style: tpText(size: 12, color: kSeatPrimary)),
          ],
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.only(top: 8),
            decoration: const BoxDecoration(border: Border(top: BorderSide(color: Color(0xFF262626)))),
            child: Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
              Expanded(child: Text(l10n.smTotal, style: tpText(size: 14, color: const Color(0xCCFFFFFF)))),
              Text(tpMad(total), style: tpText(size: 22, w: FontWeight.w800, color: kSeatPrimary)),
            ]),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: _sel.isEmpty ? null : () => Navigator.pop(context, chosen),
            child: Container(
              height: 50,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _sel.isEmpty ? const Color(0xFF262626) : kSeatPrimary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(l10n.smValidateSeats,
                  style: tpText(size: 16, w: FontWeight.w800, color: _sel.isEmpty ? tpFaint : Colors.white)),
            ),
          ),
        ]),
      ),
    );
  }
}

class _SeatPainter extends CustomPainter {
  final List<SeatInfo> seats;
  final ({double base, Map<int, double> byId}) sizes;
  final List<({String text, double x, double y, double size})> labels;
  final Set<int> selected;
  final double scale;
  _SeatPainter({required this.seats, required this.sizes, required this.labels, required this.selected, required this.scale});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(scale);
    for (final l in labels) {
      _drawText(canvas, l.text, Offset(l.x, l.y), .75 * l.size, const Color(0xFF8A8A8A),
          w: FontWeight.w500, align: TextAlign.end, middle: true);
    }
    final free = Paint()..color = const Color(0xFFAEB4BC);
    final taken = Paint()..color = const Color(0xFF3C3F44);
    final mine = Paint()..color = kSeatPrimary;
    for (final s in seats) {
      final r = sizes.byId[s.id] ?? sizes.base;
      final rr = RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(s.x, s.y), width: r, height: r), Radius.circular(.2 * r));
      final on = selected.contains(s.id);
      canvas.drawRRect(rr, on ? mine : (s.available ? free : taken));
      if (on) {
        canvas.drawRRect(
            rr,
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = .1 * r
              ..color = Colors.white);
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _SeatPainter o) =>
      o.selected.length != selected.length || !o.selected.containsAll(selected) || o.seats != seats || o.scale != scale;
}
