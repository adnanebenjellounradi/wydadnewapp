import 'package:flutter/material.dart';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import 'l10n/l10n_global.dart';
import 'ticketplace/tp_ui.dart' show tpFont, tpTitleFont, tpTitleFs;
import 'authentification/pf_common.dart' show PfApi;
import 'authentification/profile_pages.dart' show PfSessionEndedPage;

class LoadingPage extends StatefulWidget {
  @override
  _LoadingPageState createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    )..repeat(reverse: true);

    Timer(Duration(seconds: 3), () async {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token') ?? '';
      final organizationId = prefs.getString('organizationId');

      // P7 — compte ouvert sur un autre téléphone (ou session expirée)
      if (token.isNotEmpty) {
        final r = await PfApi.profile(token);
        if (!mounted) return;
        if (r.code == 401) {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const PfSessionEndedPage()));
          return;
        }
      }
      if (!mounted) return;

      Navigator.pushReplacementNamed(context, '/acceuil', arguments: {
        'token': token,
        'organizationId': 20,
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform.scale(
              scale: 0.8 + _controller.value * 0.2, // Pulsation entre 0.8 et 1.0
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Votre image GIF
                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: Image.asset(
                      'assets/animation.gif',
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(height: 40),
                  // Seulement le texte "Chargement..."
                  Text(
                    l10n.ldLoading,
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: tpFont,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.only(bottom: 80),
        child: Text(
          'By PMG',
          style: TextStyle(
            color: Colors.white,
            fontFamily: tpFont,
            fontSize: 14,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}