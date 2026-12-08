import 'package:material_ui/material_ui.dart';

// Bid model
class BidEntry {
  final String initials;
  final String bidderName;
  final String amount;
  final String timeAgo;
  final String bidType;
  final bool isWinning;

  const BidEntry({
    required this.initials,
    required this.bidderName,
    required this.amount,
    required this.timeAgo,
    required this.bidType,
    this.isWinning = false,
  });
}

class LiveBidFeed extends StatelessWidget {
  final List<BidEntry> bids;
  final bool isStreaming;
  final String reservePrice;
  final bool reserveUnlocked;

  const LiveBidFeed({
    super.key,
    required this.bids,
    this.isStreaming = true,
    this.reservePrice = "₹8,50,000",
    this.reserveUnlocked = true,
  });

  // Section heading
  Widget _heading() {
    return Row(
      children: [
        const Icon(Icons.gavel_rounded, color: Color(0xFFC9A7FF), size: 17),
        const SizedBox(width: 7),
        const Text(
          "Live Bid Feed",
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
        ),
        const Spacer(),
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(
            color: isStreaming ? const Color(0xFF55DDB5) : Colors.grey,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 5),
        Text(
          isStreaming ? "Streaming" : "Paused",
          style: const TextStyle(color: Colors.white60, fontSize: 11),
        ),
      ],
    );
  }

  // Individual bid item
  Widget _bidItem(BidEntry bid) {
    final winningColor = const Color(0xFF55DDB5);

    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 11),
      decoration: BoxDecoration(
        color:
            bid.isWinning ? const Color(0xFF292A36) : const Color(0xFF20212B),
        borderRadius: BorderRadius.circular(13),
        border:
            bid.isWinning
                ? Border.all(color: winningColor.withValues(alpha: 0.10))
                : null,
      ),
      child: Row(
        children: [
          // Bidder avatar
          Container(
            width: 29,
            height: 29,
            decoration: BoxDecoration(
              color:
                  bid.isWinning
                      ? const Color(0xFF51346E)
                      : const Color(0xFF353641),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              bid.initials,
              style: TextStyle(
                color: bid.isWinning ? const Color(0xFFD7B5FF) : Colors.white70,
                fontSize: 10,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),

          const SizedBox(width: 10),

          // Bidder information
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        bid.bidderName,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),

                    if (bid.isWinning) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(
                            0xFF075C4B,
                          ).withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: const Text(
                          "WINNING",
                          style: TextStyle(
                            color: Color(0xFF55DDB5),
                            fontSize: 8,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),

                const SizedBox(height: 3),

                Text(
                  "${bid.timeAgo} • ${bid.bidType}",
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.55),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // Bid amount
          Text(
            bid.amount,
            style: TextStyle(
              color: bid.isWinning ? winningColor : const Color(0xFFE2E1E9),
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }

  // Reserve unlocked notification
  Widget _reserveNotice() {
    return Row(
      children: [
        Icon(
          reserveUnlocked
              ? Icons.lock_open_rounded
              : Icons.lock_outline_rounded,
          color: reserveUnlocked ? const Color(0xFF55DDB5) : Colors.white54,
          size: 15,
        ),
        const SizedBox(width: 7),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: const TextStyle(color: Colors.white60, fontSize: 11),
              children: [
                const TextSpan(text: "System: Reserve price of "),
                TextSpan(
                  text: reservePrice,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                TextSpan(
                  text:
                      reserveUnlocked
                          ? " was unlocked!"
                          : " has not been unlocked.",
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _heading(),

        const SizedBox(height: 12),

        ...bids.map(_bidItem),

        const SizedBox(height: 4),

        _reserveNotice(),
      ],
    );
  }
}

final sampleBids = [
  BidEntry(
    initials: "RM",
    bidderName: "Rajesh_Mumbai",
    amount: "₹9,80,000",
    timeAgo: "Just now",
    bidType: "Mobile Bid",
    isWinning: true,
  ),
  BidEntry(
    initials: "KD",
    bidderName: "Kavita_Delhi",
    amount: "₹9,70,000",
    timeAgo: "18s ago",
    bidType: "Quick Bid",
  ),
  BidEntry(
    initials: "AB",
    bidderName: "Arjun_BLR",
    amount: "₹9,55,000",
    timeAgo: "35s ago",
    bidType: "Auto Bid",
  ),
];
