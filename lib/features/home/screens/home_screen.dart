import 'package:lootloop_app/models/auction_product.dart';
import 'package:material_ui/material_ui.dart';
import 'package:lootloop_app/features/home/widgets/buyer_protection_banner.dart';
import 'package:lootloop_app/features/home/widgets/limitedtime_auction.dart';
import 'package:lootloop_app/features/home/widgets/trending_drops.dart';
import '../widgets/home_header.dart';
import '../widgets/category_selector.dart';
import '../widgets/search_bar.dart';
import '../widgets/featured_auction.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            HomeHeader(),
            SizedBox(height: 12),
            LootLoopSearchBar(),
            SizedBox(height: 14),
            CategorySelector(),
            SizedBox(height: 14),
            FeaturedAuction(item: featuredAuction),
            SizedBox(height: 16),
            LimitedtimeAuction(),
            SizedBox(height: 16),
            TrendingDrops(),
            SizedBox(height: 24),
            BuyerProtectionBanner(),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
