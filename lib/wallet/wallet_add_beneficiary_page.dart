// Wydad Pay — envoi à un destinataire (T2 / T3), voir wp_money.dart
import 'package:flutter/material.dart';
import 'wp_gate.dart';
import 'wp_ui.dart';
import 'wp_money.dart';

class WalletAddBeneficiaryPage extends StatelessWidget {
  final String token;
  final String? defaultPhone;
  const WalletAddBeneficiaryPage({Key? key, required this.token, this.defaultPhone}) : super(key: key);
  @override
  Widget build(BuildContext context) => WpGate(
        token: token,
        builder: (c) => (defaultPhone != null && wpPhoneOk(defaultPhone!))
            ? WpSendAmountPage(c: c, name: '', phone: wpPhone(defaultPhone!))
            : WpSendPhonePage(c: c),
      );
}
