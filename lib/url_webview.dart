// WebView d'un site (actus, liens…) avec le même comportement que WAC Brand :
// flèche / bouton retour du téléphone → page précédente du site, sinon fermeture ;
// croix → quitter directement.
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'l10n/l10n_global.dart';
import 'ticketplace/tp_ui.dart' show tpFont;

class AppUrlWebViewPage extends StatefulWidget {
  final String url;
  final String title;
  const AppUrlWebViewPage({Key? key, required this.url, required this.title}) : super(key: key);

  /// Ouvre [rawUrl] (https ajouté si besoin)
  static void open(BuildContext context, String rawUrl, {required String title}) {
    var url = rawUrl.trim();
    if (url.isEmpty) return;
    if (url.startsWith('http://')) url = 'https://${url.substring(7)}';
    if (!url.startsWith('https://')) url = 'https://$url';
    Navigator.push(context, MaterialPageRoute(builder: (_) => AppUrlWebViewPage(url: url, title: title)));
  }

  @override
  State<AppUrlWebViewPage> createState() => _AppUrlWebViewPageState();
}

class _AppUrlWebViewPageState extends State<AppUrlWebViewPage> {
  static const _bg = Color(0xFF120104);
  static const _bar = Color(0xFF23030A);
  static const _red = Color(0xFFA8161F);

  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(_bg)
      ..setNavigationDelegate(
        NavigationDelegate(
          // Reste dans la WebView : on bloque les liens qui ouvriraient une appli (intent://, vnd.youtube:, …)
          onNavigationRequest: (req) {
            final scheme = Uri.tryParse(req.url)?.scheme.toLowerCase() ?? '';
            if (scheme == 'http' || scheme == 'https' || scheme == 'about' || scheme == 'data') {
              return NavigationDecision.navigate;
            }
            return NavigationDecision.prevent;
          },
          onPageStarted: (_) {
            if (mounted) setState(() => _isLoading = true);
          },
          onPageFinished: (_) {
            if (mounted) setState(() => _isLoading = false);
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  /// Retour : page précédente du site si possible, sinon on quitte la WebView
  Future<bool> _handleBack() async {
    if (await _controller.canGoBack()) {
      await _controller.goBack();
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _handleBack,
      child: Scaffold(
        backgroundColor: _bg,
        appBar: AppBar(
          backgroundColor: _bar,
          foregroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () async {
              if (await _handleBack() && mounted) Navigator.pop(context);
            },
          ),
          title: Text(widget.title, style: const TextStyle(fontFamily: tpFont, fontWeight: FontWeight.w900)),
          actions: [
            IconButton(
              icon: const Icon(Icons.close),
              tooltip: l10n.homeClose,
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
        body: Stack(
          children: [
            WebViewWidget(controller: _controller),
            if (_isLoading)
              const Center(child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(_red))),
          ],
        ),
      ),
    );
  }
}
