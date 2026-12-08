import 'package:lootloop_app/features/auctions/widget/current_winning_bidcard.dart';
import 'package:lootloop_app/features/auctions/widget/live_auction_product_card.dart';
import 'package:lootloop_app/features/auctions/widget/live_bid_feed.dart';
import 'package:lootloop_app/features/auctions/widget/live_header.dart';
import 'package:lootloop_app/features/auctions/widget/lobby_chat_and_energy.dart';
import 'package:lootloop_app/features/home/widgets/home_header.dart';
import 'package:material_ui/material_ui.dart';

class LiveAuctionScreen extends StatelessWidget {
  const LiveAuctionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(22),
        child: Column(
          children: [
            HomeHeader(),
            SizedBox(height: 12),
            LiveHeader(),
            SizedBox(height: 20),
            LiveAuctionProductCard(
              imagePath: 'assets/explore/images/sekio_watch.png',
              productName: 'Seiko Prospex Automatic',
              productSubtitle:
                  '41mm • Stainless Steel • 2023 Full Set Box & Papers',
              closesIn: '00:47',
              totalBids: 43,
              isBookmarked: false,
              onView360Tap: () {
                debugPrint('Open 360 view');
              },
              onBookmarkTap: () {
                debugPrint('Bookmark tapped');
              },
            ),
            SizedBox(height: 20),
            CurrentWinningBidCard(
              winningBid: "₹9,80,000",
              marketValue: "₹12,50,000",
              winnerName: "Rajesh_Mumbai",
              winnerRank: "RANK #1",
              reserveMet: true,
              isInLead: true,
              onWinnerTap: () {
                debugPrint("Open winner profile");
              },
            ),
            SizedBox(height: 20),

            LiveBidFeed(
              bids: sampleBids,
              isStreaming: true,
              reservePrice: "₹8,50,000",
              reserveUnlocked: true,
            ),
            SizedBox(height: 20),

            LobbyChatAndEnergy(
              messages: lobbyMessages,
              fastMode: true,
              onReaction: (reaction) {
                debugPrint("Reaction sent: $reaction");
              },
            ),
          ],
        ),
      ),
    );
  }
}
