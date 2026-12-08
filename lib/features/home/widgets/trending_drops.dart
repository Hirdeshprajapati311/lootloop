import 'package:lootloop_app/features/checkout_and_payments/screens/checkout_screen.dart';
import 'package:lootloop_app/shared/widgets/slide_right_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:lootloop_app/core/theme/app_colors.dart';
import 'package:lootloop_app/models/trending_drop_item.dart';
import 'package:lootloop_app/shared/widgets/section_header.dart';
import 'package:lootloop_app/shared/widgets/trending_drop_card.dart';

class TrendingDrops extends StatelessWidget {
  const TrendingDrops({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: 'Trending Drops',
          badge: "FIXED PRICE",
          badgeColor: AppColors.accentPurple,
        ),

        const SizedBox(height: 14),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: trendingDrops.length,

          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 275,
          ),

          itemBuilder: (context, index) {
            final item = trendingDrops[index];

            return TrendingDropCard(
              item: item,
              onGetDrop: () {
                Navigator.of(
                  context,
                ).push(SlideRightRoute(page: CheckoutScreen()));
              },
            );
          },
        ),
      ],
    );
  }
}
