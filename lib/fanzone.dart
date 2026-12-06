// ═══════════════════════════════════════════════════════════════
// Fan Zone (maquette WAC-Fan-Zone.html · F1)
//   Une bannière par jeu : Homme du match · Quiz du jour · Joueur du mois
//   Activation : GET quizzbackoff.ma/api/public/organisation/5
//     isactifvotehommedumatch · availability (quiz) · isactifvotehommedumois
//   Homme du match → /ratePlayers (match en cours ou dernier match avec vote)
//   Quiz du jour   → /wydadQuiz
// ═══════════════════════════════════════════════════════════════
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'l10n/l10n_global.dart';
import 'ticketplace/tp_ui.dart';
import 'winners_page.dart';

const _kOrgUrl = 'https://quizzbackoff.ma/api/public/organisation/5';
const _kOrgUid = 'dsqqqqqlkkkkljlkwwwwwww';
const _kEventsUrl = 'https://ticketing.ma/api/customer/events?offset=0&limit=30&organization_id=20';
const _kTimeout = Duration(seconds: 13);
const _live = Color(0xFFFF4D5A);

enum _Game { motm, quiz, potm }

class FanZonePage extends StatefulWidget {
  final String? token;
  final String? organizationId;
  const FanZonePage({Key? key, this.token, this.organizationId}) : super(key: key);

  @override
  State<FanZonePage> createState() => _FanZonePageState();
}

class _FanZonePageState extends State<FanZonePage> {
  // Flags organisation (valeurs enregistrées en attendant l'API)
  bool _quizOn = false, _motmOn = false, _potmOn = false;
  bool _loading = true;
  bool _busy = false;

  // Match pour le vote de l'homme du match
  Map<String, dynamic>? _voteEvent;
  bool _voteLive = false;

  @override
  void initState() {
    super.initState();
    _loadPrefs().then((_) => _refresh());
  }

