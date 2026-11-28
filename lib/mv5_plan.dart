// ═══════════════════════════════════════════════════════════════
// PLAN 2D — Complexe Sportif Mohammed V
//   Polygones des zones repris du « Plan 2D » de référence (mv5-layout.v1.json) :
//   Zones 2 à 7, VIP Sud, VVIP, VIP Nord, Premium, Loges, Presse, Tampon,
//   avec les mêmes couleurs de zone ; pelouse rayée, zoom (⤢ + −) et mini-carte.
//   Repère : px à 10,6 px/m, origine = centre du terrain, y vers le bas,
//   Tribune Ouest en haut (plan toujours horizontal).
//   Chaque zone du plan est rattachée à une zone de l'API (stadium_map) par son nom, sinon par son angle.
// ═══════════════════════════════════════════════════════════════
part of 'stadium_map.dart';

const _kMv5Bg = Color(0xFF161618);
const _kMv5Apron = Color(0xFF1C1C1F);
const _kMv5Block = Color(0xFF2C2C31);
const _kMv5Stroke = Color(0xFF3E3E46);
const _kMv5World = Rect.fromLTRB(-1500, -1220, 1500, 1120);

/// Couleurs des zones du plan de référence
const _kMv5ZoneColors = <String, Color>{
  'LOGES': Color(0xFFFF5D8F),
  'VVIP': Color(0xFFFF9F43),
  'VIP_SUD': Color(0xFFC49BFF),
  'VIP_NORD': Color(0xFFC49BFF),
  'PREMIUM': Color(0xFFB07A45),
  'ZONE_2': Color(0xFFF2C94C),
  'ZONE_3': Color(0xFFF2C94C),
  'ZONE_4': Color(0xFFEF4F4F),
  'ZONE_5': Color(0xFFEF4F4F),
  'ZONE_6': Color(0xFF4F8FF7),
  'ZONE_7': Color(0xFF4F8FF7),
};
const _kMv5NoDetail = Color(0xFF222226); // zone non proposée (Presse, Tampon)

/// Une zone du plan (polygone du plan de référence)
class _Mv5Block {
  final String sector, label, mode;
  final Offset c;
  final Path path;
  final Rect bb;
  final List<Offset> pts;
  _Mv5Block(this.sector, this.label, this.c, this.path, this.bb, this.mode, this.pts);
  bool get disabled => mode == 'disabled';
  Color get color => _kMv5ZoneColors[sector] ?? _kMv5Block;
}

class _Mv5 {
  static const hl = 887.9, hw = 586.6; // demi-longueur / demi-largeur du terrain
  static _Mv5? _i;
  static _Mv5 get i => _i ??= _Mv5._();
  final blocks = <_Mv5Block>[];
  late final Path apron;

  _Mv5._() {
    final j = jsonDecode(_kMv5Data) as Map;
    for (final b in j['b'] as List) {
      final pts = (b[4] as List).cast<num>();
      final list = <Offset>[
        for (var k = 0; k + 1 < pts.length; k += 2) Offset(pts[k].toDouble(), pts[k + 1].toDouble()),
      ];
      final p = Path()..addPolygon(list, true);
      blocks.add(_Mv5Block('${b[0]}', '${b[1]}', Offset((b[2] as num).toDouble(), (b[3] as num).toDouble()), p,
          p.getBounds(), b.length > 5 ? '${b[5]}' : 'groups', list));
    }
    final ring = (j['r'] as List).cast<num>();
    final a = Path();
    for (var k = 0; k < ring.length; k++) {
      final t = k * 2 * math.pi / 180, r = ring[k] - 8.0;
      final o = Offset(r * math.cos(t), r * math.sin(t));
      if (k == 0) {
        a.moveTo(o.dx, o.dy);
      } else {
        a.lineTo(o.dx, o.dy);
      }
    }
    apron = a..close();
  }

  /// bloc → ticket (zone de l'API trouvée par l'angle du bloc)
  static final _assign = Expando<List<int?>>();
  List<int?> ticketsFor(StadiumLayout l) =>
      _assign[l] ??= [for (final z in zonesFor(l)) z == null ? null : l.zones[z].ticketId];

  /// bloc → index de la zone de l'API (l.zones)
  static final _zoneAssign = Expando<List<int?>>();
  List<int?> zonesFor(StadiumLayout l) => _zoneAssign[l] ??= _compute(l);

