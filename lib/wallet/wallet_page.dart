// ═══════════════════════════════════════════════════════════════
// Wydad Pay — Accueil (W1), Historique (H1, H2), Services (S0, S1, S2)
// Maquette : WAC-Wydad-Pay.html
// ═══════════════════════════════════════════════════════════════
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:share_plus/share_plus.dart';
import '/bottomnavigation.dart';
import 'wp_api.dart';
import 'wp_ui.dart';
import 'wp_core.dart';
import 'wp_auth.dart';
import 'wp_money.dart';
import 'wp_account.dart';
import '../l10n/l10n_global.dart';

class WalletPage extends StatefulWidget {
  final String token;
  final String? organizationId;

  const WalletPage({Key? key, required this.token, this.organizationId}) : super(key: key);

  @override
  State<WalletPage> createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {
  late final WpCtx c = WpCtx(widget.token, organizationId: widget.organizationId);
  bool _loading = true;
  bool _hide = false;
  List<WpOp> _ops = [];
  int _page = 1;
  final _scroll = ScrollController();
  final _opsKey = GlobalKey();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _goPage(int p) {
    setState(() => _page = p);
    // remonte au titre « Dernières opérations »
    final ctx = _opsKey.currentContext;
    if (ctx != null) Scrollable.ensureVisible(ctx, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
  }

  @override
  void initState() {
    super.initState();
    _loadHidePref();
    _load();
  }

  static const _kHidePref = 'wallet_hide_balance';

  /// Solde masqué : choix gardé en cache (SharedPreferences)
  Future<void> _loadHidePref() async {
    final p = await SharedPreferences.getInstance();
    final h = p.getBool(_kHidePref) ?? false;
    if (mounted && h != _hide) setState(() => _hide = h);
  }

  void _toggleHide() {
    setState(() => _hide = !_hide);
    SharedPreferences.getInstance().then((p) => p.setBool(_kHidePref, _hide));
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    await c.refresh();
    if (c.hasWallet) _ops = await wpLoadOps(widget.token);
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _open(Widget page) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => page));
    _load();
  }

  @override
  Widget build(BuildContext context) {
    Widget body;
    if (_loading) {
      body = const Center(child: CircularProgressIndicator(color: Colors.white));
    } else if (!c.hasWallet) {
      body = WpWelcome(c: c, onReady: _load);
    } else {
      body = RefreshIndicator(color: tpBrand, onRefresh: _load, child: _home());
    }
    return Scaffold(
      backgroundColor: tpBg3,
      body: Stack(children: [
        const Positioned.fill(child: TpBackground()),
        SafeArea(bottom: false, child: body),
        Positioned(
          left: 16,
          right: 16,
          bottom: 60,
          child: CustomBottomNavigation(
            currentIndex: -1,
            token: widget.token,
            organizationId: widget.organizationId,
            onTap: (i) {
              final route = {0: '/events', 1: '/boutique', 2: '/acceuil', 3: '/editProfile'}[i];
              if (route == null) return;
              Navigator.pushNamed(context, route, arguments: {
                'token': widget.token,
                'organizationId': widget.organizationId,
                if (i == 3) ...{
                  'toggleTheme': () {},
                  'setLanguage': (String s) {},
                  'isDarkMode': false,
                  'currentLocale': 'fr',
                },
              });
            },
          ),
        ),
      ]),
    );
  }

