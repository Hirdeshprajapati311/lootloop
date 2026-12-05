import 'package:material_ui/material_ui.dart';

class EscrowVaultCard extends StatelessWidget {
  final String availableBalance;
  final String lockedBalance;
  final VoidCallback? onDeposit;
  final VoidCallback? onWithdraw;

  const EscrowVaultCard({
    super.key,
    this.availableBalance = "₹14,250",
    this.lockedBalance = "₹32,800",
    this.onDeposit,
    this.onWithdraw,
  });

  Widget _vaultIcon() {
    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: const Color(0xFF873EFF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(
        Icons.account_balance_wallet_outlined,
        color: Colors.white,
        size: 22,
      ),
    );
  }

  Widget _autoHoldBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        "AUTO-HOLD",
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.6,
          color: Colors.white.withValues(alpha: 0.85),
        ),
      ),
    );
  }

  Widget _balanceItem({
    required String title,
    required String amount,
    bool alignRight = false,
  }) {
    return Expanded(
      child: Column(
        crossAxisAlignment:
            alignRight ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 2),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment:
                alignRight ? Alignment.centerRight : Alignment.centerLeft,
            child: Text(
              amount,
              style: TextStyle(
                fontSize: alignRight ? 23 : 29,
                fontWeight: FontWeight.w900,
                color: alignRight ? const Color(0xFFFFB27D) : Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _vaultButton({
    required IconData icon,
    required String label,
    required VoidCallback? onTap,
    required bool primary,
  }) {
    return Expanded(
      child: Material(
        color: primary ? const Color(0xFFFF7900) : const Color(0xFF343640),
        borderRadius: BorderRadius.circular(30),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(30),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 20,
                  color: primary ? const Color(0xFF5728A2) : Colors.white,
                ),
                const SizedBox(width: 7),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: primary ? const Color(0xFF5728A2) : Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(23),
        color: const Color(0xFF20212B),
        border: Border.all(color: Colors.white.withValues(alpha: 0.035)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(23),
        child: Stack(
          children: [
            // Purple glow on bottom-right
            Positioned(
              right: -90,
              bottom: -110,
              child: Container(
                width: 260,
                height: 230,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF6C2DBD).withValues(alpha: 0.30),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            // Orange glow near deposit button
            Positioned(
              left: -65,
              bottom: -110,
              child: Container(
                width: 220,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFFFF7900).withValues(alpha: 0.15),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            // Card content
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header
                  Row(
                    children: [
                      _vaultIcon(),
                      const SizedBox(width: 11),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Escrow Vault",
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Row(
                              children: [
                                Container(
                                  width: 7,
                                  height: 7,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF4AD9B2),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 5),
                                const Flexible(
                                  child: Text(
                                    "Protected by LootGuard",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Color(0xFF59D9B8),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 5),
                      _autoHoldBadge(),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // Balance section
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _balanceItem(
                        title: "Available Balance",
                        amount: availableBalance,
                      ),
                      const SizedBox(width: 8),
                      _balanceItem(
                        title: "Locked in Escrow",
                        amount: lockedBalance,
                        alignRight: true,
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // Action buttons
                  Row(
                    children: [
                      _vaultButton(
                        icon: Icons.add_circle_outline,
                        label: "Deposit",
                        onTap: onDeposit,
                        primary: true,
                      ),
                      const SizedBox(width: 10),
                      _vaultButton(
                        icon: Icons.account_balance_outlined,
                        label: "Withdraw UPI",
                        onTap: onWithdraw,
                        primary: false,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
