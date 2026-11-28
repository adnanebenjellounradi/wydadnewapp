// Écran de chargement (prototype wac-prototype (4).html, écran d1) :
// image de fond plein écran + vidéo de lancement en boucle (muette) qui apparaît en fondu,
// et un chant tiré au hasard parmi 3 pendant le chargement (arrêté en fondu avant l'accueil).
import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:video_player/video_player.dart';
import 'authentification/pf_common.dart' show PfApi;
import 'authentification/profile_pages.dart' show PfSessionEndedPage;

class LoadingPage extends StatefulWidget {
  @override
  _LoadingPageState createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  VideoPlayerController? _video;
  bool _videoReady = false;
  VideoPlayerController? _audio;

  /// Chants joués au lancement (un au hasard à chaque ouverture)
  static const _songs = [
    'assets/hyato.mp3',
    'assets/hkaya.mp3',
    'assets/jamaisndiropause.mp3',
  ];

  @override
  void initState() {
    super.initState();
    _initAudio();
    _initVideo();
    _waitThenOpen();
  }

  /// Fin de la vidéo de lancement jouée 2 fois (laisse le temps d'écouter la musique)
  final Completer<void> _twoLoops = Completer<void>();

  /// Attend 2 tours de la vidéo (au moins 3 s ; au plus 20 s ; 3 s si la vidéo ne se charge pas)
  Future<void> _waitThenOpen() async {
    await Future.wait([
      Future.delayed(const Duration(seconds: 3)),
      _twoLoops.future.timeout(const Duration(seconds: 20), onTimeout: () {}),
    ]);
    await _openNext();
  }

  Future<void> _openNext() async {
    {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token') ?? '';

      // P7 — compte ouvert sur un autre téléphone (ou session expirée)
      if (token.isNotEmpty) {
        final r = await PfApi.profile(token);
        if (!mounted) return;
        if (r.code == 401) {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const PfSessionEndedPage()));
          return;
        }
      }
      if (!mounted) return;

      // Vidéo arrêtée et libérée AVANT d'ouvrir l'accueil : la libération du lecteur
      // (ExoPlayer) se fait sur le thread principal Android et, si la vidéo tourne
      // encore, elle peut le bloquer plusieurs secondes → « wydad isn't responding »
      await Future.wait([_stopAudio(), _stopVideo()]);
      if (!mounted) return;

      // Non connecté → présentation de l'app (D2) ; connecté → accueil
      if (token.isEmpty) {
        Navigator.pushReplacementNamed(context, '/presentation');
        return;
      }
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

  /// Musique de chargement (lecteur audio de video_player, déjà dans l'app)
  Future<void> _initAudio() async {
    try {
      final song = _songs[Random().nextInt(_songs.length)];
      // mixWithOthers : la vidéo (muette) ne coupe pas la musique
      final c = VideoPlayerController.asset(song, videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true));
      _audio = c;
      await c.initialize();
      if (!mounted || _audio != c) {
        await c.dispose();
        return;
      }
      await c.setVolume(1);
      await c.play();
      debugPrint('Musique de chargement : $song en lecture (durée ${c.value.duration.inSeconds}s)');
    } catch (e) {
      debugPrint('Musique de chargement indisponible : $e');
    }
  }

  /// Baisse le son en ~0,5 s puis libère le lecteur
  Future<void> _stopAudio() async {
    final c = _audio;
    if (c == null) return;
    _audio = null;
    try {
      for (var v = 0.8; v > 0; v -= 0.2) {
        await c.setVolume(v);
        await Future.delayed(const Duration(milliseconds: 100));
      }
      await c.pause();
      await c.dispose();
    } catch (_) {}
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
    final a = _audio;
    _audio = null;
    a?.pause().whenComplete(a.dispose);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final v = _video;
    return Scaffold(
      backgroundColor: const Color(0xFF120104),
      body: Stack(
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
        ],
      ),
    );
  }
}
