// ═══════════════════════════════════════════════════════════════
// Wydad Pay — composants (maquette WAC-Wydad-Pay.html)
// S'appuie sur ticketplace/tp_ui.dart (palette, polices Inter / Unbounded)
// ═══════════════════════════════════════════════════════════════
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '/ticketplace/tp_ui.dart';
import '../l10n/l10n_global.dart';

export '/ticketplace/tp_ui.dart';

const wpGreen = Color(0xFF2FA36B);

/// Facteur global appliqué aux polices des composants Wydad Pay.
/// 1.0 = tailles originales (alignées sur le reste de l'app).
/// Modifiez cette seule valeur si vous voulez réduire/agrandir la typo.
/// Échelle du Wallet, appliquée en plus de tpFs (0.9 × 0.9 ≈ 0.8)
const double wpFs = 0.9;

/// "− 50,00 MAD" / "+ 50,00 MAD"
String wpSigned(num v) => '${v > 0 ? '+ ' : '− '}${tpMad(v.abs())}';

/// Numéro marocain : "06 12…" / "6 12…" / "+212 6…" → "+2126XXXXXXXX"
String wpPhone(String raw) {
  var d = raw.replaceAll(RegExp(r'[^0-9]'), '');
  if (d.startsWith('212')) d = d.substring(3);
  if (d.startsWith('0')) d = d.substring(1);
  return '+212$d';
}

bool wpPhoneOk(String raw) => RegExp(r'^\+212[5-7][0-9]{8}$').hasMatch(wpPhone(raw));

/// "+212661234512" → "+212 6 61 •• •• 12"
String wpMaskPhone(String p) {
  final d = wpPhone(p).substring(4);
  if (d.length != 9) return p;
  return '+212 ${d[0]} ${d.substring(1, 3)} •• •• ${d.substring(7)}';
}

String wpPrettyPhone(String p) {
  final d = wpPhone(p).substring(4);
  if (d.length != 9) return p;
  return '+212 ${d[0]} ${d.substring(1, 3)} ${d.substring(3, 5)} ${d.substring(5, 7)} ${d.substring(7)}';
}

String wpPrettyRib(String rib) {
  final d = rib.replaceAll(RegExp(r'\D'), '');
  if (d.length != 24) return rib;
  return '${d.substring(0, 3)} ${d.substring(3, 6)} ${d.substring(6, 11)} ${d.substring(11, 19)} ${d.substring(19, 20)} ${d.substring(20)}';
}

String wpInitials(String name) {
  final p = name.trim().split(RegExp(r'\s+')).where((e) => e.isNotEmpty).toList();
  if (p.isEmpty) return '?';
  return (p.first[0] + (p.length > 1 ? p.last[0] : '')).toUpperCase();
}

// ─── Icônes de la maquette → Material ───
class WpI {
  static const plus = Icons.add_rounded;
  static const send = Icons.north_east_rounded;
  static const wd = Icons.south_west_rounded;
  static const grid = Icons.grid_view_rounded;
  static const card = Icons.credit_card_rounded;
  static const bank = Icons.account_balance_outlined;
  static const cash = Icons.payments_outlined;
  static const phone = Icons.smartphone_rounded;
  static const user = Icons.person_outline_rounded;
  static const users = Icons.group_outlined;
  static const hist = Icons.history_rounded;
  static const copy = Icons.copy_rounded;
  static const share = Icons.ios_share_rounded;
  static const dl = Icons.download_rounded;
  static const eye = Icons.visibility_outlined;
  static const eyeoff = Icons.visibility_off_outlined;
  static const shield = Icons.verified_user_outlined;
  static const lock = Icons.lock_outline_rounded;
  static const bill = Icons.receipt_long_outlined;
  static const shop = Icons.storefront_outlined;
  static const gift = Icons.card_giftcard_rounded;
  static const check = Icons.check_rounded;
  static const id = Icons.badge_outlined;
  static const info = Icons.info_outline_rounded;
  static const clock = Icons.schedule_rounded;
  static const ticket = Icons.confirmation_number_outlined;
  static const resell = Icons.sell_outlined;
  static const gear = Icons.settings_outlined;
  static const sw = Icons.swap_horiz_rounded;
  static const wallet = Icons.account_balance_wallet_outlined;
  static const bolt = Icons.bolt_rounded;
  static const alert = Icons.warning_amber_rounded;
  static const dlIn = Icons.download_rounded;
}

