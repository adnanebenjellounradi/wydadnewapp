// Chants des Winners 2005 : liste lue directement dans l'appli
//   • liste : flux RSS de la chaîne YouTube @winners2005 (sans clé d'API) — ~15 dernières vidéos
//   • lecture : lecteur YouTube officiel intégré (iframe) en haut de la page
//   • autres plateformes (Spotify, Apple Music, Deezer) en bas
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'ticketplace/tp_ui.dart';
import 'l10n/l10n_global.dart';
import 'url_webview.dart';

class _Chant {
  final String id, title;
  final DateTime? date;
  const _Chant(this.id, this.title, this.date);
  String get thumb => 'https://i.ytimg.com/vi/$id/hqdefault.jpg';
}

class WinnersPage extends StatefulWidget {
  const WinnersPage({Key? key}) : super(key: key);
  @override
  State<WinnersPage> createState() => _WinnersPageState();
}

class _WinnersPageState extends State<WinnersPage> {
  static const _channelId = 'UCbyWrAbUv7dxGcZ1nDvjpQw'; // youtube.com/@winners2005
  static const _channelUrl = 'https://www.youtube.com/@winners2005';

  static const _others = <(String, IconData, Color, String)>[
    ('Spotify', Icons.music_note_rounded, Color(0xFF1DB954), 'https://open.spotify.com/search/Winners%202005'),
    ('Apple Music', Icons.library_music_rounded, Color(0xFFFA2D48), 'https://music.apple.com/ma/search?term=Winners%202005'),
    ('Deezer', Icons.graphic_eq_rounded, Color(0xFFA238FF), 'https://www.deezer.com/search/Winners%202005'),
  ];

