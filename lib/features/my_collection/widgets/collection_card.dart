import 'package:lootloop_app/features/my_collection/widgets/product_summary.dart';
import 'package:material_ui/material_ui.dart';

class CollectionCard extends StatelessWidget {
  final CollectionEntry entry;

  const CollectionCard({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF171721),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Dynamic information
          _buildDetails(),

          const SizedBox(height: 12),

          // Product information
          _buildProduct(),

          const SizedBox(height: 12),

          // Dynamic actions
          _buildActions(),
        ],
      ),
    );
  }

  Widget _buildProduct() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(
            entry.product.image,
            width: 85,
            height: 85,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 85,
                height: 85,
                color: const Color(0xFF292938),
                child: const Icon(
                  Icons.image_not_supported_outlined,
                  color: Colors.white54,
                ),
              );
            },
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                entry.product.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              if (entry.product.productInfo != null)
                Text(
                  entry.product.productInfo!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white54, fontSize: 11),
                ),

              const SizedBox(height: 5),

              if (entry.product.condition != null)
                Text(
                  '● ${entry.product.condition}',
                  style: const TextStyle(
                    color: Color(0xFF34D399),
                    fontSize: 11,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetails() {
    return switch (entry) {
      ActiveListingEntry e => _detailRow(
        'LIVE AUCTION',
        '${e.totalBids} Bids  •  Highest ₹${e.highestBid}',
        const Color(0xFFFF9F43),
      ),

      OutbidEntry e => _detailRow(
        'OUTBID ALERT',
        'Previous ₹${e.previousBid}  •  Current ₹${e.currentBid}',
        const Color(0xFFEF4444),
      ),

      WonEntry e => _detailRow(
        'AUCTION WON',
        'Hammer: ₹${e.hammerPrice}  •  ${e.deliveryStatus}',
        const Color(0xFF34D399),
      ),

      FixedPriceEntry e => _detailRow(
        'FIXED PRICE',
        '₹${e.price}  •  ${e.offers} Offers',
        const Color(0xFF8B5CF6),
      ),

      WatchListEntry e => switch (e.details) {
        AuctionWatchDetails d => _detailRow(
          'WATCHING AUCTION',
          '₹${d.currentBid}  •  ${d.totalBids} Bids',
          const Color(0xFF8B5CF6),
        ),

        FixedPriceWatchDetails d => _detailRow(
          'SAVED DROP',
          'Price: ₹${d.price}',
          const Color(0xFF8B5CF6),
        ),
      },

      SoldEntry e => _detailRow(
        'SOLD VAULT',
        '₹${e.price}  •  ${e.paymentStatus.name.toUpperCase()}',
        const Color(0xFF34D399),
      ),
    };
  }

  Widget _detailRow(String title, String subtitle, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: color,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Flexible(
            child: Text(
              subtitle,
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white70, fontSize: 10),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActions() {
    final actions = switch (entry) {
      ActiveListingEntry() => ['Live View', 'Manage Auction'],
      OutbidEntry() => ['View Details', 'Counter Bid'],
      WonEntry() => ['Track Order', 'View Receipt'],
      FixedPriceEntry() => ['Edit Listing', 'Review Offers'],
      WatchListEntry() => ['View Product', 'Remove Saved'],
      SoldEntry() => ['View Sale', 'Payout Details'],
    };

    return Row(
      children: [
        Expanded(child: _actionButton(actions[0], const Color(0xFF292938))),
        const SizedBox(width: 8),
        Expanded(child: _actionButton(actions[1], const Color(0xFF8B5CF6))),
      ],
    );
  }

  Widget _actionButton(String title, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 11),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(9),
      ),
      alignment: Alignment.center,
      child: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