  Future<void> _loadPrefs() async {
    final p = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _quizOn = p.getBool('quizAvailability') ?? false;
      _motmOn = p.getBool('isactifvotehommedumatch') ?? false;
      _potmOn = p.getBool('isactifvotehommedumois') ?? false;
    });
  }

  Future<void> _refresh() async {
    await Future.wait([_fetchFlags(), _fetchVoteEvent()]);
    if (mounted) setState(() => _loading = false);
  }

  /// Relit les flags sur l'API (et les enregistre). Retourne false si l'API ne répond pas.
  Future<bool> _fetchFlags() async {
    try {
      final uri = Uri.parse(_kOrgUrl).replace(queryParameters: {'mobileApp': 'true', 'unique_id': _kOrgUid});
      final r = await http.get(uri).timeout(_kTimeout);
      if (r.statusCode == 200) {
        final j = jsonDecode(r.body);
        if (j is Map && j['success'] == true && j['data'] is Map) {
          final d = j['data'] as Map;
          final p = await SharedPreferences.getInstance();
          // Quiz disponible : champ « availability » de l'organisation (comme l'ancien écran)
          await p.setBool('quizAvailability', d['availability'] == true);
          await p.setBool('isactifvotehommedumatch', d['isactifvotehommedumatch'] == true);
          await p.setBool('isactifvotehommedumois', d['isactifvotehommedumois'] == true);
          if (mounted) {
            setState(() {
              _quizOn = d['availability'] == true;
              _motmOn = d['isactifvotehommedumatch'] == true;
              _potmOn = d['isactifvotehommedumois'] == true;
            });
          }
          return true;
        }
      }
    } catch (_) {}
    return false;
  }

  /// Match en cours avec vote activé, sinon dernier match terminé (3 jours max) pour voir les résultats.
  Future<void> _fetchVoteEvent() async {
    try {
      final hasToken = (widget.token ?? '').isNotEmpty;
      final r = await http.get(Uri.parse(_kEventsUrl), headers: {
        'Accept': 'application/json',
        if (hasToken) 'Authorization': 'Bearer ${widget.token}',
      }).timeout(_kTimeout);
      if (r.statusCode != 200) return;
      final j = jsonDecode(r.body);
      if (j is! Map || j['success'] != true || j['data'] is! List) return;
      final now = DateTime.now();
      // Même règle que le bouton « Voter » de la billetterie (events.dart) :
      // match en cours (début → +2 h) avec enable_vote_player = 1
      Map<String, dynamic>? live;
      for (final e in (j['data'] as List).whereType<Map>()) {
        final ev = Map<String, dynamic>.from(e);
        if (ev['enable_vote_player'] != 1 && ev['enable_vote_player'] != true) continue;
        final d = DateTime.tryParse(ev['date']?.toString() ?? '')?.toLocal();
        if (d == null) continue;
        if (now.isAfter(d) && now.isBefore(d.add(const Duration(hours: 2)))) {
          live = ev;
          break;
        }
      }
      if (mounted) {
        setState(() {
          _voteEvent = live;
          _voteLive = live != null;
        });
      }
    } catch (_) {}
  }

  // ─── Clic sur une bannière : on revérifie la disponibilité ───
  Future<void> _onGame(_Game g) async {
    if (_busy) return;
    setState(() => _busy = true);
    final flagsOk = await _fetchFlags();
    if (g == _Game.motm) await _fetchVoteEvent();
    if (!mounted) return;
    setState(() => _busy = false);

    switch (g) {
      case _Game.quiz:
        // Connexion requise, puis disponibilité revérifiée sur l'API (availability == true)
        if ((widget.token ?? '').isEmpty) {
          Navigator.pushNamed(context, '/login');
          return;
        }
        // API injoignable ou quiz indisponible → « Bientôt disponible »
        if (!flagsOk || !_quizOn) return _unavailable(l10n.fzQuizTitle);
        final p = await SharedPreferences.getInstance();
        if (!mounted) return;
        Navigator.pushNamed(context, '/wydadQuiz', arguments: {
          'token': widget.token,
          'organizationId': widget.organizationId,
          'userName': p.getString('user_name') ?? l10n.mnPlayer,
        });
        break;
      case _Game.motm:
        // Identique au bouton « Voter » de la billetterie : connexion requise,
        // match en cours avec vote → écran de vote
        if ((widget.token ?? '').isEmpty) {
          Navigator.pushNamed(context, '/login');
          return;
        }
        final e = _voteEvent;
        if (e == null) return _info(l10n.fzMotmTitle, l10n.fzNoMatchVote);
        Navigator.pushNamed(context, '/ratePlayers', arguments: {
          'token': widget.token,
          'eventId': e['id'].toString(),
          'organizationId': widget.organizationId,
          'eventData': e,
        });
        break;
      case _Game.potm:
        if (!_potmOn) return _unavailable(l10n.fzPotmTitle);
        // Pas encore d'écran de vote du joueur du mois dans l'app
        _info(l10n.fzPotmTitle, l10n.fzPotmSoon);
        break;
    }
  }

  void _unavailable(String game) => _info(l10n.comingSoon, l10n.fzUnavailable(game));

  void _info(String title, String text) {
    showTpSheet<void>(context, builder: (ctx) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        TpTitle(title, size: 18),
        const SizedBox(height: 8),
        Text(text, style: tpText(size: 14, color: tpMuted, h: 1.5)),
        const SizedBox(height: 18),
        TpCta(label: l10n.ok, onTap: () => Navigator.pop(ctx)),
      ]);
    });
  }

  String get _month {
    try {
      return DateFormat.MMMM(l10n.localeName).format(DateTime.now()).toUpperCase();
    } catch (_) {
      return DateFormat('MM/yyyy').format(DateTime.now());
    }
  }

  // ═══════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    final ev = _voteEvent;
    final evName = ev?['name']?.toString() ?? '';
    return TpScaffold(
      body: RefreshIndicator(
        color: tpBrand,
        onRefresh: _refresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 90), // 30 + 60 px
          children: [
            // En-tête : ‹ · blason · Fan Zone
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 10, 16, 4),
              child: Row(children: [
                IconButton(
                  onPressed: () => Navigator.maybePop(context),
                  icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
                ),
                Image.asset('assets/fz_blason_wac.png', width: 26, height: 32, fit: BoxFit.contain),
                const SizedBox(width: 10),
                Expanded(child: Text('Fan Zone', style: tpTitleText(size: 22))),
                if (_loading || _busy)
                  const SizedBox(
                      width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: Text(l10n.fzSubtitle, style: tpText(size: 13, color: tpMuted)),
                ),
                _FzBanner(
                  image: 'assets/fz_homme_du_match.jpg',
                  badge: _voteLive ? l10n.fzLive : l10n.fzMotmBadge,
                  live: _voteLive,
                  meta: _voteLive ? l10n.fzVoteOpen : '',
                  title: l10n.fzMotmTitle,
                  sub: evName.isNotEmpty ? evName : l10n.fzMotmSub,
                  cta: _voteLive ? l10n.fzVoteNow : l10n.fzVote,
                  on: true,
                  onTap: () => _onGame(_Game.motm),
                ),
                _FzBanner(
                  image: 'assets/fz_quiz_du_jour.jpg',
                  badge: l10n.fzQuizBadge,
                  gold: true,
                  title: l10n.fzQuizTitle,
                  sub: l10n.fzQuizSub,
                  cta: _quizOn ? l10n.fzPlay : l10n.comingSoon,
                  on: _quizOn,
                  onTap: () => _onGame(_Game.quiz),
                ),
                _FzBanner(
                  image: 'assets/fz_joueur_du_mois.jpg',
                  badge: l10n.fzPotmBadge(_month),
                  title: l10n.fzPotmTitle,
                  sub: l10n.fzPotmSub,
                  cta: _potmOn ? l10n.fzVote : l10n.comingSoon,
                  on: _potmOn,
                  onTap: () => _onGame(_Game.potm),
                ),
                // Chants des Winners 2005 (même bannière que sur l'accueil)
                GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WinnersPage())),
                  child: Container(
                    margin: const EdgeInsets.only(top: 14),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: AspectRatio(
                        aspectRatio: 2172 / 724,
                        child: Image.asset('assets/banniereWinners.jpg', fit: BoxFit.cover, semanticLabel: l10n.wnBanner),
                      ),
                    ),
                  ),
                ),
                // D'autres jeux arrivent
                Container(
                  margin: const EdgeInsets.only(top: 14),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white.withOpacity(0.22), width: 1.5),
                  ),
                  child: Row(children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.08), borderRadius: BorderRadius.circular(11)),
                      child: const Icon(Icons.add_rounded, color: Colors.white, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(l10n.fzMoreTitle, style: tpText(size: 14.5, w: FontWeight.w700)),
                        const SizedBox(height: 3),
                        Text(l10n.fzMoreSub, style: tpText(size: 12.5, color: tpMuted, h: 1.4)),
                      ]),
                    ),
                  ]),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Bannière de jeu (.fzb) : image + dégradé rouge à gauche ───
