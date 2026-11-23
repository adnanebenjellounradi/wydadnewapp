// Wydad Pay — écran remplacé par la nouvelle maquette (voir wp_*.dart)
import 'package:flutter/material.dart';
import 'wp_gate.dart';
import 'wp_money.dart';

class WalletWithdrawCashPage extends StatelessWidget {
  final String token;
  final String? organizationId;
  const WalletWithdrawCashPage({Key? key, required this.token, this.organizationId}) : super(key: key);
  @override
  Widget build(BuildContext context) => WpGate(token: token, organizationId: organizationId, builder: (c) => WpWithdrawCashPage(c: c));
}