  List<_Chant> _list = [];
  bool _loading = true;
  bool _error = false;
  _Chant? _current;
  WebViewController? _player;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = false;
    });
    try {
      final r = await http
          .get(Uri.parse('https://www.youtube.com/feeds/videos.xml?channel_id=$_channelId'))
          .timeout(const Duration(seconds: 10));
      final body = utf8.decode(r.bodyBytes);
      final out = <_Chant>[];
      for (final m in RegExp(r'<entry>([\s\S]*?)</entry>').allMatches(body)) {
        final e = m.group(1)!;
        final id = RegExp(r'<yt:videoId>([\w-]{11})</yt:videoId>').firstMatch(e)?.group(1);
        final title = RegExp(r'<title>([^<]*)</title>').firstMatch(e)?.group(1) ?? '';
        final date = DateTime.tryParse(RegExp(r'<published>([^<]*)</published>').firstMatch(e)?.group(1) ?? '');
        if (id != null) out.add(_Chant(id, _unescape(title), date));
      }
      if (!mounted) return;
      setState(() {
        _list = out;
        _loading = false;
        _error = r.statusCode != 200 || out.isEmpty;
      });
    } catch (_) {
      if (mounted) {
        setState(() {
          _loading = false;
          _error = true;
        });
      }
    }
  }

  static String _unescape(String s) => s
      .replaceAll('&amp;', '&')
      .replaceAll('&quot;', '"')
      .replaceAll('&#39;', "'")
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>');

  /// Titre lisible : « WINNERS 2005 - LASCIATEMI TIFARE - ديما موراها » → « LASCIATEMI TIFARE - ديما موراها »
  static String _short(String t) => t.replaceFirst(RegExp(r'^\s*WINNERS\s*2005\s*[-–:]\s*', caseSensitive: false), '');

  /// Lecteur YouTube intégré (iframe officielle) ; page servie avec une origine https (exigée par YouTube)
  void _play(_Chant c) {
    final ctl = _player ?? WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.black);
    if (_player == null) {
      final p = ctl.platform;
      if (p is AndroidWebViewController) p.setMediaPlaybackRequiresUserGesture(false);
      _player = ctl;
    }
    ctl.loadHtmlString('''<!DOCTYPE html><html><head>
<meta name="viewport" content="width=device-width, initial-scale=1">
<style>html,body{margin:0;background:#000;height:100%;overflow:hidden}iframe{border:0;width:100%;height:100%}</style>
</head><body>
<iframe src="https://www.youtube.com/embed/${c.id}?autoplay=1&playsinline=1&rel=0&modestbranding=1"
 allow="autoplay; encrypted-media; picture-in-picture; fullscreen" allowfullscreen></iframe>
</body></html>''', baseUrl: 'https://ticketing.ma/');
    setState(() => _current = c);
  }

  Future<void> _openExternal(String url) async {
    if (!await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication) && mounted) {
      AppUrlWebViewPage.open(context, url, title: 'Winners 2005');
    }
  }

  String _date(DateTime? d) {
    if (d == null) return '';
    final l = d.toLocal();
    return '${l.day.toString().padLeft(2, '0')}/${l.month.toString().padLeft(2, '0')}/${l.year}';
  }

  @override
  Widget build(BuildContext context) => TpScaffold(
        body: ListView(padding: const EdgeInsets.only(bottom: 60), children: [
          const TpHeader(title: 'Winners 2005'),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              // Lecteur (chant choisi) ou bannière
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: AspectRatio(
                  aspectRatio: _current != null ? 16 / 9 : 686 / 386,
                  child: _current != null && _player != null
                      ? WebViewWidget(controller: _player!)
                      : Image.asset('assets/banniereWinners.jpg', fit: BoxFit.cover),
                ),
              ),
              if (_current != null) ...[
                const SizedBox(height: 10),
                Row(children: [
                  const Icon(Icons.graphic_eq_rounded, color: tpGold, size: 18),
                  const SizedBox(width: 6),
                  Text(l10n.wnNowPlaying, style: tpText(size: 12, w: FontWeight.w700, color: tpGold)),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => _openExternal('https://www.youtube.com/watch?v=${_current!.id}'),
                    child: Text(l10n.wnOpenYoutube, style: tpText(size: 12, w: FontWeight.w700, color: tpMuted)),
                  ),
                ]),
                const SizedBox(height: 4),
                Text(_short(_current!.title), style: tpText(size: 15, w: FontWeight.w800)),
              ] else ...[
                const SizedBox(height: 16),
                TpTitle(l10n.wnTitle, size: 20),
                const SizedBox(height: 6),
                Text(l10n.wnSub, style: tpText(size: 13.5, color: tpMuted, h: 1.45)),
              ],
              TpSh2(l10n.wnPlaylist),
              if (_loading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 30),
                  child: Center(child: CircularProgressIndicator(color: Colors.white)),
                )
              else if (_error)
                Column(children: [
                  TpAlert(l10n.wnLoadError),
                  const SizedBox(height: 10),
                  TpWhiteBtn(label: l10n.wnOpenYoutube, height: 40, onTap: () => _openExternal(_channelUrl)),
                ])
              else
                for (final c in _list)
                  GestureDetector(
                    onTap: () => _play(c),
                    child: Container(
                      margin: const EdgeInsets.only(top: 10),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: _current?.id == c.id ? const Color(0x1FFFFFFF) : const Color(0x0DFFFFFF),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: _current?.id == c.id ? Colors.white : const Color(0x24FFFFFF)),
                      ),
                      child: Row(children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: SizedBox(
                            width: 96,
                            height: 54,
                            child: Stack(fit: StackFit.expand, children: [
                              Image.network(c.thumb, fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(color: const Color(0x22FFFFFF))),
                              Center(
                                child: Container(
                                  width: 26,
                                  height: 26,
                                  decoration: const BoxDecoration(color: Color(0xCC000000), shape: BoxShape.circle),
                                  child: Icon(_current?.id == c.id ? Icons.graphic_eq_rounded : Icons.play_arrow_rounded,
                                      color: Colors.white, size: 18),
                                ),
                              ),
                            ]),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(_short(c.title),
                                maxLines: 2, overflow: TextOverflow.ellipsis, style: tpText(size: 13.5, w: FontWeight.w700)),
                            const SizedBox(height: 3),
                            Text(_date(c.date), style: tpText(size: 11, color: tpFaint)),
                          ]),
                        ),
                      ]),
                    ),
                  ),
              // Autres plateformes
              TpSh2(l10n.wnAlsoOn),
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (final (name, icon, color, url) in _others)
                  GestureDetector(
                    onTap: () => _openExternal(url),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                      decoration: BoxDecoration(
                        color: const Color(0x0DFFFFFF),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0x24FFFFFF)),
                      ),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Icon(icon, color: color, size: 18),
                        const SizedBox(width: 6),
                        Text(name, style: tpText(size: 13, w: FontWeight.w700)),
                      ]),
                    ),
                  ),
              ]),
            ]),
          ),
        ]),
      );
}
