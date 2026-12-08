import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lootloop_app/features/collection/providers/access_provider.dart';
import 'package:lootloop_app/features/my_collection/widgets/collection_card.dart';
import 'package:lootloop_app/features/my_collection/widgets/product_summary.dart';
import 'package:material_ui/material_ui.dart';
import './collection_entry.dart';

class CollectionCardList extends ConsumerWidget {
  const CollectionCardList({super.key});

  List<CollectionEntry> _filterEntries(String category) {
    return switch (category) {
      'Active Listings' =>
        collectionDummyData
            .where((e) => e is ActiveListingEntry || e is FixedPriceEntry)
            .toList(),

      'Live Bids' => collectionDummyData.whereType<OutbidEntry>().toList(),

      'Won Lots' => collectionDummyData.whereType<WonEntry>().toList(),

      'Watchlist' => collectionDummyData.whereType<WatchListEntry>().toList(),

      'Sold Vault' => collectionDummyData.whereType<SoldEntry>().toList(),

      _ => [],
    };
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCategory = ref.watch(accessProvider);

    final entries = _filterEntries(selectedCategory);

    if (entries.isEmpty) {
      return const Center(
        child: Text('No items found', style: TextStyle(color: Colors.white54)),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.only(top: 16, bottom: 100),
      itemCount: entries.length,
      separatorBuilder: (context, index) => const SizedBox(height: 14),
      itemBuilder: (context, index) {
        return CollectionCard(entry: entries[index]);
      },
    );
  }
}
