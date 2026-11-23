// Wydad Pay — Gestion de compte (G1) ou changement de code PIN (G4), voir wp_account.dart
import 'package:flutter/material.dart';
import 'wp_gate.dart';
import 'wp_account.dart';

class WalletAccountPage extends StatelessWidget {
  final String token;
  final String? organizationId;
  /// true : ouvre directement « Changer mon code PIN » (route /walletChangePin)
  final bool changePin;
  const WalletAccountPage({Key? key, required this.token, this.organizationId, this.changePin = false}) : super(key: key);
  @override
  Widget build(BuildContext context) => WpGate(
        token: token,
        organizationId: organizationId,
        builder: (c) => changePin ? WpChangePinPage(c: c) : WpManagePage(c: c),
      );
}
