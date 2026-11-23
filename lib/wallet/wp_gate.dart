// ═══════════════════════════════════════════════════════════════
// Wydad Pay — ouverture directe d'un écran (routes nommées existantes)
// Charge GET /wallet puis affiche l'écran ; sans wallet → accueil Wallet (D1)
// ═══════════════════════════════════════════════════════════════
import 'package:flutter/material.dart';
import 'wp_ui.dart';
import 'wp_core.dart';
import 'wallet_page.dart';

class WpGate extends StatefulWidget {
  final String token;
  final String? organizationId;
  final Widget Function(WpCtx c) builder;
  const WpGate({Key? key, required this.token, this.organizationId, required this.builder}) : super(key: key);
  @override
  State<WpGate> createState() => _WpGateState();
}

class _WpGateState extends State<WpGate> {
  late final WpCtx _c = WpCtx(widget.token, organizationId: widget.organizationId);
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _c.refresh().then((_) {
      if (mounted) setState(() => _ready = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_ready) {
      return const TpScaffold(body: Center(child: CircularProgressIndicator(color: Colors.white)));
    }
    if (!_c.hasWallet) return WalletPage(token: widget.token, organizationId: widget.organizationId);
    return widget.builder(_c);
  }
}