  // ─── W1 — Accueil ───
  Widget _home() {
    // Activation inachevée : PIN explicitement absent et wallet encore vierge
    final needPin = c.info?['pin_set'] == false && c.balance <= 0 && _ops.isEmpty;
    final pages = (_ops.length / wpPerPage).ceil().clamp(1, 9999);
    final pg = _page.clamp(1, pages);
    final pageOps = _ops.skip((pg - 1) * wpPerPage).take(wpPerPage).toList();
    return ListView(controller: _scroll, physics: const AlwaysScrollableScrollPhysics(), padding: const EdgeInsets.only(bottom: 150), children: [
      // .hd
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 4),
        child: Row(children: [
          if (Navigator.of(context).canPop())
            GestureDetector(
              onTap: () => Navigator.maybePop(context),
              child: const Padding(
                padding: EdgeInsets.only(right: 4),
                child: Icon(Icons.chevron_left_rounded, color: Colors.white, size: 30),
              ),
            ),
          Expanded(child: Text('Wydad Pay', style: tpTitleText(size: 24))),
          GestureDetector(
            onTap: () => _open(WpManagePage(c: c)),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0x14FFFFFF),
                border: Border.all(color: const Color(0x40FFFFFF)),
              ),
              child: const Icon(WpI.gear, size: 18, color: Colors.white),
            ),
          ),
        ]),
      ),
      if (needPin)
        GestureDetector(
          onTap: () => _open(WpPinCreatePage(c: c, phone: c.phone, resume: true)),
          child: Container(
            margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: tpGold.withOpacity(0.08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: tpGold.withOpacity(0.3)),
            ),
            child: Row(children: [
              const Icon(WpI.lock, color: tpGold, size: 20),
              const SizedBox(width: 10),
              Expanded(child: Text(l10n.wpChoosePinToFinish, style: tpText(size: 13))),
              const Icon(Icons.chevron_right_rounded, color: tpGold),
            ]),
          ),
        ),
      _balanceCard(),
      _acts4(),
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
        child: Column(key: _opsKey, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text(l10n.wpLatestOpsCaps, style: tpText(size: 13.5, w: FontWeight.w800).copyWith(letterSpacing: 0.8))),
            TpLink(label: l10n.wpSeeAll, onTap: () => _open(WpHistoryPage(c: c, ops: _ops))),
          ]),
          for (final o in pageOps) WpOpRow(o, onTap: () => _open(WpOpPage(c: c, o: o))),
          if (_ops.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Center(
                child: Column(children: [
                  Text(l10n.wpNoOperation, style: tpText(size: 16, w: FontWeight.w800)),
                  const SizedBox(height: 6),
                  Text(l10n.wpTopupToStart, style: tpText(size: 13.5, color: tpMuted)),
                ]),
              ),
            ),
          if (pages > 1) ...wpPager(pg, pages, _ops.length, _goPage),
        ]),
      ),
    ]);
  }

  // .bal
  Widget _balanceCard() {
    final bal = tpMad(c.balance).replaceAll(' MAD', '');
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 14, 16, 0),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment(-0.6, -1),
          end: Alignment(0.6, 1),
          colors: [Color(0xFFB3141F), Color(0xFF7A0D17), Color(0xFF3A050C)],
          stops: [0.0, 0.48, 1.0],
        ),
        border: Border.all(color: const Color(0x24FFFFFF)),
        boxShadow: const [BoxShadow(color: Color(0x59000000), blurRadius: 40, offset: Offset(0, 18))],
      ),
      child: Stack(children: [
        Positioned(
          right: -40,
          top: -60,
          child: Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: const Color(0x0DFFFFFF), width: 26)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            TpLab(l10n.wpAvailableBalanceCaps, color: Color(0xBFFFFFFF)),
            const SizedBox(height: 10),
            Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
              Text(_hide ? '•••••' : bal, style: tpTitleText(size: 34)),
              const SizedBox(width: 8),
              Text('MAD', style: tpText(size: 15, w: FontWeight.w700, color: const Color(0xBFFFFFFF))),
              const Spacer(),
              GestureDetector(
                onTap: _toggleHide,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: const BoxDecoration(color: Color(0x33000000), shape: BoxShape.circle),
                  child: Icon(_hide ? WpI.eyeoff : WpI.eye, size: 18, color: Colors.white),
                ),
              ),
            ]),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(child: Text(wpMaskPhone(c.phone), style: tpText(size: 12.5, color: const Color(0xCCFFFFFF)))),
              GestureDetector(
                onTap: () => _open(WpUpgradePage(c: c)),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: const Color(0x38000000), borderRadius: BorderRadius.circular(12)),
                  child: Text(l10n.wpLevelLimit('${c.level}', '${tpMad(c.limit).replaceAll(',00', '')}'),
                      style: tpText(size: 11.5, w: FontWeight.w700)),
                ),
              ),
            ]),
          ]),
        ),
      ]),
    );
  }

  // .acts4
  Widget _acts4() {
    // Solde à 0 : Transférer et Retirer grisés et inactifs
    final empty = c.balance <= 0;
    Widget a(IconData i, String l, Widget page, {bool first = false, bool off = false}) => Expanded(
          child: GestureDetector(
            onTap: off ? null : () => _open(page),
            child: Opacity(
              opacity: off ? 0.35 : 1,
              child: Column(children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: first ? Colors.white : const Color(0x17FFFFFF),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: first ? Colors.white : const Color(0x1FFFFFFF)),
                ),
                child: Icon(i, size: 22, color: first ? tpBrand : Colors.white),
              ),
              const SizedBox(height: 8),
              Text(l, style: tpText(size: 12, w: FontWeight.w700)),
            ]),
            ),
          ),
        );
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 4),
      child: Row(children: [
        a(WpI.plus, l10n.wpTopUp, WpTopupPage(c: c), first: true),
        a(WpI.send, l10n.wpTransferVerb, WpSendPage(c: c), off: empty),
        a(WpI.wd, l10n.wpWithdrawVerb, WpWithdrawPage(c: c), off: empty),
        a(WpI.grid, l10n.wpMore, WpMorePage(c: c)),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// H1 — Historique
// ═══════════════════════════════════════════════════════════════
class WpHistoryPage extends StatefulWidget {
  final WpCtx c;
  final List<WpOp>? ops;
  const WpHistoryPage({Key? key, required this.c, this.ops}) : super(key: key);
  @override
  State<WpHistoryPage> createState() => _WpHistoryPageState();
}

class _WpHistoryPageState extends State<WpHistoryPage> {
  List<WpOp> _ops = [];
  bool _loading = true;
  String _sort = 'new'; // new · old · amtDesc · amtAsc · in · out
  String _q = '';
  final _search = TextEditingController();
  static const int perPage = wpPerPage;
  int _page = 1;
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    _search.dispose();
    super.dispose();
  }

  void _go(int p) {
    setState(() => _page = p);
    if (_scroll.hasClients) {
      _scroll.animateTo(0, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
    }
  }

  List<Widget> _pager(int pg, int pages, int total) => wpPager(pg, pages, total, _go);

  static List<List<String>> get _sorts => [
    ['new', l10n.wpSortNewest],
    ['old', l10n.wpSortOldest],
    ['amtDesc', l10n.wpSortAmountDesc],
    ['amtAsc', l10n.wpSortAmountAsc],
    ['in', l10n.wpSortCredits],
    ['out', l10n.wpSortDebits],
    ['top', l10n.wpSortTopups],
    ['gain', l10n.wpSortGains],
    ['resale', l10n.wpSortResale],
  ];

  String get _sortLabel => _sorts.firstWhere((e) => e[0] == _sort, orElse: () => _sorts.first)[1];

  Future<void> _pickSort() async {
    final r = await showTpSheet<String>(context, builder: (ctx) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        TpTitle(l10n.wpSortBy, size: 18),
        const SizedBox(height: 8),
        for (final e in _sorts)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => Navigator.pop(ctx, e[0]),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 13),
              child: Row(children: [
                Expanded(child: Text(e[1], style: tpText(size: 15, w: _sort == e[0] ? FontWeight.w800 : FontWeight.w500))),
                Icon(_sort == e[0] ? Icons.radio_button_checked : Icons.radio_button_off,
                    color: _sort == e[0] ? Colors.white : const Color(0x59FFFFFF), size: 20),
              ]),
            ),
          ),
      ]);
    });
    if (r != null && mounted) {
      setState(() {
        _sort = r;
        _page = 1;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.ops != null) {
      _ops = widget.ops!;
      _loading = false;
    }
    _load();
  }

  Future<void> _load() async {
    final o = await wpLoadOps(widget.c.token);
    if (mounted) {
      setState(() {
        _ops = o;
        _loading = false;
      });
    }
  }

  String _plain(String v) {
    const from = 'àâäáãçéèêëíìîïñóòôöõúùûüÿ', to = 'aaaaaceeeeiiiinooooouuuuy';
    final b = StringBuffer();
    for (final ch in v.toLowerCase().split('')) {
      final i = from.indexOf(ch);
      b.write(i >= 0 ? to[i] : ch);
    }
    return b.toString();
  }

  /// Recherche : libellé, détail, numéro (compte / bénéficiaire), référence
  bool _isResale(WpOp o) {
    final l = _plain('${o.title} ${o.raw['description'] ?? ''}');
    return l.contains('revente') || l.contains('ticketplace') || o.k == 'resale';
  }

  /// Options de « Trier par » qui limitent aussi la liste
  bool _inSort(WpOp o) {
    switch (_sort) {
      case 'top': // recharges (carte, agence…)
        return o.k == 'top';
      case 'gain': // gains de revente (+)
        return _isResale(o) && o.a > 0;
      case 'resale': // achats de billets en revente (−)
        return _isResale(o) && o.a < 0;
      default:
        return true;
    }
  }

  bool _match(WpOp o) {
    if (!_inSort(o)) return false;
    final q = _plain(_q.trim());
    if (q.isEmpty) return true;
    final hay = _plain([
      o.title,
      o.sub,
      o.kindLabel,
      o.ref,
      '${o.raw['accountNumber'] ?? ''}',
      '${o.raw['beneficiaryName'] ?? ''}',
      '${o.raw['note'] ?? ''}',
    ].join(' '));
    final digits = q.replaceAll(RegExp(r'[\s+]'), '');
    return q.split(RegExp(r'\s+')).every(hay.contains) ||
        (RegExp(r'^\d{3,}$').hasMatch(digits) && hay.replaceAll(RegExp(r'[\s+]'), '').contains(digits));
  }

  List<WpOp> _sorted(List<WpOp> l) {
    int byDate(WpOp a, WpOp b) => (b.date ?? DateTime(2000)).compareTo(a.date ?? DateTime(2000));
    switch (_sort) {
      case 'old':
        return l..sort((a, b) => byDate(b, a));
      case 'amtDesc':
        return l..sort((a, b) => b.a.abs().compareTo(a.a.abs()));
      case 'amtAsc':
        return l..sort((a, b) => a.a.abs().compareTo(b.a.abs()));
      case 'in':
        return l..sort((a, b) => a.a > 0 == b.a > 0 ? byDate(a, b) : (a.a > 0 ? -1 : 1));
      case 'out':
        return l..sort((a, b) => a.a < 0 == b.a < 0 ? byDate(a, b) : (a.a < 0 ? -1 : 1));
      default:
        return l..sort(byDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Totaux sur toutes les opérations : entrées = tous les « + », sorties = tous les « − »
    // (recharges, reçus, reventes… / transferts, billets, retraits…)
    final inn = _ops.where((o) => o.a > 0).fold<double>(0, (s, o) => s + o.a);
    final out = _ops.where((o) => o.a < 0).fold<double>(0, (s, o) => s + o.a);
    final L = _sorted(_ops.where(_match).toList());
    final byDay = !['amtDesc', 'amtAsc', 'in', 'out'].contains(_sort);
    final pages = (L.length / perPage).ceil().clamp(1, 9999);
    final pg = _page.clamp(1, pages);
    final P = L.skip((pg - 1) * perPage).take(perPage).toList();
    final rows = <Widget>[];
    String day = '';
    for (final o in P) {
      if (byDay && o.dayLabel != day) {
        day = o.dayLabel;
        rows.add(Padding(padding: const EdgeInsets.only(top: 18), child: TpLab(day.toUpperCase())));
      }
      rows.add(WpOpRow(o, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => WpOpPage(c: widget.c, o: o)))));
    }

    Widget kv(String k, String v, Color c) => Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0x0DFFFFFF), borderRadius: BorderRadius.circular(12)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(k, style: tpText(size: 9.5, w: FontWeight.w800, color: tpFaint).copyWith(letterSpacing: 0.8)),
              const SizedBox(height: 5),
              Text(v,
                  style: tpText(size: 15, w: FontWeight.w800, color: c)
                      .copyWith(decoration: TextDecoration.underline, decorationColor: c)),
            ]),
          ),
        );

    return TpScaffold(
      body: RefreshIndicator(
        color: tpBrand,
        onRefresh: _load,
        child: ListView(controller: _scroll, physics: const AlwaysScrollableScrollPhysics(), padding: const EdgeInsets.only(bottom: 50), children: [
          const TpHeader(),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              TpTitle(l10n.wpHistory),
              const SizedBox(height: 14),
              Row(children: [
                kv(l10n.wpTotalInCaps, inn == 0 ? '+ 0,00 MAD' : wpSigned(inn), tpGold),
                const SizedBox(width: 8),
                kv(l10n.wpTotalOutCaps, out == 0 ? '− 0,00 MAD' : wpSigned(out), Colors.white),
              ]),
            ]),
          ),
          // Recherche + Trier par
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
            child: Row(children: [
              Expanded(
                child: Container(
                  height: 44,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: const Color(0x14FFFFFF),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0x1FFFFFFF)),
                  ),
                  child: Row(children: [
                    const Icon(Icons.search_rounded, color: Color(0x99FFFFFF), size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _search,
                        onChanged: (v) => setState(() {
                          _q = v;
                          _page = 1;
                        }),
                        cursorColor: Colors.white,
                        style: tpText(size: 14, w: FontWeight.w600),
                        textInputAction: TextInputAction.search,
                        decoration: InputDecoration(
                          isDense: true,
                          border: InputBorder.none,
                          hintText: l10n.wpSearchOps,
                          hintStyle: tpText(size: 13.5, color: const Color(0x73FFFFFF)),
                        ),
                      ),
                    ),
                    if (_q.isNotEmpty)
                      GestureDetector(
                        onTap: () => setState(() {
                          _search.clear();
                          _q = '';
                          _page = 1;
                        }),
                        child: const Icon(Icons.close_rounded, color: Color(0x99FFFFFF), size: 18),
                      ),
                  ]),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: _pickSort,
                child: Container(
                  height: 44,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: const Color(0x14FFFFFF),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0x1FFFFFFF)),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.swap_vert_rounded, color: Colors.white, size: 19),
                    const SizedBox(width: 4),
                    Text(l10n.wpSortBy, style: tpText(size: 13, w: FontWeight.w700)),
                  ]),
                ),
              ),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
            child: Text(_sortLabel, style: tpText(size: 12, color: tpMuted)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              if (_loading)
                const Padding(padding: EdgeInsets.all(30), child: Center(child: CircularProgressIndicator(color: Colors.white)))
              else if (L.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 30),
                  child: Center(
                    child: Column(children: [
                      const WpTile(WpI.hist, size: 56),
                      const SizedBox(height: 10),
                      Text(l10n.wpNoOperation, style: tpText(size: 16, w: FontWeight.w800)),
                      const SizedBox(height: 4),
                      Text(_q.trim().isNotEmpty ? l10n.wpNoOpMatch : l10n.wpNoOpOfType,
                          textAlign: TextAlign.center, style: tpText(size: 13.5, color: tpMuted)),
                    ]),
                  ),
                ),
              ...rows,
              if (pages > 1) ..._pager(pg, pages, L.length),
            ]),
          ),
        ]),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// H2 — Détail d'une opération