// ─── Tuile (.tile) ───
class WpTile extends StatelessWidget {
  final IconData icon;
  final double size;
  final Color? bg;
  final Color color;
  const WpTile(this.icon, {Key? key, this.size = 42, this.bg, this.color = Colors.white}) : super(key: key);
  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(color: bg ?? const Color(0x14FFFFFF), borderRadius: BorderRadius.circular(size * 0.26)),
    child: Icon(icon, size: size * 0.48, color: color),
  );
}

// ─── Ligne cliquable (.row) ───
class WpRow extends StatelessWidget {
  final Widget leading;
  final String title;
  final String? sub;
  final VoidCallback? onTap;
  final Widget? trailing;
  final double titleSize;
  const WpRow({
    Key? key,
    required this.leading,
    required this.title,
    this.sub,
    this.onTap,
    this.trailing,
    this.titleSize = 15,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0x14FFFFFF)))),
      child: Row(children: [
        leading,
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, maxLines: 2, overflow: TextOverflow.ellipsis,
                style: tpText(size: titleSize * wpFs, w: FontWeight.w800)),
            if (sub != null && sub!.isNotEmpty) ...[
              const SizedBox(height: 2),
              Text(sub!, maxLines: 2, overflow: TextOverflow.ellipsis,
                  style: tpText(size: 12.5 * wpFs, color: tpMuted)),
            ],
          ]),
        ),
        const SizedBox(width: 8),
        trailing ?? const Icon(Icons.chevron_right_rounded, size: 20, color: Color(0xCCFFFFFF)),
      ]),
    ),
  );
}

// ─── Note (.note) ───
class WpNote extends StatelessWidget {
  final IconData icon;
  final String text;
  final Widget? rich;
  const WpNote(this.icon, this.text, {Key? key, this.rich}) : super(key: key);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 18),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, size: 18, color: const Color(0xB8FFFFFF)),
      const SizedBox(width: 10),
      Expanded(child: rich ?? Text(text, style: tpText(size: 13 * wpFs, color: const Color(0xB8FFFFFF), h: 1.45))),
    ]),
  );
}

/// Liste d'avantages (.perks)
class WpPerks extends StatelessWidget {
  final List<List<Object>> items; // [IconData, String]
  final double gap;
  const WpPerks(this.items, {Key? key, this.gap = 14}) : super(key: key);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 20),
    child: Column(children: [
      for (final it in items)
        Padding(
          padding: EdgeInsets.only(bottom: gap),
          child: Row(children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(color: const Color(0x1AFFFFFF), borderRadius: BorderRadius.circular(10)),
              child: Icon(it[0] as IconData, size: 18, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(it[1] as String, style: tpText(size: 13.5 * wpFs, color: tpMuted, h: 1.4))),
          ]),
        ),
    ]),
  );
}

