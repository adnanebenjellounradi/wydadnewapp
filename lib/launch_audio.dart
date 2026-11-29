// Musique de lancement partagée entre loading.dart et la présentation :
// démarrée au chargement, elle continue pendant la présentation et s'arrête
// (en fondu) à la dernière slide, ou à l'ouverture de l'accueil.
import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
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

  /// Son coupé par l'utilisateur (bouton muet de la présentation)
  static final ValueNotifier<bool> muted = ValueNotifier(false);

  static const _kMutedPref = 'launch_audio_muted';

  /// Relit le choix « son coupé » enregistré (persiste entre les lancements)
  static Future<void> loadMuted() async {
    try {
      final p = await SharedPreferences.getInstance();
      muted.value = p.getBool(_kMutedPref) ?? false;
    } catch (_) {}
  }

  static Future<void> toggleMute() async {
    muted.value = !muted.value;
    SharedPreferences.getInstance().then((p) => p.setBool(_kMutedPref, muted.value)).catchError((_) => true);
    try {
      await _c?.setVolume(muted.value ? 0 : 1);
    } catch (_) {}
  }

  /// Démarre un chant au hasard (sans effet s'il joue déjà)
  static Future<void> start() async {
    if (_c != null) return;
    await loadMuted();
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
      await c.setVolume(muted.value ? 0 : 1);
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
      for (var v = 0.8; v > 0 && !muted.value; v -= 0.2) {
        await c.setVolume(v);
        await Future.delayed(const Duration(milliseconds: 100));
      }
      await c.pause();
      await c.dispose();
    } catch (_) {}
  }
}