  List<int?> _compute(StadiumLayout l) {
    if (l.zones.isEmpty) return List.filled(blocks.length, null);
    final c = l.pitch?.center ?? Offset(l.width / 2, l.height / 2);
    Rect? u;
    for (final z in l.zones) {
      final b = _tightBounds(z.path);
      u = u == null ? b : u.expandToInclude(b);
    }
    final ub = u!;
    final hx = math.max(c.dx - ub.left, ub.right - c.dx), hy = math.max(c.dy - ub.top, ub.bottom - c.dy);
    // Tribunes VIP du relevé ↔ zones de l'API par leur nom (plus fiable que l'angle)
    /// Zone de l'API portant ce nom : son index, -1 si elle existe sans billet, null si absente
    int? byName(List<String> names) {
      int? found;
      for (var i = 0; i < l.zones.length; i++) {
        final z = l.zones[i];
        final n = _norm(z.name), c = _norm(z.code.replaceAll('-', ' '));
        if (names.contains(n) || names.contains(c)) {
          if (z.ticketId != null) return i;
          found = -1;
        }
      }
      return found;
    }

    // Zones « à part » (loges, VVIP, VIP, premium) : jamais rattachées par l'angle,
    // sinon les Loges prendraient la catégorie VVIP placée juste devant
    const strict = {'LOGES', 'VVIP', 'VIP_SUD', 'VIP_NORD', 'PREMIUM'};

    const named = {
      'VVIP': ['vvip'],
      'VIP_SUD': ['vip sud', 'vs'],
      'VIP_NORD': ['vip nord', 'vn'],
      'PREMIUM': ['premium', 'pn'],
      'LOGES': ['loge', 'loges'],
      'ZONE_2': ['zone 2', 'z2'],
      'ZONE_3': ['zone 3', 'z3'],
      'ZONE_4': ['zone 4', 'z4'],
      'ZONE_5': ['zone 5', 'z5'],
      'ZONE_6': ['zone 6', 'z6'],
      'ZONE_7': ['zone 7', 'z7'],
    };
    final cache = <String, int?>{};
    return [
      for (final b in blocks)
        () {
          if (b.disabled) return null; // Presse, Tampon : jamais en vente
          final names = named[b.sector];
          if (names != null) {
            final id = cache.putIfAbsent(b.sector, () => byName(names));
            if (id != null) return id < 0 ? null : id; // zone trouvée (sans billet → non vendable)
            if (strict.contains(b.sector)) return null;
          }
          final th = math.atan2(b.c.dy / 650, b.c.dx / 1050);
          final n = <int, int>{};
          for (var k = .35; k <= 1.0; k += .05) {
            final p = c + Offset(hx * k * math.cos(th), hy * k * math.sin(th));
            for (var zi = l.zones.length - 1; zi >= 0; zi--) {
              if (l.zones[zi].path.contains(p)) {
                n[zi] = (n[zi] ?? 0) + 1;
                break;
              }
            }
          }
          if (n.isEmpty) return null;
          return (n.entries.toList()..sort((a, b) => b.value.compareTo(a.value))).first.key;
        }(),
    ];
  }
}