// ═══════════════════════════════════════════════════════════════
class WpOpPage extends StatelessWidget {
  final WpCtx c;
  final WpOp o;
  const WpOpPage({Key? key, required this.c, required this.o}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dateStr = o.date == null ? '' : '${o.dayLabel} · ${o.hour}';
    final lines = [
      TpKv(l10n.wpLabel, o.title),
      TpKv(l10n.wpDetail, o.sub),
      if (dateStr.isNotEmpty) TpKv(l10n.wpDate, dateStr),
      if (o.ref.isNotEmpty) TpKv(l10n.wpReference, o.ref),
    ];
    return TpScaffold(
      body: ListView(children: [
        TpHeader(title: l10n.wpDetail),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 6, 20, 20),
          child: Column(children: [
            WpTile(o.icon, size: 52),
            const SizedBox(height: 10),
            Text(o.kindLabel, style: tpText(size: 13, color: tpMuted)),
            const SizedBox(height: 10),
            Text(wpSigned(o.a), style: tpTitleText(size: 30, color: o.a > 0 ? tpGold : Colors.white)),
            const SizedBox(height: 8),
            Text(o.status ?? l10n.wpCompleted, style: tpText(size: 12, w: FontWeight.w700, color: o.status != null ? tpGold : Colors.white)),
            if (o.k == 'out' && o.status == l10n.wpPending) _timeline(),
            const SizedBox(height: 16),
            TpRecap(rows: lines),
            if (o.k == 'resale' || o.k == 'tix')
              WpNote(
                  WpI.ticket,
                  o.k == 'resale'
                      ? l10n.wpResaleNoteX(tpSellFeeLabel)
                      : l10n.wpTicketsNote),
          ]),
        ),
      ]),
    );
  }

  Widget _timeline() {
    Widget step(String t, String s, bool on, bool last) => Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Column(children: [
            Container(
              width: 14,
              height: 14,
              margin: const EdgeInsets.only(top: 2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: on ? Colors.white : tpBg2,
                border: Border.all(color: on ? Colors.white : const Color(0x59FFFFFF), width: 2),
              ),
            ),
            if (!last) Container(width: 2, height: 34, color: const Color(0x26FFFFFF)),
          ]),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(t, style: tpText(size: 13.5, w: FontWeight.w700)),
              Text(s, style: tpText(size: 12, color: tpMuted)),
            ]),
          ),
        ]);
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Column(children: [
        step(l10n.wpTransferInitiated, o.date == null ? '' : '${o.dayLabel} · ${o.hour}', true, false),
        step(l10n.wpBankProcessing, l10n.wpPending, true, false),
        step(l10n.wpReceivedOnAccount, l10n.wpDependsOnYourBank, false, true),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// S0 — Tous les services
// ═══════════════════════════════════════════════════════════════
class WpMorePage extends StatefulWidget {
  final WpCtx c;
  const WpMorePage({Key? key, required this.c}) : super(key: key);
  @override
  State<WpMorePage> createState() => _WpMorePageState();
}

class _WpMorePageState extends State<WpMorePage> {
  bool _grid = true;
  String _toast = '';

  @override
  Widget build(BuildContext context) {
    final c = widget.c;
    void go(Widget p) => Navigator.push(context, MaterialPageRoute(builder: (_) => p));
    final empty = c.balance <= 0; // solde à 0 : Transférer / Retirer grisés
    final groups = <String, List<List<Object?>>>{
      'ARGENT': [
        [WpI.plus, l10n.wpTopUp, l10n.wpCardTransferCash, () => go(WpTopupPage(c: c))],
        [WpI.send, l10n.wpTransferVerb, l10n.wpToNumberOrRib, empty ? null : () => go(WpSendPage(c: c))],
        [WpI.wd, l10n.wpWithdrawVerb, l10n.wpToBankOrAgent, empty ? null : () => go(WpWithdrawPage(c: c))],
        [WpI.dlIn, l10n.wpReceive, l10n.wpByPhoneOrRib, () => go(WpReceivePage(c: c))],
      ],
      'MON COMPTE': [
        [WpI.hist, l10n.wpHistory, l10n.wpAllYourOps, () => go(WpHistoryPage(c: c))],
        [WpI.gear, l10n.wpMyAccount, l10n.wpLevelPinInfo, () => go(WpManagePage(c: c))],
      ],
    };
    final soon = [
      [WpI.phone, l10n.wpMobileTopup],
      [WpI.bill, l10n.wpPayBill],
      [WpI.shop, l10n.wpPayMerchant],
      [WpI.gift, l10n.wpGiftCards],
    ];

    Widget gridBtn(IconData i, String l, VoidCallback? onTap, {bool dim = false}) => GestureDetector(
          onTap: onTap,
          child: Column(children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: dim ? const Color(0x0AFFFFFF) : const Color(0x17FFFFFF),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0x1FFFFFFF)),
              ),
              child: Icon(i, size: 22, color: dim ? tpFaint : Colors.white),
            ),
            const SizedBox(height: 8),
            Text(l, textAlign: TextAlign.center, style: tpText(size: 11.5, w: FontWeight.w700, color: dim ? tpFaint : Colors.white, h: 1.25)),
          ]),
        );

    Widget gridOf(List<Widget> items) => GridView.count(
          crossAxisCount: 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 18,
          crossAxisSpacing: 6,
          childAspectRatio: 0.72,
          children: items,
        );

    final all = groups.values.expand((e) => e).toList();
    return TpScaffold(
      body: ListView(padding: const EdgeInsets.only(bottom: 40), children: [
        TpHeader(
          title: l10n.wpAllServices,
          trailing: Row(children: [
            IconButton(
              onPressed: () => setState(() => _grid = true),
              icon: Icon(WpI.grid, size: 19, color: _grid ? Colors.white : const Color(0x66FFFFFF)),
            ),
            IconButton(
              onPressed: () => setState(() => _grid = false),
              icon: Icon(Icons.format_list_bulleted_rounded, size: 20, color: !_grid ? Colors.white : const Color(0x66FFFFFF)),
            ),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (_grid) ...[
              const SizedBox(height: 14),
              const TpLab('DISPONIBLES'),
              const SizedBox(height: 12),
              gridOf([for (final s in all) gridBtn(s[0] as IconData, s[1] as String, s[3] as VoidCallback?, dim: s[3] == null)]),
            ] else
              for (final g in groups.entries) ...[
                Padding(padding: const EdgeInsets.only(top: 18), child: TpLab(g.key)),
                for (final s in g.value)
                  IgnorePointer(
                    ignoring: s[3] == null,
                    child: Opacity(
                      opacity: s[3] == null ? 0.35 : 1,
                      child: WpRow(
                        leading: Icon(s[0] as IconData, size: 22, color: Colors.white),
                        title: s[0] == WpI.dlIn ? l10n.wpReceivePayment : s[0] == WpI.gear ? l10n.wpAccountManagement : s[1] as String,
                        sub: s[2] as String,
                        onTap: (s[3] as VoidCallback?) ?? () {},
                      ),
                    ),
                  ),
              ],
            const SizedBox(height: 24),
            TpLab(l10n.wpSoonCaps),
            const SizedBox(height: 12),
            gridOf([
              for (final s in soon)
                gridBtn(s[0] as IconData, s[1] as String,
                    () => setState(() => _toast = l10n.wpSoonAvailable('${s[1]}')),
                    dim: true),
            ]),
            if (_toast.isNotEmpty) TpToast(_toast),
          ]),
        ),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// S2 — Recevoir un paiement
// ═══════════════════════════════════════════════════════════════
class WpReceivePage extends StatefulWidget {
  final WpCtx c;
  const WpReceivePage({Key? key, required this.c}) : super(key: key);
  @override
  State<WpReceivePage> createState() => _WpReceivePageState();
}

class _WpReceivePageState extends State<WpReceivePage> {
  bool _rib = false;
  String _ribValue = '';

  @override
  void initState() {
    super.initState();
    _ribValue = widget.c.rib;
    WpApi.rib(widget.c.token).then((r) {
      if (mounted && r.ok && (r.map['rib'] ?? '').toString().isNotEmpty) setState(() => _ribValue = r.map['rib'].toString());
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.c;
    Widget tab(String l, bool on, VoidCallback t) => Expanded(
          child: GestureDetector(
            onTap: t,
            child: Container(
              decoration: BoxDecoration(color: on ? const Color(0x1FFFFFFF) : Colors.transparent, borderRadius: BorderRadius.circular(8)),
              alignment: Alignment.center,
              child: Text(l, style: tpText(size: 14, w: on ? FontWeight.w700 : FontWeight.w500, color: on ? Colors.white : const Color(0x99FFFFFF))),
            ),
          ),
        );
    return TpScaffold(
      body: ListView(children: [
        TpHeader(title: l10n.wpReceivePayment),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l10n.wpReceiveText,
                style: tpText(size: 13, color: const Color(0xCCFFFFFF), h: 1.45)),
            Container(
              margin: const EdgeInsets.only(top: 16),
              height: 40,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: const Color(0x0DFFFFFF),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0x1AFFFFFF)),
              ),
              child: Row(children: [
                tab(l10n.wpMyNumber, !_rib, () => setState(() => _rib = false)),
                tab(l10n.wpMyRib, _rib, () => setState(() => _rib = true)),
              ]),
            ),
            if (!_rib) ...[
              WpCopyCard(
                label: l10n.wpMyWalletNumberCaps,
                value: wpPrettyPhone(c.phone),
                size: 19,
                sub: '${c.fullName.isNotEmpty ? '${c.fullName} · ' : ''}Wydad Pay',
                onCopy: () => wpCopy(context, c.phone, l10n.wpNumberCopied),
                onShare: () => Share.share(l10n.wpSendMeMoney('${wpPrettyPhone(c.phone)}')),
              ),
              WpNote(WpI.phone, l10n.wpReceivePhoneNote),
            ] else ...[
              WpRibCard(c: c, rib: _ribValue),
              WpNote(WpI.bank, l10n.wpReceiveRibNote),
            ],
            WpNote(WpI.bolt, l10n.wpNotifiedMoneyArrives),
          ]),
        ),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// Pagination (.pager) — même style que les offres Ticketplace
// ═══════════════════════════════════════════════════════════════
const int wpPerPage = 7;

List<Widget> wpPager(int pg, int pages, int total, void Function(int) go,
    {int perPage = wpPerPage, String Function(String from, String to, String total)? range}) {
  final nums = <Object>[];
  for (var k = 1; k <= pages; k++) {
    if (k == 1 || k == pages || (k - pg).abs() <= 1) {
      nums.add(k);
    } else if (nums.isEmpty || nums.last != '…') {
      nums.add('…');
    }
  }
  Widget btn(String label, {bool on = false, VoidCallback? onTap}) => GestureDetector(
        onTap: onTap,
        child: Opacity(
          opacity: onTap == null && !on ? 0.3 : 1,
          child: Container(
            constraints: const BoxConstraints(minWidth: 36),
            height: 36,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: on ? Colors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: on ? Colors.white : const Color(0x2EFFFFFF)),
            ),
            alignment: Alignment.center,
            child: Text(label, style: tpText(size: 13.5, w: FontWeight.w700, color: on ? tpBrand : Colors.white)),
          ),
        ),
      );
  return [
    const SizedBox(height: 22),
    Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      btn('‹', onTap: pg > 1 ? () => go(pg - 1) : null),
      for (final k in nums)
        k is int
            ? btn('$k', on: k == pg, onTap: k == pg ? null : () => go(k))
            : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: Text('…', style: tpText(color: tpMuted)),
              ),
      btn('›', onTap: pg < pages ? () => go(pg + 1) : null),
    ]),
    const SizedBox(height: 8),
    Center(
      child: Text((range ?? l10n.wpOpsRange)('${(pg - 1) * perPage + 1}', '${(pg * perPage).clamp(0, total)}', '${total}'),
          style: tpText(size: 12, color: tpMuted)),
    ),
  ];
}
