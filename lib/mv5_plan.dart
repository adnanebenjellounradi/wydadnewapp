// ═══════════════════════════════════════════════════════════════
// PLAN 2D — Complexe Sportif Mohammed V (relevé DWG, 108 blocs)
//   Même rendu que le « Plan 2D » de référence : fond sombre, blocs
//   colorés par catégorie, pelouse rayée, zoom (⤢ + −) et mini-carte.
//   Repère : px à 10,6 px/m, origine = centre du terrain, y vers le bas,
//   Tribune Ouest en haut (plan toujours horizontal).
//   Chaque bloc est rattaché à une zone de l'API (stadium_map) par son angle.
// ═══════════════════════════════════════════════════════════════
part of 'stadium_map.dart';

const _kMv5Bg = Color(0xFF161618);
const _kMv5Apron = Color(0xFF1C1C1F);
const _kMv5Block = Color(0xFF2C2C31);
const _kMv5Stroke = Color(0xFF3E3E46);
const _kMv5World = Rect.fromLTRB(-1500, -1100, 1500, 1100);

class _Mv5Block {
  final String sector, label;
  final Offset c;
  final Path path;
  final Rect bb;
  _Mv5Block(this.sector, this.label, this.c, this.path, this.bb);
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
      final p = Path()..moveTo(pts[0].toDouble(), pts[1].toDouble());
      for (var k = 2; k + 1 < pts.length; k += 2) {
        p.lineTo(pts[k].toDouble(), pts[k + 1].toDouble());
      }
      p.close();
      blocks.add(_Mv5Block('${b[0]}', '${b[1]}', Offset((b[2] as num).toDouble(), (b[3] as num).toDouble()), p,
          p.getBounds()));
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
  List<int?> ticketsFor(StadiumLayout l) => _assign[l] ??= _compute(l);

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
    int? byName(List<String> names) {
      for (final z in l.zones) {
        final n = _norm(z.name), c = _norm(z.code.replaceAll('-', ' '));
        if (names.contains(n) || names.contains(c)) return z.ticketId;
      }
      return null;
    }

    const named = {
      'VVIP': ['vvip'],
      'VIP13': ['vip sud', 'vs'],
      'VIP24': ['vip nord', 'vn'],
    };
    final cache = <String, int?>{};
    return [
      for (final b in blocks)
        () {
          final names = named[b.sector];
          if (names != null) {
            final id = cache.putIfAbsent(b.sector, () => byName(names));
            if (id != null) return id;
          }
          final th = math.atan2(b.c.dy / 650, b.c.dx / 1050);
          final n = <StadiumZone, int>{};
          for (var k = .35; k <= 1.0; k += .05) {
            final p = c + Offset(hx * k * math.cos(th), hy * k * math.sin(th));
            for (final z in l.zones.reversed) {
              if (z.path.contains(p)) {
                n[z] = (n[z] ?? 0) + 1;
                break;
              }
            }
          }
          if (n.isEmpty) return null;
          return (n.entries.toList()..sort((a, b) => b.value.compareTo(a.value))).first.key.ticketId;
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
    _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 1600))..repeat(reverse: true);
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

