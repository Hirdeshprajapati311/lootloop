import 'package:lootloop_app/features/home/widgets/home_header.dart';
import 'package:lootloop_app/features/my_collection/widgets/access_tab.dart';
import 'package:lootloop_app/features/my_collection/widgets/collection_card_list.dart';
import 'package:lootloop_app/features/my_collection/widgets/collection_overview_card.dart';
import 'package:material_ui/material_ui.dart';

class MyCollectionScreen extends StatelessWidget {
  const MyCollectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 4),
          child: Column(
            children: [
              HomeHeader(),
              const SizedBox(height: 12),

              CollectionOverviewCard(
                activeListings: 4,
                wonAndOwned: 18,
                savedWatch: 12,
                trend: [45, 48, 42, 43, 55, 46, 35, 39, 62, 54, 72],
              ),

              const SizedBox(height: 12),
              const AccessTab(),
              const SizedBox(height: 10),

              const Expanded(child: CollectionCardList()),
            ],
          ),
        ),
      ),
    );
  }
}