class _Mv5MapState extends State<StadiumMapView> with TickerProviderStateMixin {
  final _tc = TransformationController();
  late final AnimationController _pulse, _intro, _fly;
  Animation<Matrix4>? _flyAnim;
  double _s = 1;
  Size _size = Size.zero;
  int? _pressed;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 1600)); // plus d'animation de pulsation
    _intro = AnimationController(vsync: this, duration: const Duration(milliseconds: 700))..forward();
    _fly = AnimationController(vsync: this, duration: const Duration(milliseconds: 550))
      ..addListener(() {
        final a = _flyAnim;
        if (a != null) _tc.value = a.value;
      });
  }

  @override
  void didUpdateWidget(covariant StadiumMapView old) {
    super.didUpdateWidget(old);
    // Pas d'animation de zoom quand on choisit une zone (le plan reste immobile)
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

  bool _bookable(int? id) {
    final t = _ticket(id);
    return t != null && stadiumTicketState(t, salesClosed: widget.salesClosed) == 'bookable';
  }

  Offset _toWorld(Offset local) => local / _s + _kMv5World.topLeft;
  Offset _toView(Offset w) => (w - _kMv5World.topLeft) * _s;

  // Tap détecté au niveau du pointeur : jamais « avalé » par le zoom / déplacement du plan
  Offset? _downAt;
  Offset? _downGlobal;
  final _pointers = <int>{};

  /// Bloc sous le doigt ; à défaut, bloc réservable le plus proche (≤ 16 px écran) —
  /// les petits blocs (VVIP, presse…) sont ainsi touchables du premier coup.
  int? _hit(Offset local) {
    final m = _Mv5.i, ids = m.ticketsFor(widget.layout);
    final p = _toWorld(local);
    for (var k = 0; k < m.blocks.length; k++) {
      if (m.blocks[k].path.contains(p) && _bookable(ids[k])) return ids[k];
    }
    final tol = 16 / (_s * _tc.value.getMaxScaleOnAxis());
    int? best;
    var bestD = double.infinity, bestC = double.infinity;
    for (var k = 0; k < m.blocks.length; k++) {
      if (!_bookable(ids[k])) continue;
      final r = m.blocks[k].bb;
      final dx = math.max(0.0, math.max(r.left - p.dx, p.dx - r.right));
      final dy = math.max(0.0, math.max(r.top - p.dy, p.dy - r.bottom));
      final d = math.sqrt(dx * dx + dy * dy);
      if (d > tol) continue;
      final c = (m.blocks[k].c - p).distance;
      if (d < bestD || (d == bestD && c < bestC)) {
        bestD = d;
        bestC = c;
        best = ids[k];
      }
    }
    return best;
  }

  void _down(PointerDownEvent e) {
    _pointers.add(e.pointer);
    if (_pointers.length > 1) {
      _downAt = null; // pincement : pas un tap
      if (_pressed != null) setState(() => _pressed = null);
      return;
    }
    _downAt = e.localPosition;
    _downGlobal = e.position;
    final id = _hit(e.localPosition);
    if (_bookable(id)) setState(() => _pressed = id); // surbrillance immédiate
  }

  void _move(PointerMoveEvent e) {
    final g = _downGlobal;
    if (_downAt != null && g != null && (e.position - g).distance > 14) {
      _downAt = null; // c'est un déplacement
      if (_pressed != null) setState(() => _pressed = null);
    }
  }

  void _up(PointerUpEvent e) {
    _pointers.remove(e.pointer);
    final at = _downAt;
    _downAt = null;
    if (at == null) return;
    var id = _hit(at);
    if (!_bookable(id)) id = _hit(e.localPosition);
    if (_bookable(id)) {
      _fly.stop();
      setState(() => _pressed = id);
      Future.delayed(const Duration(milliseconds: 250), () {
        if (mounted) setState(() => _pressed = null);
      });
      widget.onSelect(_ticket(id)!);
    } else if (_pressed != null) {
      setState(() => _pressed = null);
    }
  }

  void _flyTo(int? id) {
    if (!mounted || _size.isEmpty) return;
    final size = _size;
    var target = Matrix4.identity();
    if (id != null) {
      final m = _Mv5.i, ids = m.ticketsFor(widget.layout);
      Rect? r;
      for (var k = 0; k < m.blocks.length; k++) {
        if (ids[k] != id) continue;
        final bb = m.blocks[k].bb;
        final vr = Rect.fromPoints(_toView(bb.topLeft), _toView(bb.bottomRight));
        r = r == null ? vr : r.expandToInclude(vr);
      }
      if (r != null) {
        final k = math.min(size.width / (r.width * 1.5), size.height / (r.height * 1.5)).clamp(1.0, 2.6);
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
    if (_size.isEmpty) return;
    _tc.value = _zoomAround(_tc.value, _size.center(Offset.zero), _tc.value.getMaxScaleOnAxis() * f, _size, maxScale: 5);
  }

  /// Couleur de zone (plan de référence) de la catégorie [id]
  Color _zoneColor(int? id) {
    final m = _Mv5.i, ids = m.ticketsFor(widget.layout);
    for (var k = 0; k < m.blocks.length; k++) {
      if (ids[k] == id && id != null) return m.blocks[k].color;
    }
    return widget.colors[id] ?? _kMv5Block;
  }

  /// Légende : une pastille par zone en vente (couleur de la zone · prix)
  List<(String, Color)> _legendCats() {
    final m = _Mv5.i, ids = m.ticketsFor(widget.layout);
    final out = <(String, Color)>[];
    for (var k = 0; k < m.blocks.length; k++) {
      final id = ids[k];
      if (id == null || !_bookable(id)) continue;
      final t = _ticket(id)!;
      final b = m.blocks[k];
      out.add(('${b.label} · ${_shortPrice(tpNum(t['price']))}', b.color));
    }
    return out;
  }

  Widget _chip(Color c, String t) => Row(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(3))),
        const SizedBox(width: 6),
        Text(t, style: tpText(size: 11.5, w: FontWeight.w600, color: const Color(0xFFC9C9CF))),
      ]);

  Widget _round(IconData i, VoidCallback onTap) => GestureDetector(
        onTap: onTap,
        child: Container(
          width: 32,
          height: 32,
          margin: const EdgeInsets.only(bottom: 6),
          decoration: BoxDecoration(
            color: const Color(0xF0242428),
            shape: BoxShape.circle,
            border: Border.all(color: _kMv5Stroke),
            boxShadow: const [BoxShadow(color: Color(0x80000000), blurRadius: 8, offset: Offset(0, 2))],
          ),
          child: Icon(i, color: Colors.white, size: 17),
        ),
      );

  Widget _selected() {
    final t = _ticket(widget.selectedId);
    if (t == null) return const SizedBox(key: ValueKey('none'));
    final c = _zoneColor(widget.selectedId);
    return Container(
      key: ValueKey(widget.selectedId),
      margin: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xFF1F1F23),
        border: Border.all(color: _kMv5Stroke),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Container(height: 5, color: c),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
          child: Row(children: [
            Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(4)),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text((t['name'] ?? '').toString(),
                  maxLines: 1, overflow: TextOverflow.ellipsis, style: tpText(size: 14, w: FontWeight.w700)),
            ),
            Text(tpMad(tpNum(t['price'])), style: tpText(size: 15, w: FontWeight.w800, color: Colors.white)),
          ]),
        ),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final m = _Mv5.i, ids = m.ticketsFor(widget.layout);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(.08)),
        color: _kMv5Bg,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 2),
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l10n.smStadiumMap, style: tpText(size: 11, w: FontWeight.w800).copyWith(letterSpacing: 1.4)),
                const SizedBox(height: 2),
                Text(l10n.smTapZone, style: tpText(size: 11, color: const Color(0x99FFFFFF))),
              ]),
            ),
          ]),
        ),
        const SizedBox(height: 22),
        LayoutBuilder(builder: (context, c) {
          _s = c.maxWidth / _kMv5World.width;
          final size = _size = Size(c.maxWidth, _kMv5World.height * _s);
          return SizedBox(
            width: size.width,
            height: size.height,
            child: Stack(children: [
              Positioned.fill(
                child: InteractiveViewer(
                  transformationController: _tc,
                  minScale: 1,
                  maxScale: 5,
                  child: Listener(
                    behavior: HitTestBehavior.opaque,
                    onPointerDown: _down,
                    onPointerMove: _move,
                    onPointerUp: _up,
                    onPointerCancel: (e) {
                      _pointers.remove(e.pointer);
                      _downAt = null;
                      if (_pressed != null) setState(() => _pressed = null);
                    },
                    child: Stack(children: [
                      RepaintBoundary(
                        child: CustomPaint(
                          size: size,
                          painter: _Mv5Painter(
                            s: _s,
                            ids: ids,
                            zones: m.zonesFor(widget.layout),
                            zoneNames: [for (final z in widget.layout.zones) z.name],
                            pulse: _pulse,
                            colors: widget.colors,
                            bookable: {for (final t in widget.tickets) tpInt(t['id']): _bookable(tpInt(t['id']))},
                            selectedId: widget.selectedId,
                            pressed: _pressed,
                            intro: _intro,
                          ),
                        ),
                      ),
                    ]),
                  ),
                ),
              ),
              // Zoom : plan entier · + · −
              Positioned(
                top: 6,
                right: 6,
                child: Column(children: [
                  _round(Icons.open_in_full_rounded, () => _flyTo(null)),
                  _round(Icons.add_rounded, () => _zoom(1.6)),
                  _round(Icons.remove_rounded, () => _zoom(1 / 1.6)),
                ]),
              ),
              // Mini-carte (dès qu'on zoome)
              Positioned(
                right: 8,
                bottom: 8,
                child: IgnorePointer(
                  child: AnimatedBuilder(
                    animation: _tc,
                    builder: (_, __) {
                      final zoomed = _tc.value.getMaxScaleOnAxis() > 1.05;
                      final w = math.min(120.0, size.width * .3);
                      return AnimatedOpacity(
                        opacity: zoomed ? 1 : 0,
                        duration: const Duration(milliseconds: 200),
                        child: Container(
                          width: w,
                          height: w * _kMv5World.height / _kMv5World.width,
                          decoration: BoxDecoration(
                            color: const Color(0xF0141416),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: _kMv5Stroke),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: CustomPaint(
                            painter: _Mv5Mini(
                              ids: ids,
                              colors: widget.colors,
                              matrix: _tc.value,
                              viewSize: size,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ]),
          );
        }),
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 22, 14, 14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Wrap(spacing: 14, runSpacing: 8, children: [
              for (final e in _legendCats()) _chip(e.$2, e.$1),
              _chip(_kMv5Block, l10n.smUnavailable),
            ]),
            AnimatedSwitcher(duration: const Duration(milliseconds: 250), child: _selected()),
          ]),
        ),
      ]),
    );
  }
}

