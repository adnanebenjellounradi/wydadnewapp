import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'l10n/app_localizations.dart';
import 'ticketplace/tp_ui.dart';

class PlayerRatingPage extends StatefulWidget {
  final String? token;
  final String? eventId;
  final String? organizationId;
  final Map<String, dynamic>? eventData;

  const PlayerRatingPage({
    Key? key,
    this.token,
    this.eventId,
    this.organizationId,
    this.eventData,
  }) : super(key: key);

  @override
  _PlayerRatingPageState createState() => _PlayerRatingPageState();
}

class _PlayerRatingPageState extends State<PlayerRatingPage> with TickerProviderStateMixin {
  List<dynamic> players = [];
  List<dynamic> substitutions = [];
  bool isLoading = true;
  String? votedPlayerId;
  bool hasVoteBeenSubmitted = false;
  Map<String, dynamic> playerPositions = {};
  Map<String, dynamic>? eventDetails;
  bool isEventFinished = false;
  Map<String, dynamic>? manOfTheMatch;

  final String baseUrl = 'https://ticketing.ma/api';

  late AnimationController _fabAnimationController;
  late AnimationController _headerAnimationController;
  late Animation<double> _fabAnimation;
  late Animation<Offset> _headerSlideAnimation;

  final Color primaryRed = const Color(0xFFE41E26);
  final Color darkRed = const Color(0xFFB71C1C);
  final Color pitchGreen = const Color(0xFF1B4D3E);
  final Color pitchLightGreen = const Color(0xFF2E7D5E);

  final Color goldColor = const Color(0xFFFFD700);
  final Color silverColor = const Color(0xFFC0C0C0);
  final Color bronzeColor = const Color(0xFFCD7F32);

