import 'package:material_ui/material_ui.dart';
import 'package:lootloop_app/models/auction_item.dart';
import 'package:lootloop_app/shared/widgets/auction_card.dart';
import 'package:lootloop_app/shared/widgets/section_header.dart';

class LimitedtimeAuction extends StatelessWidget {
  const LimitedtimeAuction({super.key});

  @override
  Widget build(BuildContext context) {
    List<AuctionTimeLimitedItem> auctionItems = [
      AuctionTimeLimitedItem(
        title: 'Rolex Submariner Date 126610LN',
        subtitle: 'With Box & Papers',
        image: 'assets/images/rolex.png',
        currentBid: 980000,
        bidsCount: 28,
        remainingTime: '12m:45s',
      ),

      AuctionTimeLimitedItem(
        title: 'Air Jordan 1 Retro',
        subtitle: 'UK 9 • Deadstock',
        image: 'assets/images/jordan.png',
        currentBid: 26500,
        bidsCount: 15,
        remainingTime: '22m:10s',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: 'Closing Soon',
          badge: 'URGENT',
          badgeColor: Colors.red,
        ),

        const SizedBox(height: 14),

        SizedBox(
          height: 260,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: auctionItems.length,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            separatorBuilder: (context, index) => const SizedBox(width: 8),

            itemBuilder: (context, index) {
              final item = auctionItems[index];

              return AuctionCard(item: item);
            },
          ),
        ),
      ],
    );
  }
}