/// Pelouse rayée + lignes (repère monde)
const _kMv5PitchScale = .8; // pelouse réduite (laisse voir la piste autour)
const _kMv5PitchH = .78; // hauteur de la pelouse réduite en plus (largeur inchangée)

void _mv5Pitch(Canvas c, double lw) {
  c.save();
  c.scale(_kMv5PitchScale);
  lw /= _kMv5PitchScale;
  _mv5PitchRaw(c, lw);
  c.restore();
}

void _mv5PitchRaw(Canvas c, double lw) {
  const hl = _Mv5.hl, hw = _Mv5.hw * _kMv5PitchH, ry = _kMv5PitchH;
  final f = Rect.fromLTRB(-hl, -hw, hl, hw);
  const n = 12;
  for (var k = 0; k < n; k++) {
    c.drawRect(Rect.fromLTWH(-hl + k * 2 * hl / n, -hw, 2 * hl / n + .5, 2 * hw),
        Paint()..color = k.isEven ? const Color(0xFF2F8A3D) : const Color(0xFF287934));
  }
  final line = Paint()
    ..color = const Color(0xD9FFFFFF)
    ..style = PaintingStyle.stroke
    ..strokeWidth = lw;
  c.drawRect(f, line);
  c.drawLine(Offset(0, -hw), Offset(0, hw), line);
  c.drawCircle(Offset.zero, 97, line);
  c.drawCircle(Offset.zero, lw * 1.6, Paint()..color = const Color(0xD9FFFFFF));
  for (final sg in [-1.0, 1.0]) {
    final g = sg * hl;
    c.drawRect(Rect.fromPoints(Offset(g, -213 * ry), Offset(g - sg * 175, 213 * ry)), line);
    c.drawRect(Rect.fromPoints(Offset(g, -97 * ry), Offset(g - sg * 58, 97 * ry)), line);
    final spot = Offset(g - sg * 117, 0);
    c.drawCircle(spot, lw * 1.4, Paint()..color = const Color(0xD9FFFFFF));
    // arc de surface (partie hors de la surface)
    final a = math.acos((175 - 117) / 97);
    final start = sg > 0 ? math.pi - a : -a;
    c.drawArc(Rect.fromCircle(center: spot, radius: 97), start, 2 * a, false, line);
    // buts
    c.drawRect(Rect.fromPoints(Offset(g, -39 * ry), Offset(g + sg * 20, 39 * ry)), line);
  }
}

/// Plan 2D : polygones des zones du plan de référence, avec leurs couleurs.
/// Zone sans billet en vente : gris ; Presse / Tampon : hachurés.
class _Mv5Painter extends CustomPainter {
  final double s;
  final List<int?> ids;
  final List<int?> zones;
  final List<String> zoneNames;
  final Map<int, Color> colors;
  final Map<int, bool> bookable;
  final int? selectedId, pressed;
  final Animation<double> intro, pulse;
  _Mv5Painter({
    required this.s,
    required this.ids,
    required this.zones,
    required this.zoneNames,
    required this.colors,
    required this.bookable,
    required this.selectedId,
    required this.pressed,
    required this.intro,
    required this.pulse,
  }) : super(repaint: intro);

