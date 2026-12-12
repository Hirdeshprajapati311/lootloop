import 'package:lootloop_app/core/theme/app_colors.dart';
import 'package:lootloop_app/models/auction_product.dart';
import 'package:material_ui/material_ui.dart';

class CheckoutProductCard extends StatelessWidget {
  final AuctionProduct product;
  const CheckoutProductCard({super.key, required this.product});
  @override
  Widget build(BuildContext context) {
    final Color cardColor = Color(0xFF171721);

    return Container(
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [_buildProduct(), SizedBox(height: 10), _buildMerchent()],
      ),
    );
  }

  Widget _buildMerchent() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Text.rich(
            TextSpan(
              children: [
                WidgetSpan(
                  child: Padding(
                    padding: EdgeInsets.only(right: 6.0),
                    child: Icon(
                      Icons.storefront_outlined,
                      size: 20,
                      color: Colors.purpleAccent,
                    ),
                  ),
                ),
                TextSpan(text: 'CyberLoot India'),
                TextSpan(text: " "),
                TextSpan(text: "(Bengaluru)"),
              ],
            ),
          ),

          Text.rich(
            TextSpan(
              children: [
                WidgetSpan(
                  child: Padding(
                    padding: EdgeInsets.only(right: 6.0),
                    child: Icon(
                      Icons.star,
                      size: 20,
                      color: Colors.orangeAccent,
                    ),
                  ),
                ),
                TextSpan(text: '4.9'),
              ],
            ),
          ),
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
            product.images[0],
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
                product.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '₹ ', // Includes a small space after the symbol
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFFB39DDB), // Soft purple accent
                          ),
                        ),
                        TextSpan(
                          text: '68,500',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFF3F3F8), // Crisp off-white
                          ),
                        ),
                      ],
                    ),
                  ),

                  Badge(
                    label: Text(
                      "WON LOT",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    textColor: Colors.green,
                    backgroundColor: Colors.green.withValues(alpha: 0.25),
                    largeSize: 22,
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
