// Liste des notifications reçues (cloche de l'accueil)
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../ticketplace/tp_ui.dart';
import '../l10n/l10n_global.dart';
import 'notif_store.dart';
import '../url_webview.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({Key? key}) : super(key: key);
  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  final Set<String> _open = {};

  @override
  void initState() {
    super.initState();
    NotifStore.load();
  }

  String _when(DateTime d) {
    final now = DateTime.now();
    final l = d.toLocal();
    if (l.year == now.year && l.month == now.month && l.day == now.day) return DateFormat('HH:mm').format(l);
    return DateFormat('dd/MM/yyyy · HH:mm').format(l);
  }

  Future<void> _clear() async {
    final ok = await showTpSheet<bool>(context, builder: (ctx) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        TpTitle(l10n.ntClearQ, size: 18),
        const SizedBox(height: 16),
        TpCta(label: l10n.ntClear, red: true, onTap: () => Navigator.pop(ctx, true)),
        TpCta2(label: l10n.ntCancel, onTap: () => Navigator.pop(ctx, false)),
      ]);
    });
    if (ok == true) await NotifStore.clear();
  }

  @override
  Widget build(BuildContext context) {
    return TpScaffold(
      body: ValueListenableBuilder<List<NotifItem>>(
        valueListenable: NotifStore.items,
        builder: (_, list, __) => ListView(padding: const EdgeInsets.only(bottom: 60), children: [
          TpHeader(
            title: l10n.ntTitle,
            trailing: list.isEmpty
                ? null
                : IconButton(
                    tooltip: l10n.ntClear,
                    onPressed: _clear,
                    icon: const Icon(Icons.delete_outline_rounded, color: Colors.white, size: 21),
                  ),
          ),
          if (list.isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(32, 80, 32, 0),
              child: Column(children: [
                const Icon(Icons.notifications_none_rounded, size: 56, color: Colors.white54),
                const SizedBox(height: 14),
                Text(l10n.ntEmpty, textAlign: TextAlign.center, style: tpText(size: 16, w: FontWeight.w800)),
                const SizedBox(height: 6),
                Text(l10n.ntEmptySub, textAlign: TextAlign.center, style: tpText(size: 13, color: tpMuted, h: 1.5)),
              ]),
            )
          else ...[
            if (list.any((e) => !e.read))
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: TextButton(
                    onPressed: NotifStore.markAllRead,
                    child: Text(l10n.ntMarkAllRead, style: tpText(size: 12.5, w: FontWeight.w700, color: tpGold)),
                  ),
                ),
              ),
            for (final n in list)
              GestureDetector(
                onTap: () {
                  setState(() => _open.contains(n.id) ? _open.remove(n.id) : _open.add(n.id));
                  if (!n.read) NotifStore.markRead(n.id);
                },
                child: Container(
                  margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: n.read ? const Color(0x0AFFFFFF) : const Color(0x1AFFFFFF),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: n.read ? const Color(0x14FFFFFF) : const Color(0x40FFFFFF)),
                  ),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.1)),
                      child: const Icon(Icons.notifications_rounded, color: Colors.white, size: 19),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(children: [
                          Expanded(
                            child: Text(n.title.isEmpty ? l10n.ntTitle : n.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: tpText(size: 14, w: n.read ? FontWeight.w600 : FontWeight.w800)),
                          ),
                          if (!n.read)
                            Container(
                              width: 8,
                              height: 8,
                              margin: const EdgeInsets.only(left: 6),
                              decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFE6112A)),
                            ),
                        ]),
                        if (n.body.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(n.body,
                              maxLines: _open.contains(n.id) ? null : 2,
                              overflow: _open.contains(n.id) ? null : TextOverflow.ellipsis,
                              style: tpText(size: 13, color: const Color(0xCCFFFFFF), h: 1.45)),
                        ],
                        // Image et lien de la notification (API), visibles une fois ouverte
                        if (_open.contains(n.id) && n.image.startsWith('http')) ...[
                          const SizedBox(height: 10),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(n.image, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const SizedBox.shrink()),
                          ),
                        ],
                        if (_open.contains(n.id) && n.link.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          TpWhiteBtn(
                            label: l10n.ntOpen,
                            height: 34,
                            fontSize: 12.5,
                            onTap: () => AppUrlWebViewPage.open(context, n.link, title: n.title),
                          ),
                        ],
                        const SizedBox(height: 6),
                        Text(_when(n.date), style: tpText(size: 11, color: tpFaint)),
                      ]),
                    ),
                  ]),
                ),
              ),
          ],
        ]),
      ),
    );
  }
}