  @override
  void paint(Canvas canvas, Size size) {
    final m = _Mv5.i;
    final a = Curves.easeOut.transform(intro.value.clamp(0.0, 1.0));
    canvas.drawRect(Offset.zero & size, Paint()..color = _kMv5Bg);
    canvas.save();
    canvas.scale(s);
    canvas.translate(-_kMv5World.left, -_kMv5World.top);
    final px = 1 / s; // 1 pixel écran en unités monde

    canvas.drawPath(m.apron, Paint()..color = _kMv5Apron);
    _mv5Pitch(canvas, 1.1 * px);

    final edge = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1 * px
      ..strokeJoin = StrokeJoin.round
      ..color = _kMv5Stroke;
    for (var k = 0; k < m.blocks.length; k++) {
      final b = m.blocks[k], id = ids[k];
      final ok = id != null && (bookable[id] ?? false);
      if (b.disabled) {
        canvas.drawPath(b.path, Paint()..color = _kMv5NoDetail);
        _hatch(canvas, b, px);
      } else {
        canvas.drawPath(b.path, Paint()..color = Color.lerp(_kMv5Block, ok ? b.color : _kMv5Block, a)!);
      }
      canvas.drawPath(b.path, edge);
    }
    // Zone(s) choisie(s) : contour blanc fixe
    if (selectedId != null) {
      final ring = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5 * px
        ..strokeJoin = StrokeJoin.round
        ..color = Colors.white;
      for (var k = 0; k < m.blocks.length; k++) {
        if (ids[k] == selectedId) canvas.drawPath(m.blocks[k].path, ring);
      }
    }

    // Noms des zones, inclinés selon la zone (côtés gauche / droit : vertical)
    for (var k = 0; k < m.blocks.length; k++) {
      final b = m.blocks[k], id = ids[k];
      final ok = !b.disabled && id != null && (bookable[id] ?? false);
      final txtCol = b.disabled || !ok
          ? const Color(0xFF6C6C74)
          : (_luminance(b.color) > .4 ? const Color(0xFF10140F) : Colors.white);
      _label(canvas, b, b.label.toUpperCase(), txtCol.withOpacity(a), px);
    }
    canvas.restore();
  }

  void _hatch(Canvas c, _Mv5Block b, double px) {
    c.save();
    c.clipPath(b.path);
    final p = Paint()
      ..color = _kMv5Stroke
      ..strokeWidth = 1 * px;
    final r = b.bb, step = math.max(16.0, 8 * px);
    for (var x = r.left - r.height; x < r.right; x += step) {
      c.drawLine(Offset(x, r.bottom), Offset(x + r.height, r.top), p);
    }
    c.restore();
  }

  void _label(Canvas canvas, _Mv5Block b, String label, Color color, double px) {
    // Axe principal du polygone (ACP)
    var mx = 0.0, my = 0.0;
    for (final p in b.pts) {
      mx += p.dx;
      my += p.dy;
    }
    final mean = Offset(mx / b.pts.length, my / b.pts.length);
    var sxx = 0.0, syy = 0.0, sxy = 0.0;
    for (final p in b.pts) {
      final d = p - mean;
      sxx += d.dx * d.dx;
      syy += d.dy * d.dy;
      sxy += d.dx * d.dy;
    }
    var ang = .5 * math.atan2(2 * sxy, sxx - syy);
    if (ang > math.pi / 2) ang -= math.pi;
    if (ang <= -math.pi / 2) ang += math.pi;
    if (ang.abs() < 12 * math.pi / 180) ang = 0;
    if (ang.abs() > 50 * math.pi / 180) ang = b.c.dx < 0 ? -math.pi / 2 : math.pi / 2;
    final center = b.c;
    // Place disponible le long de l'axe, à travers la zone (depuis le point d'étiquette)
    final ux = math.cos(ang), uy = math.sin(ang);
    double reach(Offset dir) {
      var d = 0.0;
      while (d < 1500 && b.path.contains(center + dir * (d + 8))) {
        d += 8;
      }
      return d;
    }

    final along = Offset(ux, uy), across = Offset(-uy, ux);
    final maxW = 2 * math.min(reach(along), reach(-along)) * .92;
    final maxH = 2 * math.min(reach(across), reach(-across)) * .85;
    if (maxW <= 0 || maxH <= 0) return;

    TextPainter make(String t, double size) => TextPainter(
          text: TextSpan(
            text: t,
            style: TextStyle(fontFamily: tpFont, fontSize: size, fontWeight: FontWeight.w900, height: 1.05, color: color),
          ),
          textAlign: TextAlign.center,
          textDirection: TextDirection.ltr,
        )..layout();
    var fs = 12.5 * px, text = label;
    var tp = make(text, fs);
    if (tp.width > maxW && label.contains(' ')) {
      final sp = label.indexOf(' ');
      final two = '${label.substring(0, sp)}\n${label.substring(sp + 1)}';
      final tp2 = make(two, fs);
      if (tp2.width < tp.width && tp2.height <= maxH) {
        text = two;
        tp = tp2;
      }
    }
    final k = math.min(1.0, math.min(maxW / tp.width, maxH / tp.height));
    if (k < 1) {
      fs = math.max(6.5 * px, fs * k);
      tp = make(text, fs);
    }
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(ang);
    tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _Mv5Painter o) =>
      o.s != s || o.ids != ids || o.selectedId != selectedId || o.bookable.toString() != bookable.toString();
}

/// Contour blanc pulsé des blocs de la catégorie choisie
class _Mv5Halo extends CustomPainter {
  final double s;
  final List<int?> ids;
  final int? selectedId;
  final Animation<double> pulse;
  _Mv5Halo({required this.s, required this.ids, required this.selectedId, required this.pulse}) : super(repaint: pulse);

  @override
  void paint(Canvas canvas, Size size) {
    if (selectedId == null) return;
    final m = _Mv5.i, px = 1 / s, p = pulse.value;
    canvas.save();
    canvas.scale(s);
    canvas.translate(-_kMv5World.left, -_kMv5World.top);
    final glow = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = (3 + 3 * p) * px
      ..color = Colors.white.withOpacity(.18 + .22 * p)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, 3 * px);
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2 * px
      ..strokeJoin = StrokeJoin.round
      ..color = Colors.white;
    for (var k = 0; k < m.blocks.length; k++) {
      if (ids[k] != selectedId) continue;
      canvas.drawPath(m.blocks[k].path, glow);
      canvas.drawPath(m.blocks[k].path, line);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _Mv5Halo o) => o.selectedId != selectedId || o.s != s || o.ids != ids;
}

