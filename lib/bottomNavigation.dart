import 'package:flutter/material.dart';
import 'l10n/app_localizations.dart';
import 'ticketplace/tp_ui.dart' show tpFont, tpTitleFont, tpTitleFs;
import 'ticketplace/pay_config.dart';
import 'tp_dialog.dart';

class CustomBottomNavigation extends StatefulWidget {
  final int currentIndex;
  final Function(int) onTap;
  final String token;
  final String? organizationId;

  const CustomBottomNavigation({
    Key? key,
    required this.currentIndex,
    required this.onTap,
    required this.token,
    this.organizationId,
  }) : super(key: key);

  @override
  _CustomBottomNavigationState createState() => _CustomBottomNavigationState();
}

class _CustomBottomNavigationState extends State<CustomBottomNavigation> {
  bool isLoadingWallet = false;

  // Wallet désactivé (enable_baas_wallet = false) → onglet « Portefeuille » retiré
  void _onWalletSetting() {
    if (mounted) setState(() {});
  }

  @override
  void initState() {
    super.initState();
    TpPayConfig.walletSection.addListener(_onWalletSetting);
  }

  @override
  void dispose() {
    TpPayConfig.walletSection.removeListener(_onWalletSetting);
    super.dispose();
  }

  final Color primary = const Color(0xFFA8161F);

  /// l10n helper
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  /// Store → redirige directement vers /boutique (plus de modal de choix)
  void _handleBoutiqueTap(BuildContext context) {
    // Déjà sur le Store : rien à faire
    if (widget.currentIndex == 1) return;

    Navigator.pushNamed(
      context,
      '/boutique',
      arguments: {
        'token': widget.token,
        'organizationId': widget.organizationId,
      },
    );
  }

  Future<void> _handleWalletTap(BuildContext context) async {
    // Déjà sur le Wallet : rien à faire
    if (widget.currentIndex == -1) return;
    if (widget.token.isEmpty) {
      Navigator.pushNamed(context, '/login');
      return;
    }
    setState(() => isLoadingWallet = true);
    // Section Wallet désactivée (enable_baas_wallet = false) → « Bientôt disponible »
    final cfg = await TpPayConfig.quick();
    if (!mounted) return;
    setState(() => isLoadingWallet = false);
    if (!cfg.walletSectionOpen) {
      showComingSoonDialog(context, l10n.wallet);
      return;
    }
    Navigator.pushNamed(
      context,
      '/wallet',
      arguments: {
        'token': widget.token,
        'organizationId': widget.organizationId,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = [
      {'index': 2, 'icon': Icons.home_outlined, 'label': l10n.home},
      {'index': 0, 'icon': Icons.event_outlined, 'label': l10n.events},
      {'index': 1, 'icon': Icons.shopping_bag_outlined, 'label': l10n.store},
      if (TpPayConfig.walletSection.value)
        {
          'index': -1,
          'icon': Icons.account_balance_wallet_outlined,
          'label': l10n.wallet,
        },
      {'index': 3, 'icon': Icons.person_outline, 'label': l10n.profile},
    ];

    return Container(
      height: 66,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: const Color(0xFF280409).withOpacity(0.78),
        border: Border.all(color: Colors.white.withOpacity(0.14)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x73000000),
            blurRadius: 32,
            offset: Offset(0, 12),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Row(
        children: items.map((item) {
          final int index = item['index'] as int;
          // -1 = Wallet (WalletPage passe currentIndex: -1)
          final bool isSelected = widget.currentIndex == index;
          final bool isLoading = isLoadingWallet && index == -1;

          return Expanded(
            child: GestureDetector(
              onTap: isLoadingWallet
                  ? null
                  : () {
                if (index == 1) {
                  _handleBoutiqueTap(context);
                } else if (index == -1) {
                  _handleWalletTap(context);
                } else {
                  widget.onTap(index);
                }
              },
              child: Container(
                height: 54,
                margin: const EdgeInsets.symmetric(horizontal: 2),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (isLoading)
                      const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                          AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    else
                      Icon(
                        item['icon'] as IconData,
                        color: isSelected
                            ? const Color(0xFFFEE15A)
                            : Colors.white.withOpacity(0.7),
                        size: 22,
                      ),
                    const SizedBox(height: 3),
                    Text(
                      item['label'] as String,
                      style: TextStyle(
                        fontSize: 7,
                        fontWeight:
                        isSelected ? FontWeight.w700 : FontWeight.w600,
                        color: isSelected
                            ? const Color(0xFFFEE15A)
                            : Colors.white.withOpacity(0.7),
                        fontFamily: tpFont,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
