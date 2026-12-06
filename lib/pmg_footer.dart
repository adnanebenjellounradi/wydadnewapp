// Pied de page (chargement, présentation, connexion) :
//   WYDAD TICKETING
//   By [logo PMG]
import 'package:flutter/material.dart';

class PmgFooter extends StatelessWidget {
  final double opacity;
  /// Écran de chargement : « WYDAD TICKETING » plus grand et plus gras
  final bool large;
  const PmgFooter({Key? key, this.opacity = 0.85, this.large = false}) : super(key: key);

  static const _style = TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w800, color: Colors.white);

  @override
  Widget build(BuildContext context) => Opacity(
        opacity: opacity,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('WYDAD TICKETING',
              style: _style.copyWith(fontSize: large ? 16 : 12, fontWeight: large ? FontWeight.w900 : FontWeight.w800)),
          const SizedBox(height: 4),
          Row(mainAxisSize: MainAxisSize.min, children: [
            Text('By', style: _style.copyWith(fontSize: 11.5)),
            const SizedBox(width: 6),
            Image.asset('assets/pmglogo.png', height: 16, fit: BoxFit.contain),
          ]),
        ]),
      );
}
