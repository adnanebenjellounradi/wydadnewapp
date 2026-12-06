// Pied de page (chargement, présentation) :
//   Powered By [logo PMG]
import 'package:flutter/material.dart';

class PmgFooter extends StatelessWidget {
  final double opacity;
  /// Écran de chargement : texte et logo un peu plus grands
  final bool large;
  const PmgFooter({Key? key, this.opacity = 0.85, this.large = false}) : super(key: key);

  static const _style = TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w400, color: Colors.white);

  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
        // « Powered By » à 70 % d'opacité
        Text('Powered By',
            style: _style.copyWith(
                fontSize: large ? 13 : 11.5, fontWeight: FontWeight.normal, color: Colors.white.withOpacity(0.70))),
        const SizedBox(width: 6),
        Opacity(opacity: opacity, child: Image.asset('assets/pmglogo.png', height: large ? 18 : 16, fit: BoxFit.contain)),
      ]);
}