  @override
  void initState() {
    super.initState();
    _initializeAnimations();

  }
 @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Appeler _loadEventData() ici après que les dépendances sont chargées
    // Utiliser Future.microtask pour éviter les problèmes avec le build
    Future.microtask(() {
      if (mounted) {
        _loadEventData();
      }
    });
  }
  Future<void> _loadEventData() async {
    setState(() => isLoading = true);
    final l10n = AppLocalizations.of(context)!;

    try {
      if (widget.eventId != null) {
        await _fetchEventDetails();
        await _fetchEventPlayers();

        _checkIfEventFinished();

        if (!isEventFinished) {
          await _checkIfVoteSubmitted();
          if (!hasVoteBeenSubmitted) {
            await _loadVotedPlayer();
          }
        } else {
          _findManOfTheMatch();
        }

        _fabAnimationController.forward();
      }
    } catch (e) {
      _showSnackBar("${l10n.errorLoadingData}: $e", isError: true);
    } finally {
      setState(() => isLoading = false);
    }
  }

  void _checkIfEventFinished() {
    final l10n = AppLocalizations.of(context)!;
    if (eventDetails == null) {
      setState(() {
        isEventFinished = false;
      });
      return;
    }

    bool isFinishedByTime = false;

    if (eventDetails!.containsKey('date') && eventDetails!['date'] != null) {
      try {
        String startTimeStr = eventDetails!['date'];
        DateTime startTime = DateTime.parse(startTimeStr);
        DateTime now = DateTime.now();

        Duration difference = now.difference(startTime);
        int minutesSinceStart = difference.inMinutes;
        isFinishedByTime = minutesSinceStart >= 135;

      } catch (e) {
        print('Error parsing start time: $e');
        isFinishedByTime = false;
      }
    } else {
      print('No start_time found in event details');
    }

    setState(() {
      isEventFinished = isFinishedByTime;
    });

    if (isEventFinished) {
      _findManOfTheMatch();
    }
  }

  void _findManOfTheMatch() {
    if (players.isEmpty) {
      setState(() {
        manOfTheMatch = null;
      });
      return;
    }

    final sorted = List<Map<String, dynamic>>.from(players);
    sorted.sort((a, b) {
      final aVotes = (a["number_of_votes"] as num?)?.toInt() ?? 0;
      final bVotes = (b["number_of_votes"] as num?)?.toInt() ?? 0;
      return bVotes.compareTo(aVotes);
    });

    setState(() {
      manOfTheMatch = sorted.isNotEmpty ? sorted.first : null;
    });
  }

  Future<void> _fetchEventDetails() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final url = '$baseUrl/customer/events/${widget.eventId}';
      final headers = {
        'Content-Type': 'application/json',
        if (widget.token != null) 'Authorization': 'Bearer ${widget.token}',
      };

      final queryParams = <String, String>{};
      if (widget.organizationId != null) {
        queryParams['organization_id'] = widget.organizationId!;
      }

      final uri = Uri.parse(url).replace(queryParameters: queryParams);
      final response = await http.get(uri, headers: headers);

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        if (jsonResponse['success'] == true) {
          setState(() {
            eventDetails = jsonResponse['data'];
          });
        }
      } else {
        throw Exception(l10n.failedToLoadEventDetails);
      }
    } catch (e) {
      print('Error fetching event details: $e');
    }
  }

  Future<void> _fetchEventPlayers() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final url = '$baseUrl/customer/events/${widget.eventId}/players';
      final headers = {
        'Content-Type': 'application/json',
        if (widget.token != null) 'Authorization': 'Bearer ${widget.token}',
      };
      final response = await http.get(Uri.parse(url), headers: headers);

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);

        if (jsonResponse['success'] == true) {
          final List<dynamic> allPlayers = jsonResponse['data'];

          setState(() {
            players = allPlayers.where((p) => p["is_titulaire"] == 1).toList();
            substitutions = allPlayers.where((p) => p["is_titulaire"] == 0).toList();

            _assignPlayersByPosition();
          });
        }
      } else {
        throw Exception(l10n.failedToLoadPlayers);
      }
    } catch (e) {
      print('Error fetching players: $e');
      setState(() {
        players = [];
        substitutions = [];
      });
    }
  }

  Future<void> _submitVote(String playerId) async {
    final l10n = AppLocalizations.of(context)!;
    if (widget.token == null) {
      _showSnackBar(l10n.loginRequiredToVote, isError: true);
      return;
    }

    setState(() => isLoading = true);

    try {
      final url = '$baseUrl/customer/events/player/vote';
      final headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${widget.token}',
      };

      final Map<String, dynamic> bodyData = {
        'event_id': int.parse(widget.eventId!),
        'player_id': int.parse(playerId),
        'rating': 5,
      };

      // ✅ Supprimer le commentaire du body
      // if (comment != null && comment.isNotEmpty) {
      //   bodyData['comment'] = comment;
      // }

      final body = json.encode(bodyData);

      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: body,
      );

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        if (jsonResponse['success'] == true) {
          setState(() {
            votedPlayerId = playerId;
          });

          await _markVoteAsSubmitted();
          await _saveVotedPlayer();
          await _fetchEventPlayers();

          _showSuccessDialog();
        }
      } else {
        throw Exception(l10n.failedToSubmitVote);
      }
    } catch (e) {
      _showSnackBar("${l10n.errorSubmittingVote}: $e", isError: true);
    } finally {
      setState(() => isLoading = false);
    }
  }

  Future<void> _checkIfVoteSubmitted() async {
    if (widget.eventId == null) return;

    final prefs = await SharedPreferences.getInstance();
    final voteSubmitted = prefs.getBool('vote_submitted_${widget.eventId}') ?? false;

    setState(() {
      hasVoteBeenSubmitted = voteSubmitted;
    });
  }

  Future<void> _markVoteAsSubmitted() async {
    if (widget.eventId == null) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('vote_submitted_${widget.eventId}', true);

    setState(() {
      hasVoteBeenSubmitted = true;
    });
  }

  Future<void> _loadVotedPlayer() async {
    if (widget.eventId == null) return;

    final prefs = await SharedPreferences.getInstance();
    final savedVote = prefs.getString('votedPlayerId_${widget.eventId}');

    setState(() {
      votedPlayerId = savedVote;
    });
  }

  Future<void> _saveVotedPlayer() async {
    if (widget.eventId == null) return;

    final prefs = await SharedPreferences.getInstance();
    if (votedPlayerId != null) {
      await prefs.setString('votedPlayerId_${widget.eventId}', votedPlayerId!);
    } else {
      await prefs.remove('votedPlayerId_${widget.eventId}');
    }
  }

  void _assignPlayersByPosition() {
    playerPositions.clear();

    List<Map<String, dynamic>> titulaires = [];
    for (var player in players) {
      if (player["is_titulaire"] == 1) {
        titulaires.add(Map<String, dynamic>.from(player));
      }
    }

    List<Map<String, dynamic>> cbs = [];
    List<Map<String, dynamic>> autres = [];

    for (var player in titulaires) {
      if (player["specific_position"] == "CB") {
        cbs.add(player);
      } else {
        autres.add(player);
      }
    }

    for (int i = 0; i < cbs.length; i++) {
      if (i == 0) {
        _assignPosition(cbs[i], 'CB1', const Offset(0.4, 0.8));
      } else if (i == 1) {
        _assignPosition(cbs[i], 'CB2', const Offset(0.63, 0.8));
      }
    }

    for (var player in autres) {
      String specPos = player["specific_position"] as String;

      switch(specPos) {
        case 'GK':
          _assignPosition(player, 'GK', const Offset(0.5, 1.03));
          break;
        case 'LB':
          _assignPosition(player, 'LB', const Offset(0.15, 0.75));
          break;
        case 'RB':
          _assignPosition(player, 'RB', const Offset(0.87, 0.75));
          break;
        case 'CDM':
          _assignPosition(player, 'CDM', const Offset(0.5, 0.5));
          break;
        case 'LM':
          _assignPosition(player, 'LCM', const Offset(0.25, 0.5));
          break;
        case 'RM':
          _assignPosition(player, 'RCM', const Offset(0.75, 0.5));
          break;
        case 'LW':
          _assignPosition(player, 'LW', const Offset(0.2, 0.2));
          break;
        case 'ST':
          _assignPosition(player, 'ST', const Offset(0.5, 0.2));
          break;
        case 'RW':
          _assignPosition(player, 'RW', const Offset(0.8, 0.2));
          break;
        default:
          print("⚠️ Position not recognized: $specPos for ${player['name']}");
      }
    }
  }

  void _assignPosition(Map<String, dynamic> player, String positionKey, Offset position) {
    playerPositions[positionKey] = {
      'player': player,
      'position': position,
    };
  }

  void _initializeAnimations() {
    _fabAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _headerAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fabAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _fabAnimationController,
        curve: Curves.elasticOut,
      ),
    );

    _headerSlideAnimation = Tween<Offset>(
      begin: const Offset(0, -0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _headerAnimationController,
        curve: Curves.easeOutCubic,
      ),
    );

    _headerAnimationController.forward();
  }

  @override
  void dispose() {
    _fabAnimationController.dispose();
    _headerAnimationController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get topVotedPlayers {
    final sorted = List<Map<String, dynamic>>.from(players);
    sorted.sort((a, b) {
      final aVotes = (a["number_of_votes"] as num?)?.toInt() ?? 0;
      final bVotes = (b["number_of_votes"] as num?)?.toInt() ?? 0;
      return bVotes.compareTo(aVotes);
    });
    return sorted.take(3).toList();
  }

  /// « Achraf Hakimi » → « A. Hakimi »
  String _getShortName(String fullName) {
    final parts = fullName.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.length > 1) return "${parts.first[0]}. ${parts.last}";
    return fullName.trim();
  }
  // ═══════════════════════════════════════════════════════════════
  // UI — charte de l'app : fond rouge sombre (TpScaffold), Inter / Unbounded,
  // boutons blancs, cartes translucides, accents or pour le vote
  // ═══════════════════════════════════════════════════════════════
  static const _gold = tpGold;
  static const _silver = Color(0xFFD9DDE3);
  static const _bronze = Color(0xFFD69A62);

  bool get _canVote => !hasVoteBeenSubmitted && votedPlayerId == null && widget.token != null && !isEventFinished;

  int _votes(Map p) => (p["number_of_votes"] as num?)?.toInt() ?? 0;
  String _name(Map p) => (p['name'] ?? '').toString();

  Map<String, dynamic> _playerById(String id, String name) {
    for (final p in [...players, ...substitutions]) {
      if (p['id'].toString() == id) return Map<String, dynamic>.from(p);
    }
    return {'name': name};
  }

  /// URL de la photo. L'API renvoie parfois une URL S3 signée « emballée » dans une autre :
  ///   https://bucket.s3…amazonaws.com/https%3A/bucket…/player/x.png%3FX-Amz-…?X-Amz-…
  /// → on extrait et décode l'URL intérieure (seule valide).
  String _imageUrl(dynamic raw) {
    var url = (raw ?? '').toString().trim();
    if (url.isEmpty || url == 'null') return '';
    final m = RegExp(r'/(https?)%3A', caseSensitive: false).firstMatch(url);
    if (m != null) {
      var inner = url.substring(m.start + 1);
      final q = inner.indexOf('?');
      if (q >= 0) inner = inner.substring(0, q);
      try {
        inner = Uri.decodeComponent(inner);
      } catch (_) {}
      // « https:/hote » → « https://hote »
      url = inner.replaceFirstMapped(RegExp(r'^(https?):/+'), (g) => '${g[1]}://');
    }
    return url;
  }

  /// Photo du joueur (ou son numéro sur fond rouge)
  Widget _photo(Map p, {double size = 56, double? radius, double numSize = 18}) {
    Widget fallback() => Container(
          color: tpBrand,
          alignment: Alignment.center,
          child: Text(p['number']?.toString() ?? '?', style: tpTitleText(size: numSize)),
        );
    final img = _imageUrl(p['image']);
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius ?? size / 2),
      child: SizedBox(
        width: size,
        height: size,
        child: img.isEmpty
            ? fallback()
            : Image.network(img,
                fit: BoxFit.cover, alignment: Alignment.topCenter, errorBuilder: (_, __, ___) => fallback()),
      ),
    );
  }

  Widget _pill(String text, {Color color = Colors.white}) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0x14FFFFFF),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0x26FFFFFF)),
        ),
        child: Text(text, style: tpText(size: 12.5, w: FontWeight.w700, color: color)),
      );

  Widget _stat(IconData icon, String label, String value) => Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(color: const Color(0x0FFFFFFF), borderRadius: BorderRadius.circular(14)),
        child: Column(children: [
          Icon(icon, size: 18, color: Colors.white70),
          const SizedBox(height: 6),
          Text(value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: tpText(size: 14, w: FontWeight.w800)),
          const SizedBox(height: 2),
          Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: tpText(size: 11, color: tpMuted)),
        ]),
      );

  // ─── Confirmation du vote ───
  Future<void> _voteForPlayer(String playerId, String playerName) async {
    final l10n = AppLocalizations.of(context)!;

    if (widget.token == null) {
      _showSnackBar(l10n.loginRequiredToVote, isError: true);
      return;
    }
    if (hasVoteBeenSubmitted) {
      _showSnackBar(l10n.alreadyVotedForEvent, isError: true);
      return;
    }
    if (votedPlayerId != null) {
      _showSnackBar(l10n.alreadySelectedPlayer, isError: true);
      return;
    }

    final player = _playerById(playerId, playerName);
    final confirm = await showTpSheet<bool>(context, builder: (ctx) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        Center(
          child: Container(
            padding: const EdgeInsets.all(3),
            decoration: const BoxDecoration(shape: BoxShape.circle, color: _gold),
            child: _photo(player, size: 88, numSize: 28),
          ),
        ),
        const SizedBox(height: 14),
        Text(l10n.confirmVote, textAlign: TextAlign.center, style: tpTitleText(size: 20)),
        const SizedBox(height: 6),
        Text(playerName, textAlign: TextAlign.center, style: tpText(size: 15, w: FontWeight.w700)),
        TpInfo(l10n.voteConfirmationMessage),
        const SizedBox(height: 12),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Icon(Icons.warning_amber_rounded, size: 15, color: _gold),
          const SizedBox(width: 6),
          Flexible(
            child: Text(l10n.irreversibleAction, style: tpText(size: 12, w: FontWeight.w600, color: _gold)),
          ),
        ]),
        const SizedBox(height: 20),
        TpCta(label: l10n.confirm, icon: Icons.how_to_vote_rounded, onTap: () => Navigator.pop(ctx, true)),
        TpCta2(label: l10n.cancel, onTap: () => Navigator.pop(ctx, false)),
      ]);
    });

    if (confirm == true) {
      await _submitVote(playerId);
    }
  }

  bool _isPlayerVoted(String playerId) => votedPlayerId == playerId;

  // ─── Merci pour le vote ───
  void _showSuccessDialog() {
    final l10n = AppLocalizations.of(context)!;
    final votedPlayer = _playerById(votedPlayerId ?? '', l10n.unknown);

    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: '',
      barrierColor: Colors.black.withOpacity(0.75),
      transitionDuration: const Duration(milliseconds: 380),
      pageBuilder: (ctx, anim1, anim2) {
        return ScaleTransition(
          scale: Tween<double>(begin: 0.85, end: 1.0).animate(CurvedAnimation(parent: anim1, curve: Curves.easeOutBack)),
          child: FadeTransition(
            opacity: anim1,
            child: Dialog(
              backgroundColor: Colors.transparent,
              insetPadding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF4A0710), Color(0xFF1A0207)],
                  ),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: const Color(0x1FFFFFFF)),
                ),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
                    child: const Icon(Icons.emoji_events_rounded, color: Colors.white, size: 34),
                  ),
                  const SizedBox(height: 18),
                  Text(l10n.thankYouForVote, textAlign: TextAlign.center, style: tpTitleText(size: 20)),
                  const SizedBox(height: 10),
                  Text("${l10n.youVotedFor} ${votedPlayer['name'] ?? ''}",
                      textAlign: TextAlign.center, style: tpText(size: 14, color: const Color(0xCCFFFFFF), h: 1.45)),
                  const SizedBox(height: 22),
                  TpCta(
                    label: l10n.done,
                    onTap: () {
                      Navigator.of(ctx).pop();
                      Navigator.of(context).pop();
                    },
                  ),
                ]),
              ),
            ),
          ),
        );
      },
    );
  }

  void _showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(children: [
          Icon(isError ? Icons.error_outline_rounded : Icons.check_circle_outline_rounded, color: Colors.white),
          const SizedBox(width: 12),
          Expanded(child: Text(message, style: tpText(size: 13.5, w: FontWeight.w600))),
        ]),
        backgroundColor: isError ? const Color(0xFF8E0F1A) : const Color(0xFF2A0409),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: Color(0x26FFFFFF)),
        ),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  /// Messages d'état (connexion, déjà voté, un seul vote…) pour un joueur
  List<Widget> _statusNotes(String playerId) {
    final l10n = AppLocalizations.of(context)!;
    return [
      if (widget.token == null && !isEventFinished) TpInfo(l10n.loginToVote, icon: Icons.lock_outline_rounded),
      if (isEventFinished) TpInfo(l10n.eventFinishedVotesClosed, icon: Icons.emoji_events_outlined),
      if (hasVoteBeenSubmitted && !isEventFinished)
        TpInfo(l10n.alreadyVotedForEventMessage, icon: Icons.check_circle_outline_rounded),
      if (!hasVoteBeenSubmitted && votedPlayerId != null && votedPlayerId != playerId && !isEventFinished)
        TpInfo(l10n.onlyOneVoteAllowed, icon: Icons.warning_amber_rounded),
    ];
  }

  // ─── Fiche joueur ───
  void _showPlayerDetailsModal(Map<String, dynamic> player) {
    final l10n = AppLocalizations.of(context)!;
    final playerId = player["id"].toString();
    final isVoted = _isPlayerVoted(playerId);
    final canVote = _canVote;
    final position = (player['position'] ?? '').toString();

    showTpSheet<void>(context, builder: (ctx) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        Center(
          child: Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(shape: BoxShape.circle, color: isVoted ? _gold : Colors.white),
            child: _photo(player, size: 104, numSize: 32),
          ),
        ),
        const SizedBox(height: 14),
        Text(player['name'] ?? l10n.unknownPlayer, textAlign: TextAlign.center, style: tpTitleText(size: 20)),
        const SizedBox(height: 10),
        Wrap(alignment: WrapAlignment.center, spacing: 8, runSpacing: 8, children: [
          if (position.isNotEmpty) _pill(position),
          _pill("${l10n.number}${player['number'] ?? '?'}"),
          if (isVoted) _pill(l10n.voted, color: _gold),
        ]),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(
              child: _stat(Icons.flag_outlined, l10n.nationality,
                  (player['nationality'] ?? '').toString().isEmpty ? l10n.notAvailable : player['nationality'].toString())),
          const SizedBox(width: 10),
          Expanded(
              child: _stat(Icons.cake_outlined, l10n.age,
                  player['age'] != null ? "${player['age']} ${l10n.yearsOld}" : l10n.notAvailable)),
          const SizedBox(width: 10),
          Expanded(child: _stat(Icons.star_rounded, l10n.votes, '${_votes(player)}')),
        ]),
        ..._statusNotes(playerId),
        const SizedBox(height: 20),
        if (!isEventFinished)
          TpCta(
            label: isVoted ? l10n.votedForPlayer : l10n.vote,
            icon: isVoted ? Icons.check_circle_rounded : Icons.how_to_vote_rounded,
            enabled: canVote || isVoted,
            onTap: canVote
                ? () {
                    Navigator.pop(ctx);
                    _voteForPlayer(playerId, _name(player));
                  }
                : null,
          ),
        TpCta2(label: l10n.close, onTap: () => Navigator.pop(ctx)),
      ]);
    });
  }

  // ─── Aide ───
  void _showInfo() {
    final l10n = AppLocalizations.of(context)!;
    Widget row(IconData icon, String text) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(color: const Color(0x14FFFFFF), borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, size: 18, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 7),
                child: Text(text, style: tpText(size: 13.5, color: const Color(0xD9FFFFFF), h: 1.45)),
              ),
            ),
          ]),
        );
    showTpSheet<void>(context, builder: (ctx) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        Text(l10n.voteManOfTheMatch, style: tpTitleText(size: 18)),
        const SizedBox(height: 16),
        row(Icons.touch_app_outlined, l10n.infoTapPlayer),
        row(Icons.how_to_vote_outlined, l10n.infoVoteFavorite),
        row(Icons.emoji_events_outlined, l10n.infoTopThree),
        row(Icons.check_circle_outline_rounded, l10n.infoSingleVote),
        row(Icons.schedule_rounded, l10n.infoVotingOpen),
        const SizedBox(height: 8),
        TpCta(label: l10n.gotIt, onTap: () => Navigator.pop(ctx)),
      ]);
    });
  }

  // ─── En-tête du match ───
  Widget _matchCard() {
    final l10n = AppLocalizations.of(context)!;
    final raw = eventDetails ?? widget.eventData;
    if (raw == null) return const SizedBox.shrink();
    final e = Map<String, dynamic>.from(raw);
    final name = (e['name'] ?? '').toString();
    final date = e['date'] != null ? tpEventDate(e['date']) : '';
    final img = tpEventImage(e);
    return Container(
      height: 128,
      margin: const EdgeInsets.only(top: 6),
      decoration: BoxDecoration(
        color: tpCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: tpLine),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Stack(fit: StackFit.expand, children: [
          if (img != null)
            Image.network(img,
                fit: BoxFit.cover,
                alignment: const Alignment(0, -0.4),
                errorBuilder: (_, __, ___) => const SizedBox.shrink()),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [Color(0xF5120104), Color(0xB8120104), Color(0x40120104)],
                stops: [0, .55, 1],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Statut : vote ouvert (point rouge) ou homme du match (trophée)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xC7000000),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    if (isEventFinished)
                      const Icon(Icons.emoji_events_rounded, size: 13, color: _gold)
                    else
                      Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFFF4D5A)),
                      ),
                    const SizedBox(width: 7),
                    Text(
                      (isEventFinished ? l10n.manOfTheMatch : l10n.fzVoteOpen).toUpperCase(),
                      style: tpText(size: 10.5, w: FontWeight.w800, color: isEventFinished ? _gold : Colors.white)
                          .copyWith(letterSpacing: 1.1),
                    ),
                  ]),
                ),
                const SizedBox(height: 10),
                Text(name.toUpperCase(), maxLines: 2, overflow: TextOverflow.ellipsis, style: tpTitleText(size: 18)),
                if (date.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(date, style: tpText(size: 12, color: tpMuted)),
                ],
              ],
            ),
          ),
        ]),
      ),
    );
  }

  // ─── Podium (top 3) ───
  Widget _podium() {
    final t = topVotedPlayers;
    Widget slot(int i, Color c, double barH) =>
        Expanded(child: i < t.length ? _podiumPlayer(t[i], i + 1, c, barH) : const SizedBox.shrink());
    return Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
      slot(1, _silver, 62),
      const SizedBox(width: 8),
      slot(0, _gold, 84),
      const SizedBox(width: 8),
      slot(2, _bronze, 50),
    ]);
  }

  Widget _podiumPlayer(Map<String, dynamic> p, int place, Color c, double barH) {
    final l10n = AppLocalizations.of(context)!;
    final big = place == 1;
    return GestureDetector(
      onTap: () => _showPlayerDetailsModal(p),
      child: Column(children: [
        Container(
          padding: const EdgeInsets.all(2.5),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: c,
            boxShadow: [BoxShadow(color: c.withOpacity(0.35), blurRadius: 16)],
          ),
          child: _photo(p, size: big ? 64 : 52, numSize: big ? 20 : 16),
        ),
        const SizedBox(height: 6),
        Text(_getShortName(_name(p)),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: tpText(size: 11.5, w: FontWeight.w700)),
        const SizedBox(height: 6),
        Container(
          height: barH,
          width: double.infinity,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [c.withOpacity(0.32), c.withOpacity(0.06)],
            ),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            border: Border(top: BorderSide(color: c, width: 2)),
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text('$place', style: tpTitleText(size: 19, color: c)),
            Text('${_votes(p)} ${l10n.votes}', style: tpText(size: 10.5, color: Colors.white70)),
          ]),
        ),
      ]),
    );
  }

  // ─── Terrain (titulaires) ───
  Widget _pitch() {
    return AspectRatio(
      aspectRatio: 0.8,
      child: LayoutBuilder(builder: (ctx, c) {
        final w = c.maxWidth, h = c.maxHeight;
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: tpLine),
            boxShadow: const [BoxShadow(color: Color(0x66000000), blurRadius: 24, offset: Offset(0, 10))],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(children: [
              const Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFF6A0C17), Color(0xFF3A050C), Color(0xFF1E0207)],
                    ),
                  ),
                ),
              ),
              Positioned.fill(child: CustomPaint(painter: FootballPitchPainter())),
              for (final d in playerPositions.values) _pitchPlayer(Map<String, dynamic>.from(d), w, h),
            ]),
          ),
        );
      }),
    );
  }

  Widget _pitchPlayer(Map<String, dynamic> data, double w, double h) {
    final p = Map<String, dynamic>.from(data['player']);
    final pos = data['position'] as Offset;
    const tw = 78.0, th = 86.0;
    // Repère d'origine : terrain de 530 px de haut, joueurs placés sur 450 px
    final cx = (pos.dx * w).clamp(tw / 2, w - tw / 2).toDouble();
    final cy = ((pos.dy * 450 + 10) / 530 * h).clamp(th / 2, h - th / 2).toDouble();
    final voted = _isPlayerVoted(p['id'].toString());
    return Positioned(
      left: cx - tw / 2,
      top: cy - th / 2,
      width: tw,
      height: th,
      child: GestureDetector(
        onTap: () => _showPlayerDetailsModal(p),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Stack(clipBehavior: Clip.none, children: [
            Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: voted ? _gold : Colors.white,
                boxShadow: const [BoxShadow(color: Color(0x80000000), blurRadius: 10, offset: Offset(0, 4))],
              ),
              child: _photo(p, size: 48, numSize: 15),
            ),
            Positioned(right: -10, top: -4, child: _voteBadge(_votes(p), voted)),
          ]),
          const SizedBox(height: 5),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(color: const Color(0xD9000000), borderRadius: BorderRadius.circular(6)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Text('${p['number'] ?? ''}',
                  style: tpText(size: 10, w: FontWeight.w800, color: voted ? _gold : const Color(0xFFFF8A93))),
              const SizedBox(width: 4),
              Flexible(
                child: Text(_getShortName(_name(p)),
                    maxLines: 1, overflow: TextOverflow.ellipsis, style: tpText(size: 10, w: FontWeight.w600)),
              ),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _voteBadge(int n, bool voted) => Container(
        height: 20,
        constraints: const BoxConstraints(minWidth: 20),
        padding: const EdgeInsets.symmetric(horizontal: 5),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: voted ? _gold : tpBrand,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white, width: 1.5),
        ),
        child: Text('$n', style: tpText(size: 10, w: FontWeight.w800, color: voted ? const Color(0xFF3A2A00) : Colors.white)),
      );

  // ─── Ligne joueur (remplaçants / classement) ───
  Widget _playerRow(Map<String, dynamic> p, {int? rank}) {
    final l10n = AppLocalizations.of(context)!;
    final id = p['id'].toString();
    final voted = _isPlayerVoted(id);
    final sub = [
      (p['position'] ?? '').toString(),
      "${l10n.number}${p['number'] ?? '?'}",
    ].where((s) => s.trim().isNotEmpty).join(' · ');
    return GestureDetector(
      onTap: () => _showPlayerDetailsModal(p),
      child: Container(
        margin: const EdgeInsets.only(top: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0x0FFFFFFF),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: voted ? _gold : tpLine, width: voted ? 1.5 : 1),
        ),
        child: Row(children: [
          if (rank != null) ...[
            SizedBox(
              width: 24,
              child: Text('$rank',
                  textAlign: TextAlign.center,
                  style: tpTitleText(
                      size: 15,
                      color: rank == 1
                          ? _gold
                          : rank == 2
                              ? _silver
                              : rank == 3
                                  ? _bronze
                                  : tpMuted)),
            ),
            const SizedBox(width: 6),
          ],
          _photo(p, size: 46, numSize: 15),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(_name(p), maxLines: 1, overflow: TextOverflow.ellipsis, style: tpText(size: 14, w: FontWeight.w700)),
              const SizedBox(height: 3),
              Text(sub, maxLines: 1, overflow: TextOverflow.ellipsis, style: tpText(size: 12, color: tpMuted)),
            ]),
          ),
          const SizedBox(width: 8),
          Row(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.star_rounded, size: 15, color: _gold),
            const SizedBox(width: 3),
            Text('${_votes(p)}', style: tpText(size: 13, w: FontWeight.w800)),
          ]),
          if (!isEventFinished) ...[
            const SizedBox(width: 10),
            _miniVoteBtn(id, _name(p), voted),
          ],
        ]),
      ),
    );
  }

  Widget _miniVoteBtn(String id, String name, bool voted) {
    final l10n = AppLocalizations.of(context)!;
    if (voted) {
      return Container(
        height: 32,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: _gold.withOpacity(0.16),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: _gold),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.check_rounded, size: 14, color: _gold),
          const SizedBox(width: 4),
          Text(l10n.voted, style: tpText(size: 12, w: FontWeight.w800, color: _gold)),
        ]),
      );
    }
    // Toujours cliquable : _voteForPlayer explique pourquoi le vote est impossible
    return Opacity(
      opacity: _canVote ? 1 : 0.45,
      child: TpWhiteBtn(label: l10n.vote, height: 32, fontSize: 12, onTap: () => _voteForPlayer(id, name)),
    );
  }

  /// Bandeau d'état en haut de la page (vote en cours)
  List<Widget> _pageNotes() {
    final l10n = AppLocalizations.of(context)!;
    if (hasVoteBeenSubmitted) {
      return [TpInfo(l10n.alreadyVotedMessage, icon: Icons.check_circle_outline_rounded)];
    }
    if (widget.token == null) {
      return [TpInfo(l10n.loginToVoteMessage, icon: Icons.lock_outline_rounded)];
    }
    return [TpInfo(l10n.infoTapPlayer, icon: Icons.touch_app_outlined)];
  }

  // ─── Homme du match (match terminé) ───
  Widget _buildManOfTheMatchCard() {
    final l10n = AppLocalizations.of(context)!;
    final p = manOfTheMatch;

    if (p == null || _votes(p) == 0) {
      return Container(
        margin: const EdgeInsets.only(top: 16),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0x0FFFFFFF),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: tpLine),
        ),
        child: Column(children: [
          Icon(Icons.emoji_events_outlined, size: 48, color: _gold.withOpacity(0.75)),
          const SizedBox(height: 12),
          Text(l10n.manOfTheMatchUnavailable, textAlign: TextAlign.center, style: tpTitleText(size: 17)),
          const SizedBox(height: 8),
          Text(l10n.manOfTheMatchUnavailableMessage,
              textAlign: TextAlign.center, style: tpText(size: 13, color: tpMuted, h: 1.45)),
        ]),
      );
    }

    final position = (p['position'] ?? '').toString();
    return Container(
      margin: const EdgeInsets.only(top: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF6E0C17), Color(0xFF2A0409)],
        ),
        border: Border.all(color: _gold.withOpacity(0.55), width: 1.5),
        boxShadow: [BoxShadow(color: _gold.withOpacity(0.15), blurRadius: 30, offset: const Offset(0, 10))],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(children: [
          Positioned.fill(child: Opacity(opacity: 0.08, child: CustomPaint(painter: StadiumPatternPainter()))),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 22),
            child: Column(children: [
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Icon(Icons.emoji_events_rounded, color: _gold, size: 18),
                const SizedBox(width: 6),
                Text(l10n.manOfTheMatch.toUpperCase(),
                    style: tpText(size: 11.5, w: FontWeight.w800, color: _gold).copyWith(letterSpacing: 1.4)),
              ]),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(colors: [_gold, Color(0xFFB8872E)]),
                  boxShadow: [BoxShadow(color: _gold.withOpacity(0.35), blurRadius: 24)],
                ),
                child: _photo(p, size: 132, numSize: 40),
              ),
              const SizedBox(height: 16),
              Text(_name(p).toUpperCase(), textAlign: TextAlign.center, style: tpTitleText(size: 22)),
              const SizedBox(height: 10),
              Wrap(alignment: WrapAlignment.center, spacing: 8, runSpacing: 8, children: [
                if (position.isNotEmpty) _pill(position),
                _pill("${l10n.number}${p['number'] ?? '?'}"),
              ]),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: _gold.withOpacity(0.14),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: _gold),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.star_rounded, color: _gold, size: 20),
                  const SizedBox(width: 6),
                  Text('${_votes(p)} ${l10n.votes}', style: tpText(size: 16, w: FontWeight.w800)),
                ]),
              ),
              const SizedBox(height: 18),
              Row(children: [
                Expanded(
                    child: _stat(Icons.flag_outlined, l10n.nationality,
                        (p['nationality'] ?? '').toString().isEmpty ? l10n.notAvailable : p['nationality'].toString())),
                const SizedBox(width: 10),
                Expanded(child: _stat(Icons.cake_outlined, l10n.age, '${p['age'] ?? l10n.notAvailable}')),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }

  /// Tous les joueurs, du plus voté au moins voté (match terminé)
  List<Map<String, dynamic>> get _ranking {
    final all = [...players, ...substitutions].map((p) => Map<String, dynamic>.from(p)).toList()
      ..sort((a, b) => _votes(b).compareTo(_votes(a)));
    return all.where((p) => _votes(p) > 0).toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final top = topVotedPlayers;
    final ranking = isEventFinished ? _ranking : const <Map<String, dynamic>>[];

    return TpScaffold(
      body: Column(children: [
        TpHeader(
          title: isEventFinished ? l10n.manOfTheMatch : l10n.voteManOfTheMatch,
          trailing: IconButton(
            onPressed: _showInfo,
            icon: const Icon(Icons.info_outline_rounded, color: Colors.white, size: 22),
          ),
        ),
        Expanded(
          child: isLoading
              ? const Center(child: CircularProgressIndicator(color: Colors.white))
              : RefreshIndicator(
                  color: tpBrand,
                  onRefresh: _loadEventData,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 98), // bas : 48 + 50 px
                    children: [
                      _matchCard(),
                      if (isEventFinished) ...[
                        _buildManOfTheMatchCard(),
                        if (ranking.length > 1) ...[
                          TpSh2(l10n.votes),
                          for (var i = 0; i < ranking.length; i++) _playerRow(ranking[i], rank: i + 1),
                        ],
                      ] else ...[
                        ..._pageNotes(),
                        if (top.any((p) => _votes(p) > 0)) ...[
                          const TpSh2('Top 3'),
                          const SizedBox(height: 14),
                          _podium(),
                        ],
                        TpSh2(l10n.fmLineupCaps),
                        const SizedBox(height: 12),
                        if (playerPositions.isEmpty)
                          TpInfo(l10n.failedToLoadPlayers, icon: Icons.sports_soccer)
                        else
                          _pitch(),
                        if (substitutions.isNotEmpty) ...[
                          TpSh2('${l10n.substitutes} (${substitutions.length})'),
                          for (final s in substitutions) _playerRow(Map<String, dynamic>.from(s)),
                        ],
                      ],
                    ],
                  ),
                ),
        ),
      ]),
    );
  }
}

