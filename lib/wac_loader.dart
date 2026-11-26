// Écran de chargement WAC (design de l'app) : blason, pourcentage 0 → 100 %, barre de progression.
import 'dart:ui' show FontFeature;
import 'package:flutter/material.dart';
import 'l10n/l10n_global.dart';
import 'ticketplace/tp_ui.dart' show tpFont;

class WacLoader extends StatefulWidget {
  /// Avancement réel, de 0 à 1 (le pourcentage affiché le suit en douceur)
  final double progress;
  final String? label;
  const WacLoader({Key? key, required this.progress, this.label}) : super(key: key);

  @override
  State<WacLoader> createState() => _WacLoaderState();
}

class _WacLoaderState extends State<WacLoader> with TickerProviderStateMixin {
  // Pulsation du blason + reflet qui glisse sur la barre
  late final AnimationController _pulse =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1600))..repeat(reverse: true);
  late final AnimationController _shine =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..repeat();

  @override
  void dispose() {
    _pulse.dispose();
    _shine.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.progress.clamp(0.0, 1.0);
    return Scaffold(
      backgroundColor: const Color(0xFF120104),
      body: Stack(fit: StackFit.expand, children: [
        // Fond : dégradé vertical + halo rouge (comme l'accueil)
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF4A0710), Color(0xFF23030A), Color(0xFF120104)],
              stops: [0, 0.52, 1],
            ),
          ),
        ),
        Positioned(
          top: -160,
          left: -60,
          right: -60,
          height: 560,
          child: const DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                colors: [Color(0x8CC8172A), Color(0x00C8172A)],
                stops: [0, 0.62],
              ),
            ),
          ),
        ),
        SafeArea(
          child: Center(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: p),
              duration: const Duration(milliseconds: 550),
              curve: Curves.easeOutCubic,
              builder: (_, v, __) {
                final pct = (v * 100).round();
                return Column(mainAxisSize: MainAxisSize.min, children: [
                  // Blason avec halo pulsé
                  AnimatedBuilder(
                    animation: _pulse,
                    builder: (_, child) {
                      final t = Curves.easeInOut.transform(_pulse.value);
                      return Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFE3202F).withOpacity(0.25 + 0.25 * t),
                              blurRadius: 40 + 30 * t,
                              spreadRadius: 4 + 6 * t,
                            ),
                          ],
                        ),
                        child: Transform.scale(scale: 0.96 + 0.06 * t, child: child),
                      );
                    },
                    child: Image.asset('assets/wac_crest.png', width: 92, height: 117, fit: BoxFit.contain),
                  ),
                  const SizedBox(height: 26),
                  const Text('WYDAD AC',
                      style: TextStyle(
                        fontFamily: 'BarlowCondensed',
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w900,
                        fontSize: 30,
                        height: 0.9,
                        color: Colors.white,
                      )),
                  const SizedBox(height: 26),
                  // Pourcentage
                  Row(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic, children: [
                    Text('$pct',
                        style: const TextStyle(
                          fontFamily: 'BarlowCondensed',
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w900,
                          fontSize: 64,
                          height: 0.9,
                          color: Colors.white,
                          fontFeatures: [FontFeature.tabularFigures()],
                        )),
                    const SizedBox(width: 2),
                    Text('%',
                        style: TextStyle(
                          fontFamily: 'BarlowCondensed',
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w800,
                          fontSize: 28,
                          color: Colors.white.withOpacity(0.7),
                        )),
                  ]),
                  const SizedBox(height: 16),
                  // Barre de progression + reflet
                  SizedBox(
                    width: 220,
                    height: 6,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(3),
                      child: Stack(children: [
                        Container(color: Colors.white.withOpacity(0.14)),
                        FractionallySizedBox(
                          widthFactor: v.clamp(0.02, 1.0),
                          child: Stack(fit: StackFit.expand, children: [
                            const DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(colors: [Color(0xFFE3202F), Colors.white]),
                              ),
                            ),
                            AnimatedBuilder(
                              animation: _shine,
                              builder: (_, __) => FractionallySizedBox(
                                alignment: Alignment(-1.6 + 3.2 * _shine.value, 0),
                                widthFactor: 0.35,
                                child: const DecoratedBox(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(colors: [
                                      Color(0x00FFFFFF),
                                      Color(0x99FFFFFF),
                                      Color(0x00FFFFFF),
                                    ]),
                                  ),
                                ),
                              ),
                            ),
                          ]),
                        ),
                      ]),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text((widget.label ?? l10n.ldLoading).toUpperCase(),
                      style: TextStyle(
                        fontFamily: tpFont,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2,
                        color: Colors.white.withOpacity(0.6),
                      )),
                ]);
              },
            ),
          ),
        ),
      ]),
    );
  }
}
