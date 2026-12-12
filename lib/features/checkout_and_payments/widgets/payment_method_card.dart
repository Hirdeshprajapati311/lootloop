import 'package:material_ui/material_ui.dart';

enum PaymentMethod { upi, cards, wallet, netBanking, emi }

class PaymentMethodCard extends StatelessWidget {
  final PaymentMethod selectedMethod;
  final ValueChanged<PaymentMethod> onChanged;

  const PaymentMethodCard({
    super.key,
    required this.selectedMethod,
    required this.onChanged,
  });

  static const Color cardColor = Color(0xFF20202B);
  static const Color innerColor = Color(0xFF191923);
  static const Color selectedColor = Color(0xFF292934);
  static const Color purple = Color(0xFF963DF5);
  static const Color mutedText = Color(0xFFAAA9B7);
  static const Color green = Color(0xFF4ED6B0);

  Widget radioIndicator(bool selected) {
    return Container(
      height: 17,
      width: 17,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? Colors.white : const Color(0xFFAAAAAF),
        border:
            selected
                ? Border.all(color: const Color(0xFFBFA5FF), width: 2)
                : null,
      ),
      child:
          selected
              ? const Center(
                child: CircleAvatar(radius: 5, backgroundColor: purple),
              )
              : null,
    );
  }

  Widget badge(String text, {Color color = purple}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 9,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  Widget methodTile({
    required PaymentMethod method,
    required String title,
    required String subtitle,
    required IconData icon,
    Widget? trailing,
    bool highlighted = false,
    Color iconColor = mutedText,
  }) {
    final selected = selectedMethod == method;

    return GestureDetector(
      onTap: () => onChanged(method),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 15),
        decoration: BoxDecoration(
          color: highlighted || selected ? selectedColor : innerColor,
          borderRadius: BorderRadius.circular(11),
          border: selected ? Border.all(color: purple.withOpacity(0.12)) : null,
        ),
        child: Row(
          children: [
            radioIndicator(selected),
            const SizedBox(width: 13),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(color: mutedText, fontSize: 11.5),
                  ),
                ],
              ),
            ),

            trailing ?? Icon(icon, color: iconColor, size: 21),
          ],
        ),
      ),
    );
  }

  Widget buildUpiOption() {
    final selected = selectedMethod == PaymentMethod.upi;

    return GestureDetector(
      onTap: () => onChanged(PaymentMethod.upi),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selectedColor,
          borderRadius: BorderRadius.circular(11),
          border: selected ? Border.all(color: purple.withOpacity(0.12)) : null,
        ),
        child: Column(
          children: [
            Row(
              children: [
                radioIndicator(selected),
                const SizedBox(width: 13),

                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'UPI Instant\nTransfer',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    badge('RECOMMENDED'),
                    const SizedBox(height: 8),
                    const Text(
                      'G   Pe   Pay',
                      style: TextStyle(
                        color: Color(0xFFB9A9D7),
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 4),

            const Padding(
              padding: EdgeInsets.only(left: 30),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'GPay • PhonePe • Paytm • Cred',
                  style: TextStyle(color: mutedText, fontSize: 11.5),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Verified UPI ID
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF11111A),
                borderRadius: BorderRadius.circular(9),
              ),
              child: const Row(
                children: [
                  Icon(Icons.check_circle_outline, color: green, size: 18),
                  SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      'aarav@okaxis',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Text(
                    'VERIFIED VPA',
                    style: TextStyle(
                      color: green,
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.04)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              const Icon(
                Icons.account_balance_wallet_outlined,
                color: green,
                size: 21,
              ),
              const SizedBox(width: 9),

              const Expanded(
                child: Text(
                  'Payment Method',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFF292934),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'INSTANT ESCROW',
                  style: TextStyle(
                    color: Color(0xFFD1D0D9),
                    fontSize: 9,
                    letterSpacing: 0.7,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          // UPI
          buildUpiOption(),

          const SizedBox(height: 10),

          // Cards
          methodTile(
            method: PaymentMethod.cards,
            title: 'Credit / Debit Cards',
            subtitle: 'Visa, Mastercard, RuPay, Amex',
            icon: Icons.credit_card_outlined,
          ),

          const SizedBox(height: 10),

          // Wallet
          methodTile(
            method: PaymentMethod.wallet,
            title: 'LootLoop Wallet',
            subtitle: 'Available Balance: ₹12,400',
            icon: Icons.account_balance_wallet_outlined,
            iconColor: green,
            trailing: badge('INSTANT', color: const Color(0xFF174D43)),
          ),

          const SizedBox(height: 10),

          // Net Banking
          methodTile(
            method: PaymentMethod.netBanking,
            title: 'Net Banking',
            subtitle: 'HDFC, ICICI, SBI, Axis & 40+ banks',
            icon: Icons.account_balance_outlined,
          ),

          const SizedBox(height: 10),

          // EMI
          methodTile(
            method: PaymentMethod.emi,
            title: 'No-Cost EMI',
            subtitle: 'From ₹5,708/mo (Snapmint/Zest)',
            icon: Icons.payments_outlined,
            iconColor: const Color(0xFFFFAD8B),
            trailing: const Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '0% ',
                    style: TextStyle(
                      color: Color(0xFFFFAD8B),
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                  ),
                  TextSpan(
                    text: 'INT',
                    style: TextStyle(color: Color(0xFFFFAD8B), fontSize: 9),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
