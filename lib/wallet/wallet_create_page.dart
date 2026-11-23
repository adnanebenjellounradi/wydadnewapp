// Wydad Pay — création / connexion du wallet (maquette D1 → D5, voir wp_auth.dart)
import 'package:flutter/material.dart';
import 'wp_ui.dart';
import 'wp_core.dart';
import 'wp_auth.dart';

class WalletCreatePage extends StatefulWidget {
  final String token;
  final String? organizationId;
  /// Reprise d'une activation commencée : 'pin' (PIN à définir)
  final String? resumeAt;
  final String? phone;
  const WalletCreatePage({Key? key, required this.token, this.organizationId, this.resumeAt, this.phone}) : super(key: key);
  @override
  State<WalletCreatePage> createState() => _WalletCreatePageState();
}

class _WalletCreatePageState extends State<WalletCreatePage> {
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
    if (!_ready) return const TpScaffold(body: Center(child: CircularProgressIndicator(color: Colors.white)));
    if (widget.resumeAt == 'pin' || (_c.verified && _c.info?['pin_set'] == false && _c.balance <= 0)) {
      return WpPinCreatePage(c: _c, phone: widget.phone ?? _c.phone, resume: true);
    }
    return TpScaffold(
      body: WpWelcome(c: _c, onReady: () => Navigator.pop(context, true)),
    );
  }
}
