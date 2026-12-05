import 'package:lootloop_app/core/theme/app_colors.dart';
import 'package:lootloop_app/models/bidder.dart';
import 'package:material_ui/material_ui.dart';

class BidActivity extends StatelessWidget {
  final VoidCallback? onViewAll;

  const BidActivity({super.key, this.onViewAll});

  @override
  Widget build(BuildContext context) {
    // Create a copy so we don't modify the original bidders list.
    // Highest bid comes first.
    final sortedBidders = [...bidders]
      ..sort((a, b) => b.bidAmount.compareTo(a.bidAmount));

    // Only display the top 3 bidders.
    final topBidders = sortedBidders.take(3).toList();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          // HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.history, size: 23, color: Colors.purple[100]),
                  const SizedBox(width: 8),
                  const Text(
                    'Bid Activity',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),

              InkWell(
                onTap: onViewAll,
                borderRadius: BorderRadius.circular(10),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 6,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'View All 24 Bids',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.purple[100],
                        ),
                      ),
                      Icon(
                        Icons.chevron_right,
                        size: 20,
                        color: Colors.purple[100],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // TOP 3 BIDDERS
          ...topBidders.asMap().entries.map((entry) {
            final index = entry.key;
            final bidder = entry.value;

            return Padding(
              padding: EdgeInsets.only(
                bottom: index == topBidders.length - 1 ? 0 : 10,
              ),
              child: _bidByPerson(bidder, isLeading: index == 0),
            );
          }),
        ],
      ),
    );
  }

  Widget _bidByPerson(Bidder bidder, {required bool isLeading}) {
    // Generate initials from the bidder's name.
    final nameParts = bidder.bidderName.trim().split(' ');

    final initials =
        nameParts
            .where((part) => part.isNotEmpty)
            .take(2)
            .map((part) => part[0].toUpperCase())
            .join();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // AVATAR
          CircleAvatar(
            radius: 19,
            backgroundColor:
                isLeading ? const Color(0xFF51466A) : const Color(0xFF383A44),
            child: Text(
              initials,
              style: TextStyle(
                color: isLeading ? const Color(0xFFD2B9FF) : Colors.white70,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),

          const SizedBox(width: 12),

          // BIDDER DETAILS
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        bidder.bidderName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                    ),

                    if (isLeading) ...[
                      const SizedBox(width: 7),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF087D5B),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'LEADING',
                          style: TextStyle(
                            color: Color(0xFF62F0BD),
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),

                const SizedBox(height: 3),

                Text(
                  '${bidder.location} • ${bidder.bidTime} mins ago',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white60, fontSize: 12),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // BID AMOUNT
          Text(
            '₹${bidder.bidAmount}',
            textAlign: TextAlign.end,
            style: TextStyle(
              color: isLeading ? Colors.white : const Color(0xFFD1C9DC),
              fontWeight: FontWeight.bold,
              fontSize: 17,
            ),
          ),
        ],
      ),
    );
  }
}
