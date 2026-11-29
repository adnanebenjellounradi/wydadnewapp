// Musique de lancement partagée entre loading.dart et la présentation :
// démarrée au chargement, elle continue pendant la présentation et s'arrête
// (en fondu) à la dernière slide, ou à l'ouverture de l'accueil.
import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:video_player/video_player.dart';

class LaunchAudio {
  LaunchAudio._();

  /// Chants joués au lancement (un au hasard à chaque ouverture)
  static const songs = [
    'assets/hyato.mp3',
    'assets/hkaya.mp3',
    'assets/jamaisndiropause.mp3',
  ];

  static VideoPlayerController? _c;

  static bool get isPlaying => _c != null;

  /// Démarre un chant au hasard (sans effet s'il joue déjà)
  static Future<void> start() async {
    if (_c != null) return;
    try {
      final song = songs[Random().nextInt(songs.length)];
      // mixWithOthers : la vidéo (muette) ne coupe pas la musique
      final c = VideoPlayerController.asset(song, videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true));
      _c = c;
      await c.initialize();
      if (_c != c) {
        await c.dispose();
        return;
      }
      await c.setVolume(1);
      await c.play();
      debugPrint('Musique de chargement : $song en lecture (durée ${c.value.duration.inSeconds}s)');
    } catch (e) {
      _c = null;
      debugPrint('Musique de chargement indisponible : $e');
    }
  }

  /// Baisse le son en ~0,5 s puis libère le lecteur
  static Future<void> stop() async {
    final c = _c;
    if (c == null) return;
    _c = null;
    try {
      for (var v = 0.8; v > 0; v -= 0.2) {
        await c.setVolume(v);
        await Future.delayed(const Duration(milliseconds: 100));
      }
      await c.pause();
      await c.dispose();
    } catch (_) {}
  }
}