  List<(String, Color)> _legendCats() {
    final seen = <double>{};
    final out = <(String, Color)>[];
    final sorted = [...widget.tickets]..sort((a, b) => tpNum(a['price']).compareTo(tpNum(b['price'])));
    for (final t in sorted) {
      if (stadiumTicketState(t, salesClosed: widget.salesClosed) != 'bookable') continue;
      final p = tpNum(t['price']);
      if (seen.add(p)) out.add((_shortPrice(p), widget.colors[tpInt(t['id'])] ?? _kMv5Block));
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
    final c = widget.colors[widget.selectedId] ?? kSeatPrimary;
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
                            colors: widget.colors,
                            bookable: {for (final t in widget.tickets) tpInt(t['id']): _bookable(tpInt(t['id']))},
                            selectedId: widget.selectedId,
                            pressed: _pressed,
                            intro: _intro,
                          ),
                        ),
                      ),
                      IgnorePointer(
                        child: CustomPaint(
                          size: size,
                          painter: _Mv5Halo(s: _s, ids: ids, selectedId: widget.selectedId, pulse: _pulse),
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

class _Mv5Painter extends CustomPainter {
  final double s;
  final List<int?> ids;
  final Map<int, Color> colors;
  final Map<int, bool> bookable;
  final int? selectedId, pressed;
  final Animation<double> intro;
  _Mv5Painter({
    required this.s,
    required this.ids,
    required this.colors,
    required this.bookable,
    required this.selectedId,
    required this.pressed,
    required this.intro,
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
      ..strokeWidth = 1.1 * px
      ..strokeJoin = StrokeJoin.round;
    for (var k = 0; k < m.blocks.length; k++) {
      final b = m.blocks[k], id = ids[k];
      final ok = id != null && (bookable[id] ?? false);
      final col = ok ? (colors[id] ?? _kPalette[0]) : _kMv5Block;
      final alpha = ok ? (id == pressed || id == selectedId ? 1.0 : .82) : 1.0;
      canvas.drawPath(b.path, Paint()..color = Color.lerp(_kMv5Block, col, a)!.withOpacity(alpha));
      edge.color = ok ? _kMv5Bg.withOpacity(.85) : _kMv5Stroke;
      canvas.drawPath(b.path, edge);
    }

    // Numéros des blocs (droits, masqués s'ils ne tiennent pas)
    for (var k = 0; k < m.blocks.length; k++) {
      final b = m.blocks[k], id = ids[k];
      final ok = id != null && (bookable[id] ?? false);
      final tp = TextPainter(
        text: TextSpan(
          text: b.label,
          style: TextStyle(
              fontFamily: tpFont,
              fontSize: 10.5 * px,
              fontWeight: FontWeight.w700,
              color: (ok ? const Color(0xFF0E1A12) : const Color(0xFFC9C9CF)).withOpacity(a)),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final r = Rect.fromCenter(center: b.c, width: tp.width + 2 * px, height: tp.height * .8);
      if (![r.topLeft, r.topRight, r.bottomLeft, r.bottomRight].every(b.path.contains)) continue;
      tp.paint(canvas, b.c - Offset(tp.width / 2, tp.height / 2));
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _Mv5Painter o) =>
      o.s != s ||
      o.ids != ids ||
      o.colors != colors ||
      o.selectedId != selectedId ||
      o.pressed != pressed ||
      o.bookable.toString() != bookable.toString();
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
      final id = ids[i];
      canvas.drawPath(m.blocks[i].path, Paint()..color = id == null ? _kMv5Block : (colors[id] ?? _kMv5Block));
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
const _kMv5Data = r'''{"r":[1050,1047,1043,1037,1031,1023,1014,1004,993,982,970,957,943,929,915,900,886,871,856,842,827,813,800,786,774,761,750,739,728,719,710,701,694,687,680,674,669,665,661,657,654,652,650,649,648,648,648,648,649,651,653,655,658,662,666,671,676,682,688,695,703,711,720,730,740,751,762,774,786,799,812,825,839,852,866,880,894,907,920,933,945,957,968,978,988,996,1004,1011,1017,1022,1025,1028,1029,1030,1029,1027,1025,1021,1017,1011,1005,998,991,983,974,965,956,947,937,927,917,908,898,889,879,870,862,853,845,838,831,824,817,811,805,800,795,791,787,783,780,777,775,772,771,769,769,768,768,768,769,771,773,775,778,782,786,791,797,803,810,817,825,834,843,852,863,873,884,895,907,919,930,942,954,965,976,987,997,1007,1016,1024,1031,1037,1043,1047,1050,1052,1052,1052],
"b":[
["7","7",-1031,-732,[-1096,-839,-1101,-834,-1108,-827,-1112,-824,-1130,-807,-1134,-804,-1140,-799,-1112,-728,-1105,-710,-1067,-674,-1012,-622,-1002,-613,-995,-620,-972,-641,-925,-684,-914,-694,-979,-778,-990,-791,-995,-798,-1002,-805,-1019,-814,-1065,-829,-1084,-835]],
["7","7",-880,-568,[-882,-655,-894,-644,-906,-633,-947,-596,-966,-578,-950,-563,-888,-505,-876,-493,-867,-484,-860,-491,-831,-517,-810,-536,-799,-547,-806,-557,-811,-563,-817,-570,-864,-631]],
["7","7",-1052,-605,[-1206,-738,-1220,-725,-1228,-718,-1180,-675,-1010,-531,-1003,-526,-906,-448,-873,-479,-889,-494,-1103,-700,-1111,-706]],
["7","7",-900,-806,[-958,-938,-965,-934,-1002,-910,-1009,-906,-987,-814,-977,-800,-967,-786,-911,-711,-906,-704,-901,-697,-878,-667,-870,-672,-865,-675,-852,-683,-816,-706,-803,-715,-789,-723,-781,-728,-791,-747,-869,-890,-879,-896,-921,-919,-929,-923,-938,-928,-947,-932]],
["7","7",-790,-636,[-777,-722,-809,-701,-851,-675,-860,-669,-865,-666,-873,-660,-860,-643,-814,-582,-791,-551,-783,-556,-754,-575,-713,-601,-719,-612,-743,-657,-759,-687,-767,-702]],
["5","5",-592,-730,[-565,-809,-575,-806,-606,-796,-631,-787,-661,-777,-613,-649,-564,-666,-539,-675,-531,-677,-531,-699,-536,-716,-538,-724]],
["5","5",-788,-890,[-830,-1007,-842,-1001,-880,-984,-861,-886,-852,-870,-839,-848,-814,-803,-802,-781,-796,-770,-774,-780,-696,-816,-688,-820,-716,-896,-731,-936,-734,-944,-739,-952,-746,-959,-755,-965]],
["5","5",-693,-690,[-669,-773,-753,-734,-758,-732,-762,-730,-771,-726,-757,-699,-744,-677,-705,-607,-696,-611,-653,-631,-634,-639,-621,-646,-652,-729,-664,-761]],
["5","5",-656,-924,[-680,-1066,-697,-1060,-722,-1052,-730,-1049,-733,-982,-732,-964,-730,-955,-664,-784,-645,-791,-605,-804,-566,-818,-617,-1021]],
["VIP13","1-3 VIP",-367,-939,[-367,-1065,-377,-1063,-396,-1060,-456,-1048,-453,-1027,-434,-927,-431,-909,-272,-738,-251,-740,-328,-965,-341,-997]],
["PRESSE","Presse",-174,-883,[-165,-889,-171,-889,-177,-889,-180,-889,-182,-888,-184,-885,-184,-877,-177,-877,-172,-877,-171,-877,-164,-878,-164,-882]],
["PRESSE","Presse",-268,-992,[-265,-1076,-273,-1076,-279,-1075,-317,-1072,-345,-1069,-358,-1066,-369,-1064,-365,-1043,-323,-926,-185,-940,-186,-955,-191,-995,-194,-1013]],
["PRESSE","Presse",-224,-805,[-178,-875,-189,-874,-195,-873,-226,-870,-258,-867,-294,-864,-293,-856,-292,-848,-290,-839,-289,-831,-287,-822,-286,-817,-274,-780,-262,-746,-251,-740,-230,-742,-223,-742,-190,-746,-166,-748,-175,-850,-176,-854]],
["VVIP","Silver Sud",-137,-844,[-111,-917,-129,-917,-139,-917,-157,-885,-156,-866,-154,-833,-149,-778,-131,-778,-121,-779,-111,-901]],
["VVIP","Gold Sud bas",-62,-795,[-32,-827,-43,-826,-77,-824,-95,-823,-93,-764,-81,-764,-54,-766,-29,-767,-30,-806]],
["VVIP","Gold Centre",21,-798,[0,-828,0,-768,11,-768,31,-768,42,-767,43,-806,43,-827,25,-827]],
["VVIP","Gold Nord bas",97,-796,[67,-827,65,-806,64,-767,127,-764,130,-824,118,-824]],
["VVIP","Silver Nord",178,-879,[197,-970,185,-970,179,-970,160,-970,160,-779,171,-779,188,-778,198,-883]],
["VVIP","Abonnés Sud",-55,-873,[-12,-896,-35,-895,-61,-894,-86,-893,-96,-893,-102,-849,-31,-850,-13,-850,-11,-874]],
["VVIP","Abonnés Nord",96,-872,[53,-894,52,-873,55,-850,79,-850,113,-850,119,-850,145,-850,137,-892,127,-892,70,-894]],
["VVIP","Comité visiteur",-62,-950,[-26,-970,-38,-970,-83,-969,-102,-969,-102,-954,-102,-941,-84,-929,-60,-929,-38,-929,-26,-929,-26,-955]],
["VVIP","Comité WAC",123,-950,[139,-970,119,-970,107,-970,108,-944,108,-929,127,-929,139,-929]],
["VIP24","2-4 VIP",482,-870,[495,-905,486,-907,480,-884,479,-880,479,-879,479,-877,476,-867,468,-836,477,-834,483,-857,484,-862,485,-864,487,-874]],
["VIP24","2-4 VIP",383,-901,[447,-1132,435,-1125,369,-1077,218,-884,218,-882,217,-872,215,-855,213,-839,206,-771,204,-754,421,-722,612,-1051,627,-1087,616,-1091,603,-1094,487,-1124,455,-1131]],
["VIP24","2-4 VIP",320,-1015,[336,-1074,292,-1066,282,-1048,280,-1039,277,-1013,271,-968,283,-966,349,-957,350,-965,364,-1049,366,-1057,366,-1062,363,-1071,349,-1073]],
["VIP24","2-4 VIP",274,-949,[233,-969,208,-962,206,-954,228,-943,261,-939,327,-930,333,-929,344,-927,346,-940,347,-944,345,-953,331,-955,266,-964]],
["6","6",626,-723,[594,-806,590,-793,580,-761,553,-676,563,-673,611,-655,629,-648,650,-640,656,-651,680,-706,705,-765,695,-769,638,-790]],
["6","6",698,-915,[737,-1052,681,-1017,672,-1011,655,-997,596,-814,618,-806,623,-804,646,-795,692,-778,707,-772,713,-784,775,-933,782,-950,788,-1033,779,-1036]],
["6","6",731,-676,[712,-763,707,-750,677,-679,659,-636,680,-624,703,-611,712,-605,726,-597,739,-590,746,-600,755,-615,804,-694,811,-706,797,-714,727,-754,722,-757]],
["6","6",837,-871,[894,-981,803,-953,792,-948,788,-938,775,-907,738,-820,734,-809,741,-804,754,-797,798,-771,837,-749,884,-824,911,-868,915,-876,943,-952,935,-957,930,-960]],
["8","8",826,-614,[820,-701,812,-690,790,-654,747,-585,764,-573,768,-570,800,-546,821,-530,880,-597,911,-633,894,-646,881,-655,877,-659,850,-678]],
["8","8",949,-778,[1017,-903,945,-880,928,-870,824,-708,831,-702,836,-699,840,-696,879,-667,917,-639,1042,-784,1068,-865,1057,-873]],
["8","8",1073,-560,[1211,-686,1177,-678,1157,-673,1047,-578,924,-472,901,-452,913,-440,933,-421,964,-443,1224,-633]],
["8","8",910,-541,[915,-627,906,-617,879,-585,840,-539,827,-523,853,-498,875,-477,887,-466,893,-459,923,-484,974,-528,997,-549,989,-556,985,-560,970,-575]],
["8","8",1073,-699,[1130,-809,1063,-787,1054,-783,949,-664,1018,-598,1022,-594,1035,-582,1254,-650,1255,-689,1179,-762,1176,-765,1139,-800,1136,-803]],
["10","10",1049,-345,[1094,-405,1082,-398,1045,-378,1031,-369,975,-338,979,-330,986,-316,995,-297,999,-289,1104,-335,1124,-344,1117,-358]],
["10","10",1259,-452,[1305,-564,1138,-429,1149,-407,1170,-365,1182,-368,1307,-423,1348,-441,1364,-491,1360,-497,1351,-516,1332,-554]],
["10","10",1125,-492,[1257,-652,1043,-496,1022,-480,947,-423,937,-415,943,-403,947,-394,960,-368,967,-354,971,-346,1005,-364,1042,-385,1289,-522,1293,-538]],
["10","10",1087,-247,[1126,-338,1114,-333,1067,-312,1028,-295,1001,-283,1005,-269,1033,-185,1039,-167,1052,-169,1143,-189,1160,-193,1173,-197,1165,-221,1137,-304,1129,-329]],
["10","10",1282,-310,[1359,-442,1184,-364,1176,-361,1168,-357,1153,-350,1133,-342,1136,-333,1139,-323,1180,-199,1193,-200,1218,-206,1343,-234,1360,-238,1393,-245,1401,-248,1411,-252,1432,-304,1430,-311,1428,-316]],
["12","12",1115,-145,[1173,-190,1160,-187,1094,-172,1053,-163,1040,-160,1042,-151,1045,-135,1050,-106,1088,-108,1147,-117,1156,-119,1185,-125,1181,-145,1177,-170]],
["12","12",1334,-184,[1422,-247,1222,-202,1224,-192,1233,-142,1235,-129,1256,-131,1417,-151,1425,-153,1438,-156,1428,-211]],
["12","12",1327,-47,[1428,-148,1274,-128,1240,-124,1232,-123,1194,-118,1194,-109,1194,-104,1195,-88,1197,-1,1198,14,1198,19,1198,24,1198,33,1287,40,1364,46,1423,50,1445,51,1467,-89,1466,-103]],
["12","12",1122,-40,[1186,-117,1050,-99,1051,-69,1052,-22,1053,14,1054,23,1083,26,1100,27,1160,31,1190,32,1189,-4,1187,-91,1186,-102]],
["14","14",1346,87,[1240,39,1239,48,1239,53,1238,58,1235,88,1232,111,1253,116,1423,143,1464,104,1466,89,1442,52,1431,51,1414,50]],
["14","14",1121,63,[1054,28,1052,47,1050,67,1048,81,1060,85,1128,95,1153,99,1183,103,1186,72,1189,46,1190,36,1126,32,1084,30]],
["14","14",1298,216,[1190,109,1188,118,1168,192,1152,256,1195,273,1339,326,1355,332,1374,338,1421,303,1424,291,1434,148,1413,145,1237,116,1211,112,1203,111]],
["14","14",1100,163,[1047,87,1019,196,1016,205,1076,227,1144,253,1182,108]],
["16","16",1271,353,[1188,276,1185,285,1181,294,1162,336,1159,345,1261,396,1315,422,1342,435,1346,426,1354,408,1364,384,1370,371,1376,357,1380,348]],
["16","16",1067,265,[1013,211,1010,220,1001,239,997,248,992,261,1003,267,1018,275,1102,316,1114,322,1118,313,1131,283,1141,259,1049,225]],
["16","16",1188,465,[1117,333,1082,388,1063,418,1037,461,1221,605,1232,612,1330,505,1333,501,1336,495,1329,438]],
["16","16",1015,357,[987,269,952,325,938,347,928,364,923,371,946,390,986,421,1031,455,1038,443,1063,404,1104,338,1110,330,1098,324,1090,320,1067,308,1021,286,998,274]],
["18","18",1056,633,[975,530,969,536,965,539,958,546,951,552,960,562,983,587,995,599,1012,618,1120,732,1132,720,1158,696,1042,590]],
["18","18",1124,592,[1065,492,1055,503,1035,527,1017,548,1149,674,1156,679,1165,686,1208,678,1217,667,1218,610,1176,578,1129,541]],
["18","18",963,450,[924,382,917,391,916,446,920,457,965,498,972,504,982,511,991,500,1018,469,1025,461,961,411,954,406]],
["20","20",824,794,[841,631,828,637,733,679,700,694,691,697,741,847,768,928,778,957,792,950,859,920,908,899,961,876,975,869,957,835,848,642]],
["20","20",737,596,[771,505,753,513,711,531,664,552,646,560,655,588,677,653,689,690,703,684,809,637,838,624,798,553,785,531,777,516]],
["20","20",963,739,[931,623,923,628,906,640,875,659,976,842,980,849,989,859,1015,842,1020,839,1025,836,1047,790,1041,780,978,689]],
["20","20",1017,666,[948,556,941,562,930,571,923,577,941,601,956,622,1075,773,1109,741,1006,623,962,572]],
["20","20",850,553,[828,478,819,484,808,534,815,551,851,615,864,607,872,601,890,590,894,587,903,582,856,515,846,501,836,488]],
["20","20",632,861,[668,706,650,711,521,747,573,966,584,1012,594,1009,727,972,750,966,739,929,680,743,675,727]],
["20","20",574,654,[625,569,616,571,534,594,487,607,519,740,558,729,612,714,651,703,656,701,666,699,639,613,634,597,629,581]],
["22","22",282,717,[303,645,293,647,244,653,245,666,247,683,258,788,274,786,323,780,321,767,320,759,314,717,309,683]],
["22","22",449,906,[504,754,489,757,431,768,379,778,358,782,343,784,347,814,360,898,377,1015,379,1032,383,1054,530,1026,556,1021,566,1019,563,1006,561,998,557,981,545,932]],
["22","22",409,696,[471,613,461,615,427,622,371,632,322,642,325,663,330,696,342,777,357,774,393,767,502,746,495,717,489,692,485,675]],
["22","22",186,896,[84,799,85,854,85,871,86,881,107,916,250,1044,261,1052,281,1067,240,799]],
["22","22",158,724,[82,655,82,668,83,761,84,791,240,791,234,718,227,655]],
["22","22",312,950,[330,830,294,834,274,837,264,838,265,851,274,927,275,944,279,978,285,1037,287,1054,289,1066,304,1064,332,1061,364,1057,358,1019,338,885]],
["T","T",26,840,[-9,799,-9,863,-9,871,-9,884,62,884,62,863,62,837,61,799,41,799]],
["T","T",25,724,[-9,655,-9,791,61,791,59,693,59,685,58,655]],
["23","23",-537,938,[-481,804,-482,803,-519,859,-528,874,-565,934,-592,980,-595,993,-560,1003,-529,1012,-525,990]],
["23","23",-346,699,[-374,619,-400,660,-419,691,-437,722,-450,743,-438,746,-433,747,-309,770,-289,774,-287,761,-274,678,-268,640,-283,637,-303,633,-324,629,-361,622]],
["23","23",-396,903,[-450,751,-505,987,-512,1016,-502,1018,-497,1019,-341,1049,-331,1051,-319,971,-293,803,-290,782,-299,781,-304,780,-385,764,-415,758]],
["23","23",-223,716,[-244,644,-248,674,-261,758,-265,779,-254,780,-200,788,-191,716,-185,665,-184,652,-234,646]],
["23","23",-254,949,[-272,829,-275,850,-307,1056,-275,1060,-232,1066,-230,1053,-228,1036,-226,1011,-212,893,-205,838,-215,836,-231,834,-252,831]],
["23","23",-102,723,[-166,655,-169,701,-176,791,-37,791,-31,710,-31,685,-31,655]],
["23","23",-127,900,[-177,799,-210,1048,-212,1067,-193,1052,-117,984,-46,916,-43,897,-36,821,-36,812,-36,799,-46,799]],
["21","21",-987,737,[-903,653,-904,652,-1035,747,-1043,758,-1036,764,-1005,791,-991,775,-941,706,-926,685]],
["21","21",-651,630,[-612,566,-639,575,-651,581,-659,588,-678,609,-697,657,-702,669,-677,678,-671,680,-650,688,-641,691,-634,671,-623,638,-605,582,-601,570]],
["21","21",-790,784,[-749,659,-755,670,-762,685,-770,701,-828,814,-851,859,-861,878,-843,887,-829,895,-820,899,-718,675,-726,670]],
["21","21",-725,835,[-721,716,-726,728,-735,752,-770,838,-792,896,-760,946,-740,953,-726,958,-675,800,-670,784,-665,768,-656,739,-671,734,-696,725]],
["21","21",-526,652,[-581,566,-623,695,-507,727,-486,733,-466,739,-461,718,-455,693,-438,618,-435,606,-470,596,-572,568]],
["21","21",-592,845,[-625,703,-629,715,-699,933,-709,962,-678,970,-622,986,-593,994,-581,976,-572,961,-530,894,-494,833,-484,818,-468,746,-482,742,-488,741,-529,730,-611,707]],
["21","21",-411,658,[-417,611,-443,723,-450,752,-449,753,-384,649,-375,633,-372,620,-387,617,-408,613]],
["19","19",-828,763,[-781,643,-794,660,-871,792,-906,856,-864,877,-857,866,-849,851,-750,659]],
["19","19",-785,566,[-716,508,-739,510,-784,520,-796,524,-822,559,-827,566,-837,580,-844,591,-827,603,-814,612,-788,629,-746,560]],
["19","19",-910,747,[-881,637,-905,666,-911,673,-937,707,-968,747,-994,784,-978,839,-962,849,-919,845,-890,800,-841,720,-837,713,-819,679,-844,662]],
["17","17",-946,408,[-908,342,-947,368,-981,393,-1019,421,-1000,444,-987,460,-980,468,-974,476,-958,461,-908,415,-895,404,-873,384,-879,376]],
["17","17",-1118,548,[-1031,432,-1090,474,-1173,534,-1214,565,-1223,574,-1214,585,-1168,641,-1161,649,-1039,536,-1019,517,-1024,440]],
["17","17",-866,485,[-864,393,-875,399,-894,416,-913,434,-938,457,-951,468,-966,484,-947,501,-866,574,-855,584,-840,568,-780,485,-774,474,-780,468,-834,419,-857,399]],
["17","17",-1005,628,[-974,487,-1022,530,-1085,587,-1123,622,-1135,633,-1148,648,-1141,703,-1136,708,-1132,711,-1128,715,-1040,759,-1023,748,-1001,733,-910,666,-858,592,-868,583,-887,566,-914,542]],
["15","15",-1007,318,[-978,228,-1044,258,-1102,287,-1091,305,-1080,322,-1040,389,-1029,407,-1024,416,-932,346,-915,333,-922,321,-944,285,-957,263,-971,241]],
["15","15",-1182,424,[-1109,290,-1160,312,-1245,352,-1268,362,-1291,373,-1315,385,-1322,389,-1331,397,-1277,539,-1274,544,-1267,554,-1226,568,-1031,420,-1041,404,-1049,390,-1091,320,-1104,298]],
["15","15",-1059,221,[-1004,169,-1089,197,-1132,216,-1122,240,-1107,278,-1095,272,-1087,269,-1056,254,-1048,251,-983,220,-991,201,-995,192]],
["15","15",-1273,309,[-1188,233,-1200,237,-1225,244,-1281,263,-1330,280,-1345,288,-1362,296,-1381,347,-1376,358,-1373,365,-1348,379,-1335,385,-1279,360,-1194,320,-1160,302,-1171,275,-1183,246]],
["13","13",-1089,120,[-1034,44,-1081,49,-1106,52,-1132,55,-1157,59,-1170,63,-1168,72,-1164,87,-1150,148,-1136,208,-1090,194,-1018,167,-1006,162,-1008,154,-1010,148,-1016,123,-1026,78,-1030,62,-1032,52]],
["13","13",-1288,166,[-1178,61,-1225,67,-1242,69,-1250,70,-1377,86,-1402,95,-1412,98,-1438,142,-1437,149,-1436,154,-1434,160,-1376,292,-1211,236,-1163,219,-1143,210,-1145,202,-1158,146]],
["13","13",-1107,13,[-1039,-21,-1086,-20,-1137,-18,-1146,-18,-1163,-16,-1175,-14,-1172,21,-1170,52,-1157,50,-1106,43,-1098,42,-1035,34,-1035,24,-1039,-12]],
["13","13",-1329,31,[-1226,-17,-1281,-15,-1430,-10,-1430,0,-1423,72,-1422,87,-1409,85,-1367,79,-1317,72,-1258,64,-1220,58,-1222,39,-1222,28,-1224,8,-1225,-3]],
["11","11",-1106,-94,[-1154,-173,-1166,-173,-1168,-148,-1175,-44,-1177,-24,-1155,-23,-1129,-23,-1078,-26,-1061,-27,-1040,-29,-1038,-48,-1037,-69,-1034,-111,-1033,-131,-1031,-151,-1069,-159,-1145,-172]],
["11","11",-1311,-108,[-1418,-217,-1454,-62,-1455,-50,-1430,-14,-1206,-21,-1185,-24,-1184,-33,-1179,-105,-1175,-162,-1174,-177,-1397,-216]],
["11","11",-1315,-251,[-1385,-314,-1418,-291,-1429,-281,-1431,-275,-1434,-263,-1414,-226,-1361,-215,-1215,-191,-1213,-200,-1202,-245,-1198,-264,-1210,-268,-1251,-280,-1349,-308]],
["11","11",-1093,-201,[-1150,-247,-1158,-212,-1161,-202,-1162,-197,-1163,-192,-1165,-182,-1069,-164,-1031,-159,-1029,-168,-1026,-178,-1018,-213,-1055,-224,-1080,-231,-1112,-240,-1138,-245]],
["9","9",-1250,-382,[-1311,-513,-1360,-487,-1366,-470,-1393,-328,-1324,-308,-1176,-267,-1167,-265,-1155,-263,-1148,-281,-1107,-387,-1100,-405,-1126,-419,-1247,-482,-1301,-509]],
["9","9",-1059,-307,[-1093,-402,-1096,-392,-1138,-285,-1140,-280,-1147,-261,-1135,-256,-1127,-253,-1015,-224,-999,-267,-971,-340,-1005,-357,-1081,-396]],
["9","9",-1103,-551,[-1243,-695,-1248,-687,-1251,-683,-1261,-669,-1256,-611,-936,-407,-925,-423,-911,-444,-947,-474,-1102,-592,-1157,-632]],
["9","9",-1208,-521,[-1270,-610,-1280,-593,-1290,-575,-1317,-527,-1177,-456,-1134,-436,-1127,-448,-1115,-470,-1098,-500,-1108,-508,-1136,-528,-1222,-582]],
["9","9",-1015,-411,[-1057,-470,-1064,-458,-1072,-444,-1079,-430,-1089,-413,-1033,-383,-987,-360,-967,-352,-963,-360,-941,-399,-956,-413,-1007,-445,-1023,-453,-1030,-457]]
]}''';