class _FzBanner extends StatelessWidget {
  final String image, badge, title, sub, cta;
  final String meta;
  final bool live, gold, on;
  final VoidCallback onTap;
  const _FzBanner({
    required this.image,
    required this.badge,
    required this.title,
    required this.sub,
    required this.cta,
    required this.on,
    required this.onTap,
    this.meta = '',
    this.live = false,
    this.gold = false,
  });

  @override
  Widget build(BuildContext context) {
    final badgeBg = live ? _live : gold ? tpGold.withOpacity(0.2) : Colors.white.withOpacity(0.16);
    final badgeFg = gold && !live ? tpGold : Colors.white;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 172,
        margin: const EdgeInsets.only(top: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withOpacity(0.12)),
          boxShadow: const [BoxShadow(color: Color(0x66000000), blurRadius: 34, offset: Offset(0, 16))],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(17),
          child: Stack(fit: StackFit.expand, children: [
            Image.asset(image, fit: BoxFit.cover,
                color: on ? null : Colors.black.withOpacity(0.35), colorBlendMode: on ? null : BlendMode.darken),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xF0120104), Color(0xC74A0710), Color(0x1F4A0710)],
                  stops: [0, 0.48, 1],
                ),
              ),
            ),
            // Badge + méta
            Positioned(
              left: 16,
              right: 16,
              top: 14,
              child: Row(children: [
                Container(
                  height: 24,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(color: badgeBg, borderRadius: BorderRadius.circular(6)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    if (live) ...[
                      Container(
                          width: 6, height: 6, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
                      const SizedBox(width: 6),
                    ],
                    Text(badge,
                        style: tpText(size: 10.5, w: FontWeight.w800, color: badgeFg).copyWith(letterSpacing: 0.6)),
                  ]),
                ),
                const Spacer(),
                if (meta.isNotEmpty)
                  Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.schedule_rounded, size: 13, color: Color(0xE0FFFFFF)),
                    const SizedBox(width: 5),
                    Text(meta, style: tpText(size: 11.5, w: FontWeight.w600, color: const Color(0xE0FFFFFF))),
                  ]),
              ]),
            ),
            // Titre, phrase, bouton
            Positioned(
              left: 16,
              bottom: 14,
              right: 0,
              child: FractionallySizedBox(
                alignment: AlignmentDirectional.centerStart,
                widthFactor: 0.62,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                  Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: tpTitleText(size: 20)),
                  const SizedBox(height: 4),
                  Text(sub,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: tpText(size: 12.5, color: const Color(0xD9FFFFFF), h: 1.3)),
                  const SizedBox(height: 10),
                  Container(
                    height: 34,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: on ? Colors.white : Colors.white.withOpacity(0.16),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Text(cta,
                          style: tpText(size: 13, w: FontWeight.w800, color: on ? tpBrand : Colors.white)),
                      if (on) ...[
                        const SizedBox(width: 4),
                        const Icon(Icons.chevron_right_rounded, size: 17, color: tpBrand),
                      ],
                    ]),
                  ),
                ]),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
