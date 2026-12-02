import 'package:material_ui/material_ui.dart';
import 'package:lootloop_app/models/auction_item.dart';
import '../../../../core/theme/app_colors.dart';

class AuctionCard extends StatelessWidget {
  final AuctionTimeLimitedItem item;

  const AuctionCard({super.key, required this.item});

  static String formatIndianCurrency(int amount) {
    String number = amount.toString();

    if (number.length <= 3) return number;

    String lastThree = number.substring(number.length - 3);
    String remaining = number.substring(0, number.length - 3);

    final buffer = StringBuffer();

    for (int i = 0; i < remaining.length; i++) {
      buffer.write(remaining[i]);

      if ((remaining.length - i - 1) % 2 == 0 && i != remaining.length - 1) {
        buffer.write(',');
      }
    }

    return '${buffer.toString()},$lastThree';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 224,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  item.image,
                  width: double.infinity,
                  height: 130,
                  fit: BoxFit.cover,
                ),
              ),

              // Countdown Timer
              Positioned(
                top: 7,
                left: 7,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xE619191F),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFF7777),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        item.remainingTime,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Bid Count
              Positioned(
                right: 7,
                bottom: 7,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xCC19191F),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${item.bidsCount} bids',
                    style: const TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Product Title
          Text(
            item.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 2),

          // Product Subtitle
          Text(
            item.subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 11,
            ),
          ),

          const Spacer(),

          // Current Bid Label
          const Text(
            'CURRENT BID',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 9,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),

          const SizedBox(height: 2),

          // Bid Amount + Hammer Icon
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '₹${formatIndianCurrency(item.currentBid)}',
                style: const TextStyle(
                  color: AppColors.primaryOrange,
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                ),
              ),

              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.background,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.gavel_rounded,
                  color: AppColors.primaryOrange,
                  size: 17,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