/// Mini-carte : plan entier + cadre de la partie visible
class _Mv5Mini extends CustomPainter {
  final List<int?> ids;
  final Map<int, Color> colors;
  final Matrix4 matrix;
  final Size viewSize;
  _Mv5Mini({required this.ids, required this.colors, required this.matrix, required this.viewSize});

  @override
  void paint(Canvas canvas, Size size) {
    final m = _Mv5.i, k = size.width / _kMv5World.width;
    canvas.save();
    canvas.scale(k);
    canvas.translate(-_kMv5World.left, -_kMv5World.top);
    canvas.drawRect(const Rect.fromLTRB(-_Mv5.hl * _kMv5PitchScale, -_Mv5.hw * _kMv5PitchScale * _kMv5PitchH,
        _Mv5.hl * _kMv5PitchScale, _Mv5.hw * _kMv5PitchScale * _kMv5PitchH), Paint()..color = const Color(0xFF2F8A3D));
    for (var i = 0; i < m.blocks.length; i++) {
      final b = m.blocks[i], id = ids[i];
      canvas.drawPath(b.path, Paint()..color = b.disabled ? _kMv5NoDetail : (id == null ? _kMv5Block : b.color));
    }
    canvas.restore();
    // partie visible : écran → scène (vue) → mini-carte
    final inv = Matrix4.inverted(matrix);
    final a = MatrixUtils.transformPoint(inv, Offset.zero), b = MatrixUtils.transformPoint(inv, viewSize.bottomRight(Offset.zero));
    final f = size.width / viewSize.width;
    canvas.drawRect(
        Rect.fromPoints(a * f, b * f),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5
          ..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant _Mv5Mini o) => true;
}

// Données du relevé : r = rayon intérieur des gradins tous les 2° (0° = droite, sens horaire),
// b = [secteur, libellé, centre x, centre y, polygone x0,y0,x1,y1…]
const _kMv5Data = r'''{"r":[1052,1049,1046,1041,1034,1027,1018,1009,998,986,974,961,947,932,918,902,887,872,857,841,826,812,798,784,771,758,746,735,725,715,706,698,690,684,678,672,668,664,660,657,655,653,652,651,651,651,651,652,653,655,657,659,662,665,669,673,678,683,689,695,702,710,718,727,737,747,758,769,781,794,807,820,834,848,862,877,891,905,919,933,946,958,970,982,992,1002,1010,1017,1024,1029,1033,1035,1037,1037,1035,1033,1029,1025,1019,1012,1004,995,986,976,965,954,942,931,919,907,895,883,871,860,849,838,828,819,810,802,794,787,780,774,769,765,761,757,754,752,750,749,748,747,747,747,748,749,751,753,755,758,761,764,768,773,778,783,789,795,802,810,818,826,835,845,855,865,876,887,899,910,922,934,946,957,969,980,990,1001,1010,1019,1027,1034,1040,1045,1049,1051,1053,1053],"b":[["VVIP","VVIP",17,-837,[208,-1015,102,-1021,99,-915,22,-918,-52,-915,-60,-1029,-124,-1027,-121,-948,-164,-945,-152,-801,-149,-750,-15,-757,66,-756,181,-749,191,-867,194,-866,201,-953,206,-953,206,-962,203,-962],"groups"],["VIP_SUD","VIP SUD",-356,-804,[-167,-739,-176,-832,-173,-832,-177,-867,-287,-856,-303,-853,-312,-904,-436,-881,-455,-954,-452,-954,-468,-1030,-474,-1029,-476,-1037,-487,-1034,-489,-1043,-522,-1034,-524,-1043,-587,-1027,-581,-1003,-587,-1001,-571,-925,-568,-926,-551,-860,-545,-862,-520,-746,-516,-747,-500,-681,-397,-706,-271,-729],"seats"],["VIP_NORD","VIP NORD",301,-898,[346,-912,369,-1056,350,-1058,349,-1050,329,-1053,328,-1044,296,-1049,292,-1024,285,-1025,273,-941,233,-946,230,-929,236,-928,215,-803,220,-802,211,-743,313,-728],"seats"],["PREMIUM","PREMIUM",507,-894,[575,-1053,514,-1070,495,-1074,497,-1082,494,-1083,496,-1091,493,-1092,495,-1100,492,-1100,493,-1109,449,-1118,447,-1110,437,-1112,434,-1095,427,-1097,425,-1088,422,-1089,420,-1081,417,-1081,415,-1073,405,-1075,404,-1067,400,-1068,399,-1059,389,-1061,369,-978,375,-976,356,-894,360,-893,341,-810,347,-809,328,-726,427,-706,545,-672,645,-989,638,-991,641,-1000,646,-1041,653,-1066,603,-1080,597,-1064,580,-1069],"seats"],["ZONE_2","ZONE 2",876,-746,[955,-436,1085,-531,1098,-545,1099,-544,1111,-555,1113,-554,1132,-570,1135,-568,1160,-591,1162,-589,1188,-611,1189,-610,1202,-621,1203,-620,1209,-626,1211,-624,1217,-631,1218,-629,1242,-653,1248,-647,1255,-654,1239,-670,1256,-688,1246,-698,1240,-692,1237,-695,1231,-689,1173,-745,1178,-751,1176,-753,1182,-759,1131,-809,1067,-787,1065,-789,1062,-786,1035,-776,1044,-788,1041,-790,1047,-800,1046,-803,1054,-822,1053,-823,1063,-847,1060,-849,1066,-856,1063,-858,1069,-865,1016,-904,1011,-897,1007,-900,1002,-894,998,-896,993,-890,960,-914,932,-929,943,-953,892,-982,888,-975,882,-978,878,-971,871,-975,867,-967,860,-971,856,-964,851,-967,847,-959,782,-998,782,-999,781,-1000,785,-1016,783,-1017,788,-1033,736,-1053,733,-1045,728,-1046,725,-1039,719,-1041,716,-1033,710,-1035,707,-1027,700,-1030,697,-1022,691,-1024,688,-1016,681,-1018,679,-1011,673,-1013,670,-1005,666,-1006,560,-674,655,-638,748,-584,812,-536,933,-421,952,-438],"groups"],["ZONE_3","ZONE 3",-835,-767,[-993,-518,-992,-519,-986,-513,-985,-514,-960,-491,-958,-492,-953,-486,-952,-487,-939,-475,-938,-476,-920,-459,-918,-460,-906,-448,-800,-545,-704,-607,-600,-653,-596,-656,-595,-654,-591,-658,-590,-656,-586,-659,-585,-658,-581,-661,-580,-659,-576,-663,-575,-661,-571,-664,-570,-663,-561,-668,-560,-666,-556,-669,-555,-668,-551,-671,-550,-670,-546,-673,-545,-671,-536,-676,-535,-675,-530,-679,-534,-685,-531,-687,-535,-693,-530,-697,-535,-703,-533,-704,-538,-710,-534,-713,-539,-719,-537,-721,-542,-728,-540,-729,-545,-735,-543,-737,-548,-743,-546,-745,-550,-751,-548,-753,-553,-759,-551,-761,-556,-767,-553,-769,-558,-776,-556,-777,-560,-784,-558,-785,-563,-792,-560,-793,-565,-800,-563,-802,-572,-814,-565,-819,-570,-825,-568,-827,-573,-833,-571,-835,-576,-841,-574,-843,-578,-849,-576,-851,-581,-857,-577,-859,-582,-866,-580,-867,-585,-874,-583,-875,-587,-882,-585,-884,-589,-890,-588,-892,-592,-898,-590,-900,-598,-914,-595,-916,-600,-923,-599,-924,-606,-938,-602,-941,-613,-963,-612,-964,-616,-971,-614,-972,-619,-979,-617,-980,-621,-987,-619,-988,-624,-995,-621,-996,-625,-1003,-623,-1005,-626,-1010,-616,-1016,-621,-1024,-630,-1020,-635,-1028,-637,-1027,-642,-1035,-646,-1033,-651,-1041,-653,-1039,-659,-1047,-661,-1046,-666,-1054,-669,-1052,-680,-1067,-700,-1059,-700,-1060,-705,-1057,-705,-1058,-710,-1056,-710,-1057,-715,-1054,-715,-1055,-720,-1052,-720,-1053,-725,-1051,-725,-1052,-731,-1048,-726,-1041,-729,-1039,-725,-1033,-729,-1031,-725,-1025,-729,-1022,-724,-1016,-777,-978,-830,-1008,-880,-984,-876,-977,-877,-976,-874,-968,-875,-968,-872,-960,-873,-959,-867,-943,-869,-943,-861,-918,-862,-918,-858,-910,-861,-909,-858,-901,-862,-899,-859,-891,-862,-889,-860,-887,-958,-939,-1009,-906,-1005,-899,-1007,-897,-1002,-890,-1004,-889,-1000,-882,-1002,-880,-998,-873,-1000,-872,-998,-869,-1053,-821,-1058,-827,-1062,-824,-1067,-830,-1071,-827,-1077,-833,-1080,-830,-1086,-836,-1090,-833,-1095,-839,-1140,-799,-1134,-792,-1137,-790,-1131,-784,-1133,-782,-1127,-776,-1184,-727,-1188,-732,-1192,-728,-1198,-734,-1200,-733,-1205,-739,-1227,-720,-1220,-713,-1219,-714,-1200,-697,-1176,-673,-1175,-674,-1124,-628,-1123,-629,-1058,-573,-1057,-574,-1000,-523,-999,-525],"groups"],["ZONE_4","ZONE 4",1253,63,[916,418,922,424,916,431,922,436,915,445,922,450,918,454,987,519,952,551,1121,732,1176,678,1177,683,1184,682,1189,674,1196,679,1201,674,1207,679,1218,666,1212,661,1217,655,1211,649,1216,643,1214,642,1299,507,1306,511,1311,504,1313,511,1319,509,1317,501,1328,508,1338,494,1330,489,1334,483,1327,479,1333,470,1328,467,1386,333,1392,314,1400,316,1402,307,1410,310,1412,303,1420,305,1425,288,1407,254,1444,116,1446,117,1447,108,1455,109,1456,105,1464,105,1466,87,1463,87,1446,61,1442,-68,1447,-63,1452,-68,1450,-79,1459,-79,1458,-86,1467,-86,1466,-105,1458,-105,1458,-113,1449,-112,1449,-122,1444,-122,1416,-278,1422,-280,1419,-290,1427,-292,1425,-300,1433,-303,1427,-319,1419,-316,1418,-324,1412,-328,1409,-322,1406,-331,1398,-328,1350,-471,1354,-473,1351,-479,1358,-483,1357,-486,1365,-490,1332,-556,1329,-554,1274,-577,1246,-635,1260,-643,1257,-649,1249,-645,1249,-644,1242,-640,1242,-639,1221,-625,1221,-624,1207,-615,1208,-613,1193,-605,1194,-603,1186,-599,1187,-598,1179,-594,1180,-593,1172,-589,1173,-588,1158,-579,1159,-578,1144,-569,1145,-568,1137,-564,1138,-562,1130,-559,1131,-557,1124,-554,1124,-552,1110,-543,1110,-542,1096,-533,1096,-532,1082,-523,1083,-522,1075,-518,1076,-517,1068,-513,1069,-512,1061,-508,1062,-507,1054,-503,1055,-501,1040,-493,1041,-491,1033,-488,1034,-486,1026,-482,1027,-481,998,-462,999,-460,992,-457,993,-455,985,-451,986,-450,978,-446,979,-445,971,-441,972,-440,964,-436,965,-434,957,-431,958,-429,950,-425,951,-424,937,-415,998,-291,1039,-168,1049,-106,1054,29,1047,85,1016,205,991,263,923,370,930,375,916,392,922,397,916,405,922,411],"groups"],["ZONE_5","ZONE 5",-1205,172,[-1447,-47,-1448,-42,-1439,-41,-1440,-31,-1431,-30,-1432,-16,-1431,-16,-1419,123,-1426,125,-1424,130,-1433,132,-1431,139,-1439,141,-1434,163,-1421,160,-1426,166,-1420,170,-1416,164,-1414,174,-1406,172,-1370,324,-1371,325,-1369,332,-1376,335,-1374,342,-1381,346,-1373,366,-1365,363,-1362,370,-1354,367,-1351,378,-1345,380,-1344,378,-1261,517,-1275,526,-1271,532,-1278,537,-1267,556,-1256,549,-1258,556,-1251,558,-1249,552,-1244,561,-1237,556,-1229,569,-1228,568,-1134,683,-1142,691,-1137,696,-1142,702,-1126,717,-1090,715,-983,811,-985,814,-977,819,-982,826,-975,831,-979,838,-961,850,-956,843,-950,847,-946,840,-937,846,-934,842,-865,877,-751,658,-794,636,-744,555,-747,554,-719,511,-724,507,-729,514,-872,385,-915,333,-983,220,-1006,163,-1033,47,-1040,-27,-1031,-157,-1016,-222,-962,-360,-936,-406,-911,-443,-946,-466,-943,-470,-1000,-507,-998,-511,-1047,-544,-1045,-547,-1102,-584,-1099,-588,-1156,-625,-1153,-629,-1195,-656,-1244,-694,-1262,-667,-1255,-662,-1259,-657,-1252,-653,-1256,-646,-1252,-643,-1335,-497,-1338,-498,-1341,-490,-1349,-493,-1352,-485,-1359,-488,-1368,-468,-1360,-465,-1362,-458,-1354,-455,-1357,-448,-1349,-445,-1407,-296,-1409,-296,-1411,-289,-1419,-291,-1421,-281,-1429,-283,-1434,-261,-1426,-260,-1427,-254,-1419,-252,-1421,-244,-1417,-244,-1428,-79,-1445,-80,-1446,-65,-1455,-65,-1456,-48],"groups"],["ZONE_6","ZONE 6",522,811,[130,927,139,927,139,935,150,935,150,944,160,944,160,952,174,952,174,961,186,961,187,986,195,986,195,994,205,994,205,1003,212,1003,212,1011,222,1011,222,1020,235,1020,235,1028,241,1028,241,1037,249,1037,249,1045,260,1045,260,1054,272,1054,272,1062,289,1062,290,1067,370,1056,564,1019,564,1018,768,961,974,870,1027,835,1021,823,1109,742,947,556,908,590,845,499,843,500,828,478,774,512,770,505,628,568,492,605,493,607,487,608,487,610,303,645,229,655,83,655,84,749,84,758,83,758,83,765,85,765,87,884,92,884,92,893,106,893,107,918,130,918],"groups"],["ZONE_7","ZONE 7",-389,828,[-233,1066,-233,1062,-203,1062,-203,1054,-193,1054,-193,1045,-184,1045,-184,1037,-174,1037,-174,1028,-164,1028,-164,1020,-155,1020,-155,1011,-146,1011,-146,1003,-140,1003,-140,994,-130,994,-130,986,-117,986,-117,977,-113,977,-112,952,-95,952,-95,944,-84,944,-84,935,-74,935,-74,927,-62,927,-62,918,-42,918,-42,910,-40,910,-40,901,-39,901,-39,893,-29,893,-29,859,-26,859,-27,706,-21,706,-21,655,-165,655,-245,644,-419,610,-580,566,-583,576,-613,565,-616,573,-625,570,-628,578,-639,574,-642,582,-650,579,-653,587,-657,585,-663,601,-666,600,-668,608,-676,606,-705,681,-748,659,-860,879,-766,927,-769,934,-759,937,-762,945,-728,958,-512,1016,-306,1056],"groups"],["LOGES","LOGES",17,-1133,[264,-1083,281,-1153,137,-1166,41,-1169,-54,-1169,-102,-1167,-197,-1160,-244,-1155,-230,-1084,-185,-1089,-96,-1095,-51,-1097,39,-1097,129,-1094],"groups"],["PRESSE","PRESSE",-323,-990,[-259,-1068,-338,-1061,-451,-1041,-425,-898,-301,-920,-182,-931,-191,-1007,-230,-1003,-232,-1020,-253,-1018],"disabled"],["TAMPON","TAMPON",29,770,[-8,655,-8,884,61,884,57,655],"disabled"]]}''';
