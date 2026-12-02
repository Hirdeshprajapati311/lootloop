import 'package:lootloop_app/features/explore/widgets/product_card.dart';
import 'package:lootloop_app/models/explore_item.dart';
import 'package:material_ui/material_ui.dart';

class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: exploreItems.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 12,
        mainAxisExtent: 350,
      ),
      itemBuilder: (context, index) {
        final item = exploreItems[index];

        return ProductCard(item: item);
      },
    );
  }
}
