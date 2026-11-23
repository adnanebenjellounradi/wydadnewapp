// Wydad Pay — Historique (H1) et détail d'une opération (H2), voir wallet_page.dart
import 'package:flutter/material.dart';
import 'wp_gate.dart';
import 'wp_core.dart';
import 'wallet_page.dart';

class WalletHistoryPage extends StatelessWidget {
  final String token;
  final String? organizationId;
  /// Si fourni : ouvre directement le détail de cette opération (route /walletTxDetail)
  final Map<String, dynamic>? tx;
  const WalletHistoryPage({Key? key, required this.token, this.organizationId, this.tx}) : super(key: key);
  @override
  Widget build(BuildContext context) => WpGate(
        token: token,
        organizationId: organizationId,
        builder: (c) => tx != null ? WpOpPage(c: c, o: WpOp.from(tx!)) : WpHistoryPage(c: c),
      );
}
