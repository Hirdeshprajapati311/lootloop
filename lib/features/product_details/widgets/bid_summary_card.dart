import 'package:lootloop_app/models/auction_product.dart';
import 'package:material_ui/material_ui.dart';

class BidSummaryCard extends StatelessWidget {
  final AuctionProduct item;

  const BidSummaryCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final bidDifference = item.nextMinimumBid - item.currentBid;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF242230), Color(0xFF30243E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF51405F).withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        children: [
          // BID AMOUNTS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _bidAmount(
                label: 'Current Highest Bid',
                amount: item.currentBid,
                color: Colors.white,
                icon: Icons.trending_up,
              ),

              _bidAmount(
                label: 'Next Minimum Bid',
                amount: item.nextMinimumBid,
                color: const Color(0xFFC69AFF),
                subtitle: '+₹$bidDifference STEP',
                alignEnd: true,
              ),
            ],
          ),

          // RESERVE STATUS
          const Row(
            children: [
              Icon(Icons.check_circle, color: Color(0xFF35D9A5), size: 14),
              SizedBox(width: 5),
              Text(
                'RESERVE PRICE MET ✓',
                style: TextStyle(
                  color: Color(0xFF35D9A5),
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          // BID ACTIVITY
          Row(
            children: [
              const Icon(Icons.gavel_rounded, color: Colors.white, size: 18),
              const SizedBox(width: 5),

              Text(
                '${item.totalBids} Bids',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(width: 4),

              Text(
                'placed by ${item.totalBidders} bidders',
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),

              const Spacer(),

              const Text(
                'Heated Battle',
                style: TextStyle(
                  color: Color(0xFFFF966B),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // GRADIENT PROGRESS BAR
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: 0.8,
              minHeight: 6,
              backgroundColor: const Color(0xFF403947),
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFFFF966B),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bidAmount({
    required String label,
    required int amount,
    required Color color,
    IconData? icon,
    String? subtitle,
    bool alignEnd = false,
  }) {
    return Column(
      crossAxisAlignment:
          alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: const TextStyle(color: Color(0xFFC5B7D9), fontSize: 13),
            ),
            if (icon != null) ...[
              const SizedBox(width: 4),
              Icon(icon, color: const Color(0xFF35D9A5), size: 14),
            ],
          ],
        ),

        const SizedBox(height: 1),

        Text(
          '₹$amount',
          style: TextStyle(
            color: color,
            fontSize: 26,
            fontWeight: FontWeight.w900,
          ),
        ),

        if (subtitle != null)
          Text(
            subtitle,
            style: const TextStyle(
              color: Color(0xFFA88ACF),
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
      ],
    );
  }
}