// ─── Champs (.fl / .tel) ───
class WpField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String hint;
  final TextInputType? keyboard;
  final List<TextInputFormatter>? formatters;
  final bool obscure;
  final TextCapitalization caps;
  final ValueChanged<String>? onChanged;
  final String? prefix; // "+212"
  final int? maxLength;
  const WpField({
    Key? key,
    required this.label,
    required this.controller,
    this.hint = '',
    this.keyboard,
    this.formatters,
    this.obscure = false,
    this.caps = TextCapitalization.none,
    this.onChanged,
    this.prefix,
    this.maxLength,
  }) : super(key: key);

  static InputDecoration deco(String hint) => InputDecoration(
    hintText: hint,
    hintStyle: tpText(size: 15.5 * wpFs, color: const Color(0x59FFFFFF)),
    filled: true,
    fillColor: const Color(0x12FFFFFF),
    counterText: '',
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
    enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0x24FFFFFF), width: 1.5)),
    focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0x99FFFFFF), width: 1.5)),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
  );

  @override
  Widget build(BuildContext context) {
    final input = TextField(
      controller: controller,
      keyboardType: keyboard,
      inputFormatters: formatters,
      obscureText: obscure,
      textCapitalization: caps,
      maxLength: maxLength,
      onChanged: onChanged,
      cursorColor: Colors.white,
      style: tpText(size: 15.5 * wpFs),
      decoration: deco(hint),
    );
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: tpText(size: 12 * wpFs, w: FontWeight.w700, color: const Color(0xB8FFFFFF))),
        const SizedBox(height: 6),
        if (prefix == null)
          input
        else
          Row(children: [
            Container(
              height: 54,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: const Color(0x12FFFFFF),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0x24FFFFFF), width: 1.5),
              ),
              alignment: Alignment.center,
              child: Text(prefix!, style: tpText(size: 15 * wpFs, w: FontWeight.w600)),
            ),
            const SizedBox(width: 8),
            Expanded(child: input),
          ]),
      ]),
    );
  }
}

/// Champ téléphone marocain
class WpTelField extends StatelessWidget {
  final String? label;
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  const WpTelField({Key? key, this.label, required this.controller, this.onChanged})
      : super(key: key);
  @override
  Widget build(BuildContext context) => WpField(
    label: label ?? l10n.wpPhoneNumber,
    controller: controller,
    hint: '6 00 00 00 00',
    prefix: '+212',
    keyboard: TextInputType.phone,
    formatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9 ]')), LengthLimitingTextInputFormatter(13)],
    onChanged: onChanged,
  );
}

// ─── Montant géant (.amt) + puces (.qchips) ───
class WpAmountBlock extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? error;
  final String helper;
  final List<String> chips; // "50", "100"… ou "Tout"
  final ValueChanged<String> onChip;
  final ValueChanged<String> onChanged;
  /// Puce désactivée (ex. montant au-delà du plafond)
  final bool Function(String chip)? chipDisabled;
  const WpAmountBlock({
    Key? key,
    required this.label,
    required this.controller,
    required this.helper,
    required this.onChip,
    required this.onChanged,
    this.error,
    this.chips = const ['50', '100', '200', '500'],
    this.chipDisabled,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final err = error != null && error!.isNotEmpty;
    return Column(children: [
      const SizedBox(height: 14),
      Text(label, style: tpText(size: 13 * wpFs, color: tpMuted)),
      const SizedBox(height: 8),
      Container(
        constraints: const BoxConstraints(minWidth: 220),
        padding: const EdgeInsets.fromLTRB(10, 4, 10, 8),
        decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: err ? tpErr : const Color(0x2EFFFFFF), width: 2))),
        child: Row(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
          SizedBox(
            width: 190,
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              textAlign: TextAlign.right,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9,]')), LengthLimitingTextInputFormatter(7)],
              cursorColor: Colors.white,
              style: tpTitleText(size: 46 * wpFs).copyWith(letterSpacing: -0.9),
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                hintText: '0',
                hintStyle: tpTitleText(size: 46 * wpFs, color: const Color(0x4DFFFFFF)),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text('MAD', style: tpText(size: 17 * wpFs, w: FontWeight.w700, color: const Color(0xB3FFFFFF))),
        ]),
      ),
      const SizedBox(height: 8),
      Text(err ? error! : helper,
          textAlign: TextAlign.center,
          style: tpText(size: 12.5 * wpFs, color: err ? const Color(0xFFFFB3AC) : tpMuted)),
      const SizedBox(height: 18),
      Row(children: [
        for (var i = 0; i < chips.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child: GestureDetector(
              onTap: (chipDisabled?.call(chips[i]) ?? false) ? null : () => onChip(chips[i]),
              child: Opacity(
                opacity: (chipDisabled?.call(chips[i]) ?? false) ? 0.3 : 1,
                child: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: controller.text == chips[i] ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: controller.text == chips[i] ? Colors.white : const Color(0x33FFFFFF)),
                ),
                alignment: Alignment.center,
                child: Text(chips[i] == 'Tout' ? l10n.wpAll : chips[i],
                    style: (chips[i] == 'Tout'
                        ? tpText(size: 14 * wpFs, w: FontWeight.w700)
                        : tpTitleText(size: 14 * wpFs))
                        .copyWith(color: controller.text == chips[i] ? tpBrand : Colors.white)),
                ),
              ),
            ),
          ),
        ],
      ]),
    ]);
  }
}

