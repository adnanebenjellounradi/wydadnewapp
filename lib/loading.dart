// Écran de chargement (prototype wac-prototype (4).html, écran d1) :
// image de fond plein écran + vidéo de lancement en boucle (muette) qui apparaît en fondu.
import 'dart:async';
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

  @override
  void initState() {
    super.initState();
    _initVideo();

    Timer(const Duration(seconds: 3), () async {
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
      await _stopVideo();
      if (!mounted) return;

      Navigator.pushReplacementNamed(context, '/acceuil', arguments: {
        'token': token,
        'organizationId': 20,
      });
    });
  }

  Future<void> _initVideo() async {
    try {
      final c = VideoPlayerController.asset('assets/wac_launch.mp4');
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
    } catch (e) {
      debugPrint('Vidéo de lancement indisponible : $e');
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
