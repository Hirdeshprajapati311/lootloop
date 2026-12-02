import 'package:lootloop_app/features/explore/widgets/explore_filter_bar.dart';
import 'package:lootloop_app/features/explore/widgets/product_grid.dart';
import 'package:lootloop_app/features/home/widgets/home_header.dart';
import 'package:lootloop_app/features/explore/widgets/recent_search.dart';
import 'package:material_ui/material_ui.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          // All screens inside
          children: [
            HomeHeader(),
            SizedBox(height: 16),
            RecentSearch(),
            SizedBox(height: 16),
            ExploreFilterSection(
              resultCount: 86,
              categoryLabel: "Auction & Store",
            ),
            SizedBox(height: 16),
            ProductGrid(),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
