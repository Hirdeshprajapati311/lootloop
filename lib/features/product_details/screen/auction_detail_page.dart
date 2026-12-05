import 'package:lootloop_app/core/theme/app_colors.dart';
import 'package:lootloop_app/features/product_details/widgets/bid_action_bar.dart';
import 'package:lootloop_app/features/product_details/widgets/bid_activity.dart';
import 'package:lootloop_app/features/product_details/widgets/bid_summary_card.dart';
import 'package:lootloop_app/features/product_details/widgets/delivery_and_escrow_card.dart';
import 'package:lootloop_app/features/product_details/widgets/item_specification_card.dart';
import 'package:lootloop_app/features/product_details/widgets/merchant_card.dart';
import 'package:lootloop_app/features/product_details/widgets/product_detail_head.dart';
import 'package:lootloop_app/models/auction_product.dart';
import 'package:lootloop_app/models/merchant.dart';
import 'package:material_ui/material_ui.dart';

class AuctionDetailPage extends StatelessWidget {
  final AuctionProduct item;
  const AuctionDetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        // Back arrow is automatic — no `leading` needed
        titleSpacing: 0, // tighten space between back arrow and title
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 24,
              child: Image.asset(
                'assets/images/lootloop_logo.png',
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              "Product Details",
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
        actions: [
          // Three-dot menu
          IconButton(
            icon: const Icon(Icons.more_vert, color: AppColors.textPrimary),
            onPressed: () {
              // show bottom sheet / popup menu
            },
          ),
          // Profile circle
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () {
                // open profile
              },
              child: const CircleAvatar(
                radius: 16,
                child: Icon(Icons.person, size: 18, color: Colors.white),
              ),
            ),
          ),
        ],
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            children: [
              ProductDetailHead(item: item),
              SizedBox(height: 30),
              BidSummaryCard(item: item),
              SizedBox(height: 30),
              BidActivity(
                onViewAll: () {
                  debugPrint('should open bid activity');
                },
              ),
              SizedBox(height: 30),
              ItemSpecificationsCard(item: item),
              SizedBox(height: 30),
              MerchantCard(merchant: featuredMerchant),
              SizedBox(height: 30),
              DeliveryAndEscrowCard(),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BidActionBar(
        item: item,
        onPlaceBid: (amount) {
          debugPrint('Placing bid: ₹$amount');
        },
        onInstantBuy: () {
          debugPrint('instant buy tapped');
        },
      ),
    );
  }
}
