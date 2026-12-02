import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';
import '../../models/trending_drop_item.dart';

class TrendingDropCard extends StatelessWidget {
  final TrendingDropItem item;
  final VoidCallback? onGetDrop;

  const TrendingDropCard({super.key, required this.item, this.onGetDrop});

  String formatPrice(int amount) {
    final number = amount.toString();

    if (number.length <= 3) return number;

    final lastThree = number.substring(number.length - 3);
    final remaining = number.substring(0, number.length - 3);

    final buffer = StringBuffer();

    for (int i = 0; i < remaining.length; i++) {
      buffer.write(remaining[i]);

      if ((remaining.length - i - 1) % 2 == 0 && i != remaining.length - 1) {
        buffer.write(',');
      }
    }

    return '${buffer.toString()},$lastThree';
  }

  Widget buildBadge({required String text, required Color color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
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

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image and Badges
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  item.image,
                  width: double.infinity,
                  height: 135,
                  fit: BoxFit.cover,
                ),
              ),

              // BUY NOW Badge
              Positioned(
                top: 7,
                left: 7,
                child: buildBadge(
                  text: 'BUY NOW',
                  color: const Color(0xFF813BEB),
                ),
              ),

              // Rating Badge
              if (item.rating != null)
                Positioned(
                  top: 7,
                  right: 7,
                  child: buildBadge(
                    text: '★ ${item.rating!.toStringAsFixed(1)}',
                    color: const Color(0xE6202026),
                  ),
                ),

              // Discount Badge
              if (item.discount != null)
                Positioned(
                  bottom: 7,
                  left: 7,
                  child: buildBadge(
                    text: item.discount!,
                    color: const Color(0xFFF47716),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 8),

          // Product Title
          Text(
            item.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 2),

          // Seller
          Text(
            item.seller,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 10,
            ),
          ),

          const SizedBox(height: 6),

          // Price
          Row(
            children: [
              Flexible(
                child: Text(
                  '₹${formatPrice(item.price)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),

              if (item.originalPrice != null) ...[
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    '₹${formatPrice(item.originalPrice!)}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 9,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                ),
              ],
            ],
          ),

          const Spacer(),

          // Get Drop Button
          SizedBox(
            width: double.infinity,
            height: 34,
            child: ElevatedButton.icon(
              onPressed: onGetDrop,
              icon: const Icon(Icons.shopping_bag_outlined, size: 15),
              label: const Text(
                'Get Drop',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.background,
                foregroundColor: AppColors.textPrimary,
                elevation: 0,
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
