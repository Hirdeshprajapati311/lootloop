import 'package:lootloop_app/core/theme/app_colors.dart';
import 'package:lootloop_app/models/explore_item.dart';
import 'package:material_ui/material_ui.dart';

class ProductCard extends StatelessWidget {
  final ExploreItem item;
  const ProductCard({super.key, required this.item});

  Widget statusBadge({required BidCondition condition}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.15),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,

        children: [
          Icon(condition.icon, color: condition.color, size: 14),
          const SizedBox(width: 8),
          Text(
            condition.label,
            style: TextStyle(
              color: condition.color,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget timeBadge({required ExploreItem item}) {
    if (item.remainingTime == null) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primaryOrange.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, color: Colors.red, size: 6),
          const SizedBox(width: 5),
          Text(
            "${item.remainingTime} LEFT",
            style: TextStyle(
              color: AppColors.primaryOrange,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget bidsBadge({required ExploreItem item}) {
    if (item.totalBids == null) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.gavel_rounded, color: AppColors.textSecondary, size: 13),
          const SizedBox(width: 5),
          Text(
            "${item.totalBids} BIDS",
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget tagBadge({required Tag tag}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: tag.tagColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tag.tagColor.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (tag.tagIcon != null) ...[
            Icon(tag.tagIcon, color: tag.tagColor, size: 13),
            const SizedBox(width: 4),
          ],
          Text(
            tag.tagName,
            style: TextStyle(
              color: tag.tagColor,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isBid = item.type == AuctionType.bid;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // IMAGE SECTION
          AspectRatio(
            aspectRatio: 0.95,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(item.image, fit: BoxFit.cover),

                // TOP LEFT BADGE
                Positioned(
                  top: 8,
                  left: 8,
                  child: isBid ? timeBadge(item: item) : fixedPriceBadge(),
                ),

                // FAVOURITE ICON
                Positioned(
                  top: 5,
                  right: 5,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.45),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.favorite_border,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ),

                // BOTTOM LEFT
                if (isBid && item.totalBids != null)
                  Positioned(bottom: 8, left: 8, child: bidsBadge(item: item)),

                if (!isBid && item.deliveryTag != null)
                  Positioned(
                    bottom: 8,
                    left: 8,
                    child: tagBadge(tag: item.deliveryTag!),
                  ),

                if (!isBid && item.size != null)
                  Positioned(bottom: 8, left: 8, child: sizeBadge(item.size!)),

                // BOTTOM RIGHT
                if (isBid && item.condition != null)
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: statusBadge(condition: item.condition!),
                  ),
              ],
            ),
          ),

          // DETAILS SECTION
          Padding(
            padding: const EdgeInsets.all(9),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // PRODUCT TITLE
                Text(
                  item.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 4),

                // SELLER AND RATING
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.seller,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white70,
                        ),
                      ),
                    ),

                    if (item.rating != null) ...[
                      const Icon(
                        Icons.star,
                        color: Color(0xFFB69AFF),
                        size: 12,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        item.rating!.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ],
                ),

                const SizedBox(height: 18),

                // PRICE LABEL
                Text(
                  isBid
                      ? "CURRENT BID"
                      : item.originalPrice != null
                      ? "₹${item.originalPrice}"
                      : "INSTANT BUY",
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: Colors.white54,
                    decoration:
                        !isBid && item.originalPrice != null
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                  ),
                ),
                const SizedBox(height: 2),

                // PRICE AND ACTION ICON
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "₹${item.price}",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color:
                                  isBid
                                      ? Colors.white
                                      : const Color(0xFF00D99A),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Icon(
                      isBid ? Icons.gavel_rounded : Icons.shopping_bag_outlined,
                      color:
                          isBid
                              ? AppColors.primaryOrange
                              : const Color(0xFFB69AFF),
                      size: 19,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // FIXED PRICE BADGE
  Widget fixedPriceBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF8B45E8),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        "FIXED PRICE",
        style: TextStyle(
          color: Colors.white,
          fontSize: 9,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // SIZE BADGE
  Widget sizeBadge(String size) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        size,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 9,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
