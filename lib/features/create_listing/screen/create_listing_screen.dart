import 'package:lootloop_app/core/theme/app_colors.dart';
import 'package:lootloop_app/features/create_listing/widget/auction_economic_card.dart';
import 'package:lootloop_app/features/create_listing/widget/create_listing_action_bar.dart';
import 'package:lootloop_app/features/create_listing/widget/fixed_price_inventory_card.dart';
import 'package:lootloop_app/features/create_listing/widget/item_specification_form.dart';
import 'package:lootloop_app/features/create_listing/widget/logistics_handover_card.dart';
import 'package:lootloop_app/features/create_listing/widget/photo_showcase_section.dart';
import 'package:lootloop_app/features/create_listing/widget/protip_banner.dart';
import 'package:lootloop_app/features/create_listing/widget/sale_fromat_selector.dart';
import 'package:lootloop_app/models/sale_format.dart';
import 'package:material_ui/material_ui.dart';

class CreateListingScreen extends StatefulWidget {
  const CreateListingScreen({super.key});

  @override
  State<CreateListingScreen> createState() => _CreateListingScreenState();
}

class _CreateListingScreenState extends State<CreateListingScreen> {
  SaleFormat _saleFormat = SaleFormat.liveAuction;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        titleSpacing: 0,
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
              "Create Listing",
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
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const PhotoShowcaseSection(),
              const SizedBox(height: 12),
              const ProTipBanner(),
              const SizedBox(height: 16),

              const ItemSpecificationsForm(),
              const SizedBox(height: 16),

              SaleFormatSelector(
                initialValue: _saleFormat,
                onChanged: (format) {
                  setState(() {
                    _saleFormat = format;
                  });
                },
              ),

              const SizedBox(height: 16),

              if (_saleFormat == SaleFormat.liveAuction)
                const AuctionEconomicsCard()
              else
                const FixedPriceInventoryCard(),
              const SizedBox(height: 16),

              LogisticsHandoverCard(
                onChanged: (logistics) {
                  debugPrint('Insured: ${logistics.insuredCourier}');
                  debugPrint(
                    'Free shipping: ${logistics.sellerSponsorsFreeShipping}',
                  );
                },
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CreateListingActionBar(
        onSaveDraft: () {
          debugPrint('Save listing as draft');
        },
        onPreviewPublish: () {
          debugPrint('Open listing preview');
        },
      ),
    );
  }
}