double wpAmount(String s) => double.tryParse(s.replaceAll(' ', '').replaceAll(',', '.')) ?? 0;

// ─── Moyen / compte sélectionné (.pm) ───
class WpPm extends StatelessWidget {
  final IconData icon;
  final String title;
  final String sub;
  final bool on;
  final Widget? trailing;
  final VoidCallback? onTap;
  const WpPm({Key? key, required this.icon, required this.title, required this.sub, this.on = false, this.trailing, this.onTap})
      : super(key: key);
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: on ? const Color(0x14FFFFFF) : const Color(0x0AFFFFFF),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: on ? Colors.white : const Color(0x29FFFFFF)),
      ),
      child: Row(children: [
        WpTile(icon),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: tpText(size: 14.5 * wpFs, w: FontWeight.w800)),
            const SizedBox(height: 2),
            Text(sub, style: tpText(size: 12 * wpFs, color: tpMuted)),
          ]),
        ),
        if (trailing != null) trailing!,
      ]),
    ),
  );
}

class WpPill extends StatelessWidget {
  final String text;
  final IconData? icon;
  const WpPill(this.text, {Key? key, this.icon}) : super(key: key);
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
    decoration: BoxDecoration(color: const Color(0x1FFFFFFF), borderRadius: BorderRadius.circular(6)),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      if (icon != null) ...[Icon(icon, size: 12, color: Colors.white), const SizedBox(width: 4)],
      Text(text, style: tpText(size: 9.5 * wpFs, w: FontWeight.w800).copyWith(letterSpacing: 0.8)),
    ]),
  );
}

// ─── Avatar (.av) ───
class WpAvatar extends StatelessWidget {
  final String initials;
  final bool big;
  const WpAvatar(this.initials, {Key? key, this.big = false}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final s = big ? 56.0 : 42.0;
    return Container(
      width: s,
      height: s,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFD11A2A), Color(0xFF6E0B12)]),
      ),
      alignment: Alignment.center,
      child: Text(initials, style: tpTitleText(size: (big ? 16 : 13) * wpFs)),
    );
  }
}

// ─── Bouton pointillé (.dash) ───
class WpDash extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const WpDash({Key? key, required this.icon, required this.label, required this.onTap}) : super(key: key);
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.only(top: 12),
      height: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0x47FFFFFF)),
      ),
      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(icon, size: 18, color: Colors.white),
        const SizedBox(width: 8),
        Text(label, style: tpText(size: 13.5 * wpFs, w: FontWeight.w700)),
      ]),
    ),
  );
}

// ─── Carte RIB / numéro (.ribc) ───
class WpCopyCard extends StatelessWidget {
  final String label;
  final String value;
  final String sub;
  final double size;
  final VoidCallback onCopy;
  final VoidCallback onShare;
  const WpCopyCard(
      {Key? key, required this.label, required this.value, required this.sub, required this.onCopy, required this.onShare, this.size = 16})
      : super(key: key);
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(top: 16),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: tpCard, borderRadius: BorderRadius.circular(16), border: Border.all(color: tpLine)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      TpLab(label),
      const SizedBox(height: 8),
      SelectableText(value,
          style: tpText(size: size * wpFs, w: FontWeight.w800)
              .copyWith(letterSpacing: 0.3, decoration: TextDecoration.underline, decorationColor: Colors.white)),
      const SizedBox(height: 8),
      Text(sub, style: tpText(size: 12.5 * wpFs, color: tpMuted)),
      const SizedBox(height: 12),
      Row(children: [
        WpObtn(icon: WpI.copy, label: l10n.wpCopy, onTap: onCopy),
        const SizedBox(width: 8),
        WpObtn(icon: WpI.share, label: l10n.wpShare, onTap: onShare),
      ]),
    ]),
  );
}

class WpObtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;
  const WpObtn({Key? key, required this.icon, required this.label, required this.onTap, this.color = Colors.white})
      : super(key: key);
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10), border: Border.all(color: color.withOpacity(0.45))),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 7),
        Text(label, style: tpText(size: 13 * wpFs, w: FontWeight.w800, color: color)),
      ]),
    ),
  );
}

// ─── Points + clavier PIN (.dots / .keys) ───
class WpDots extends StatelessWidget {
  final int filled;
  const WpDots(this.filled, {Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: List.generate(
      4,
          (i) => Container(
        width: 16,
        height: 16,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: i < filled ? Colors.white : Colors.transparent,
          border: Border.all(color: Colors.white, width: 2),
        ),
      ),
    ),
  );
}

class WpKeypad extends StatelessWidget {
  final ValueChanged<String> onKey;
  const WpKeypad({Key? key, required this.onKey}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    const keys = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '', '0', '⌫'];
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 2.1,
      mainAxisSpacing: 6,
      crossAxisSpacing: 6,
      children: [
        for (final k in keys)
          k.isEmpty
              ? const SizedBox()
              : InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => onKey(k),
            child: Center(child: Text(k, style: tpText(size: 24 * wpFs, w: FontWeight.w600))),
          ),
      ],
    );
  }
}

/// Feuille « Code PIN » pour valider une opération → renvoie le PIN ou null.
/// [onForgot] : lien « Code PIN oublié ? »
Future<String?> wpPinSheet(BuildContext context, {required double amount, VoidCallback? onForgot, String? error}) {
  return showTpSheet<String>(context, builder: (ctx) {
    String pin = '';
    return StatefulBuilder(builder: (ctx, setS) {
      void key(String k) {
        setS(() {
          if (k == '⌫') {
            if (pin.isNotEmpty) pin = pin.substring(0, pin.length - 1);
          } else if (pin.length < 4) {
            pin += k;
          }
        });
        if (pin.length == 4) {
          Future.delayed(const Duration(milliseconds: 320), () {
            if (Navigator.of(ctx).canPop()) Navigator.of(ctx).pop(pin);
          });
        }
      }

      return Column(mainAxisSize: MainAxisSize.min, children: [
        TpTitle(l10n.wpPinCode, size: 18, align: TextAlign.center),
        const SizedBox(height: 8),
        Text.rich(
          TextSpan(children: [
            TextSpan(text: l10n.wpEnterPinToValidate),
            TextSpan(text: tpMad(amount), style: tpText(w: FontWeight.w800)),
            const TextSpan(text: '.'),
          ]),
          textAlign: TextAlign.center,
          style: tpText(size: 14 * wpFs, color: tpMuted),
        ),
        if (error != null && error.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(error, textAlign: TextAlign.center, style: tpText(size: 13 * wpFs, color: const Color(0xFFFFB3AC))),
        ],
        const SizedBox(height: 12),
        WpDots(pin.length),
        const SizedBox(height: 10),
        WpKeypad(onKey: key),
        if (onForgot != null)
          TpCta2(
            label: l10n.wpForgotPinQ,
            onTap: () {
              Navigator.pop(ctx);
              onForgot();
            },
          ),
      ]);
    });
  });
}

void wpCopy(BuildContext context, String value, String toast) {
  Clipboard.setData(ClipboardData(text: value));
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(toast), behavior: SnackBarBehavior.floating));
}

/// Interrupteur (.sw)
class WpSwitch extends StatelessWidget {
  final bool on;
  const WpSwitch(this.on, {Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 200),
    width: 46,
    height: 28,
    padding: const EdgeInsets.all(3),
    alignment: on ? Alignment.centerRight : Alignment.centerLeft,
    decoration: BoxDecoration(color: on ? wpGreen : const Color(0x2EFFFFFF), borderRadius: BorderRadius.circular(14)),
    child: Container(width: 22, height: 22, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
  );
}