/// Lignes du terrain (blanches, discrètes)
class FootballPitchPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Bandes de tonte
    final stripe = Paint()..color = Colors.white.withOpacity(0.025);
    const n = 8;
    for (var i = 0; i < n; i += 2) {
      canvas.drawRect(Rect.fromLTWH(0, size.height * i / n, size.width, size.height / n), stripe);
    }

    final paint = Paint()
      ..color = Colors.white.withOpacity(0.22)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    const m = 12.0;
    final w = size.width, h = size.height;
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(m, m, w - 2 * m, h - 2 * m), const Radius.circular(6)), paint);
    canvas.drawLine(Offset(m, h / 2), Offset(w - m, h / 2), paint);
    canvas.drawCircle(Offset(w / 2, h / 2), h * 0.09, paint);
    // Surfaces de réparation et de but
    canvas.drawRect(Rect.fromLTWH(w * 0.22, m, w * 0.56, h * 0.14), paint);
    canvas.drawRect(Rect.fromLTWH(w * 0.36, m, w * 0.28, h * 0.055), paint);
    canvas.drawRect(Rect.fromLTWH(w * 0.22, h - m - h * 0.14, w * 0.56, h * 0.14), paint);
    canvas.drawRect(Rect.fromLTWH(w * 0.36, h - m - h * 0.055, w * 0.28, h * 0.055), paint);
    final dot = Paint()..color = Colors.white.withOpacity(0.3);
    canvas.drawCircle(Offset(w / 2, h / 2), 2.5, dot);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class StadiumPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (int i = 0; i < 5; i++) {
      final path = Path();
      final yOffset = (i * size.height / 4) + size.height / 8;
      path.moveTo(0, yOffset);
      path.quadraticBezierTo(size.width / 2, yOffset + 30, size.width, yOffset);
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
