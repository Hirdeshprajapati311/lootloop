import 'package:material_ui/material_ui.dart';

class PriceDetailsCard extends StatelessWidget {
  final double winningBid;
  final double escrowFee;
  final double inspectionFee;
  final double discount;
  final String couponCode;

  const PriceDetailsCard({
    super.key,
    required this.winningBid,
    required this.escrowFee,
    required this.inspectionFee,
    required this.discount,
    this.couponCode = 'FIRSTDROP',
  });

  static const Color cardColor = Color(0xFF20202B);
  static const Color innerColor = Color(0xFF292934);
  static const Color mutedText = Color(0xFFB6B4C2);
  static const Color green = Color(0xFF4ED6B0);
  static const Color purple = Color(0xFFC5B1FF);

  String formatPrice(double value) {
    return '₹${value.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (match) => '${match[1]},')}';
  }

  Widget priceRow({
    required String title,
    required String amount,
    Color amountColor = Colors.white,
    bool free = false,
    bool strikeThrough = false,
    Widget? leading,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          if (leading != null) ...[leading, const SizedBox(width: 5)],
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: mutedText,
                fontSize: 13,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              color: free ? green : amountColor,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              decoration:
                  strikeThrough
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
              decorationColor: mutedText,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = winningBid + escrowFee - discount;
    final saved = inspectionFee + discount;

    return Container(
      padding: const EdgeInsets.all(16),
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
              const Expanded(
                child: Text(
                  'Price Details',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                "COUPON '$couponCode' APPLIED",
                style: const TextStyle(
                  color: purple,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),

          const SizedBox(height: 13),

          // Winning bid
          priceRow(
            title: 'Winning Bid (Lot #409)',
            amount: formatPrice(winningBid),
          ),

          // Escrow fee
          priceRow(
            title: 'Marketplace Escrow Fee (2%)',
            amount: formatPrice(escrowFee),
          ),

          // Inspection
          priceRow(
            title: 'Vault Authenticity Inspection',
            amount: formatPrice(inspectionFee),
            strikeThrough: true,
            free: true,
            leading: const Icon(Icons.verified, color: green, size: 14),
          ),

          // Insured transit
          priceRow(
            title: 'Insured Transit & Escrow Shield',
            amount: 'FREE',
            free: true,
          ),

          // Discount
          priceRow(
            title: 'Welcome Drop Discount',
            amount: '- ${formatPrice(discount)}',
            amountColor: green,
            leading: const Icon(Icons.sell_outlined, color: green, size: 15),
          ),

          const SizedBox(height: 10),

          // Total
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: innerColor,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Total Amount',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'You saved ${formatPrice(saved)} overall',
                        style: const TextStyle(color: green, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                Text(
                  formatPrice(total),
                  style: const TextStyle(
                    color: purple,
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
