import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lootloop_app/features/collection/providers/access_provider.dart';
import 'package:lootloop_app/shared/widgets/badges.dart';
import 'package:material_ui/material_ui.dart';

class AccessTab extends ConsumerWidget {
  const AccessTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(accessProvider);
    final selectedItem = accessCategories.firstWhere((e) => e.name == selected);

    debugPrint("Selected State: $selected");

    debugPrint(
      "Available Categories: ${accessCategories.map((e) => e.name).toList()}",
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 45,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,

            itemCount: accessCategories.length,
            itemBuilder: (context, index) {
              final item = accessCategories[index];

              final isActive = selected == item.name;

              return Padding(
                padding: const EdgeInsets.only(
                  right: 10,
                ), // gap to the *next* chip
                child: Badges(
                  name: item.name,
                  itemCount: item.count,
                  textSize: 14,
                  isActive: isActive,
                  badgeColor:
                      isActive
                          ? Color(0xFF8B5CF6)
                          : Colors.white.withValues(alpha: 0.2),
                  onTap:
                      () => ref
                          .read(accessProvider.notifier)
                          .selectCategory(item.name),
                  borderSide: 0,
                  itemCountColor: isActive ? Colors.white : Colors.orangeAccent,
                ),
              );
            },
          ),
        ),

        SizedBox(height: 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                if (selectedItem.headIcon != null) ...[
                  Icon(
                    selectedItem.headIcon,
                    size: 20,
                    color: const Color.fromARGB(255, 154, 125, 223),
                  ),
                  const SizedBox(width: 8),
                ],
                Text(
                  selectedItem.headTitle ??
                      selectedItem.name, // Fallback to name if null
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            Text(
              'Live Sync',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class AccessList {
  final String name;
  final int count;
  final String? headTitle;
  final IconData? headIcon;

  AccessList({
    required this.name,
    required this.count,
    this.headTitle,
    this.headIcon,
  });
}

final List<AccessList> accessCategories = [
  AccessList(
    name: "Active Listings",
    count: 4,
    headTitle: "Tracked Inventory",
    headIcon: Icons.layers_outlined,
  ),
  AccessList(
    name: "Live Bids",
    count: 3,
    headTitle: "Active Bids & Watchlist",
    headIcon: Icons.layers_outlined,
  ),
  AccessList(
    name: "Won Lots",
    count: 18,
    headTitle: "Won Auctions & Orders",
    headIcon: Icons.receipt_long,
  ),
  AccessList(
    name: "Watchlist",
    count: 12,
    headTitle: "Saved Watchlist",
    headIcon: Icons.bookmark_outline,
  ),
  AccessList(
    name: "Sold Vault",
    count: 9,
    headTitle: "Sold Vault & Payouts",
    headIcon: Icons.receipt_long,
  ),
];
