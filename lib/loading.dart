// Écran de chargement (prototype wac-prototype (4).html, écran d1) :
// image de fond plein écran + vidéo de lancement en boucle (muette) qui apparaît en fondu,
// et un chant tiré au hasard parmi 3 pendant le chargement (arrêté en fondu avant l'accueil).
import 'secure/secure_store.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'pmg_footer.dart';
import 'app_gate.dart';
import 'package:video_player/video_player.dart';
import 'launch_audio.dart';
import 'l10n/l10n_global.dart';
import 'authentification/pf_common.dart' show PfApi;
import 'authentification/profile_pages.dart' show PfSessionEndedPage;

class LoadingPage extends StatefulWidget {
  @override
  _LoadingPageState createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  VideoPlayerController? _video;
  bool _videoReady = false;


  /// false tant que « mise à jour requise » n'est pas vérifiée : écran vide (ni vidéo ni musique)
  bool _gateOk = false;

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    // Mise à jour requise → uniquement l'écran plein écran, rien d'autre
    if (await AppGate.updateRequired()) {
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
          context, MaterialPageRoute(builder: (_) => const AppUpdateRequiredPage()), (_) => false);
      return;
    }
    if (!mounted) return;
    setState(() => _gateOk = true);
    LaunchAudio.start();
    _initVideo();
    _waitThenOpen();
  }

  /// Fin de la vidéo de lancement jouée 2 fois (laisse le temps d'écouter la musique)
  final Completer<void> _twoLoops = Completer<void>();

  /// Attend 2 tours de la vidéo (au moins 3 s ; au plus 20 s ; 3 s si la vidéo ne se charge pas)
  Future<void> _waitThenOpen() async {
    await Future.any([
      Future.wait([
        Future.delayed(const Duration(seconds: 3)),
        _twoLoops.future.timeout(const Duration(seconds: 20), onTimeout: () {}),
      ]),
      _skipped.future, // « Passer » ou balayage
    ]);
    await _openNext();
  }

  /// Passer la vidéo (bouton « Passer » ou balayage de l'écran)
  final Completer<void> _skipped = Completer<void>();
  void _skip() {
    if (!_skipped.isCompleted) _skipped.complete();
  }

  bool _opening = false;

  Future<void> _openNext() async {
    if (_opening) return;
    _opening = true;
    {
      final token = await TokenStore.read() ?? '';

      // P7 — compte ouvert sur un autre téléphone (ou session expirée)
      if (token.isNotEmpty) {
        final r = await PfApi.profile(token);
        if (!mounted) return;
        if (r.code == 401) {
          LaunchAudio.stop();
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const PfSessionEndedPage()));
          return;
        }
      }
      if (!mounted) return;

      // Vidéo arrêtée et libérée AVANT d'ouvrir l'accueil : la libération du lecteur
      // (ExoPlayer) se fait sur le thread principal Android et, si la vidéo tourne
      // encore, elle peut le bloquer plusieurs secondes → « wydad isn't responding »
      // Non connecté → présentation de l'app (D2) : la musique continue jusqu'à sa dernière slide
      if (token.isEmpty) {
        await _stopVideo();
        if (!mounted) return;
        Navigator.pushReplacementNamed(context, '/presentation');
        return;
      }
      // Connecté → accueil : musique et vidéo arrêtées
      await Future.wait([LaunchAudio.stop(), _stopVideo()]);
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/acceuil', arguments: {
        'token': token,
        'organizationId': 20,
      });
    }
  }

  Future<void> _initVideo() async {
    try {
      // Vidéo toujours muette (setVolume(0)) ; mixWithOthers : ne prend pas le focus audio
      final c = VideoPlayerController.asset('assets/wac_launch.mp4',
          videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true));
      _video = c;
      await c.initialize();
      if (!mounted || _video != c) {
        await c.dispose();
        return;
      }
      await c.setVolume(0);
      await c.setLooping(true);
      await c.play();
      if (mounted) setState(() => _videoReady = true);
      // 2 tours de vidéo puis accueil / présentation
      final d = c.value.duration;
      if (d > Duration.zero) {
        Future.delayed(d * 2, () {
          if (!_twoLoops.isCompleted) _twoLoops.complete();
        });
      } else if (!_twoLoops.isCompleted) {
        _twoLoops.complete();
      }
    } catch (e) {
      debugPrint('Vidéo de lancement indisponible : $e');
      if (!_twoLoops.isCompleted) _twoLoops.complete();
    }
  }

  Future<void> _stopVideo() async {
    final c = _video;
    if (c == null) return;
    _video = null;
    if (mounted) setState(() => _videoReady = false);
    try {
      await c.pause();
      await c.dispose();
    } catch (_) {}
  }

  @override
  void dispose() {
    final c = _video;
    _video = null;
    c?.pause().whenComplete(c.dispose);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Vérification « mise à jour requise » en cours : écran vide (fond uni), aucun contenu
    if (!_gateOk) return const Scaffold(backgroundColor: Color(0xFF120104));
    final v = _video;
    return Scaffold(
      backgroundColor: const Color(0xFF120104),
      // Balayer l'écran (dans n'importe quel sens) fait passer la vidéo
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onHorizontalDragEnd: (d) {
          if ((d.primaryVelocity ?? 0).abs() > 200) _skip();
        },
        onVerticalDragEnd: (d) {
          if ((d.primaryVelocity ?? 0).abs() > 200) _skip();
        },
        child: Stack(
        fit: StackFit.expand,
        children: [
          // Image de fond (poster de la vidéo)
          Image.asset('assets/wac_launch_poster.jpg', fit: BoxFit.cover),
          // Vidéo en fondu (.fadein 0,6 s)
          if (v != null && _videoReady)
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOut,
              builder: (_, o, child) => Opacity(opacity: o, child: child),
              child: FittedBox(
                fit: BoxFit.cover,
                clipBehavior: Clip.hardEdge,
                child: SizedBox(
                  width: v.value.size.width,
                  height: v.value.size.height,
                  child: VideoPlayer(v),
                ),
              ),
            ),
          // Pied de page : « Wydad Ticketing by » + logo PMG
          const Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              top: false,
              child: Padding(padding: EdgeInsets.only(bottom: 40), child: Center(child: PmgFooter(large: true))),
            ),
          ),
          // « Passer » : fait passer la vidéo
          Positioned(
            top: 0,
            left: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(left: 20, top: 20),
                child: Material(
                  color: Colors.white.withOpacity(0.16),
                  borderRadius: BorderRadius.circular(20),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: _skip,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Text(l10n.prSkip,
                            style: const TextStyle(
                                fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
                        const SizedBox(width: 4),
                        const Icon(Icons.chevron_right_rounded, size: 18, color: Colors.white),
                      ]),
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Bouton muet (même réglage que la présentation, gardé en cache)
          Positioned(
            top: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(right: 20, top: 20),
                child: ValueListenableBuilder<bool>(
                  valueListenable: LaunchAudio.muted,
                  builder: (_, muted, __) => Material(
                    color: Colors.white.withOpacity(0.16),
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: LaunchAudio.toggleMute,
                      child: SizedBox(
                        width: 40,
                        height: 40,
                        child: Icon(muted ? Icons.volume_off_rounded : Icons.volume_up_rounded,
                            size: 20, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }
}
