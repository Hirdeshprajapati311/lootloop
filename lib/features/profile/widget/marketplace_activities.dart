import 'package:material_ui/material_ui.dart';

class MarketplaceActivities extends StatelessWidget {
  final VoidCallback? onListingsTap;
  final VoidCallback? onBidsTap;
  final VoidCallback? onOrdersTap;
  final VoidCallback? onSavedSearchesTap;

  final int liveListings;
  final int pendingDrafts;
  final int activeBids;
  final int completedOrders;
  final int leadingAuctions;

  const MarketplaceActivities({
    super.key,
    this.onListingsTap,
    this.onBidsTap,
    this.onOrdersTap,
    this.onSavedSearchesTap,
    this.liveListings = 4,
    this.pendingDrafts = 2,
    this.activeBids = 3,
    this.completedOrders = 28,
    this.leadingAuctions = 2,
  });

  Widget _activityItem({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required VoidCallback? onTap,
    Widget? trailing,
    Color? subtitleColor,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
          child: Row(
            children: [
              // Icon container
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFF292A35),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: color, size: 25),
              ),

              const SizedBox(width: 14),

              // Title and subtitle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        color:
                            subtitleColor ??
                            Colors.white.withValues(alpha: 0.65),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // Trailing indicator
              if (trailing != null) trailing,

              const SizedBox(width: 5),

              Icon(
                Icons.chevron_right_rounded,
                color: Colors.white.withValues(alpha: 0.55),
                size: 25,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _liveIndicator() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: const BoxDecoration(
            color: Color(0xFFFF7900),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 7),
        const Text(
          "LIVE OPS",
          style: TextStyle(
            color: Color(0xFFD3B8FF),
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.6,
          ),
        ),
      ],
    );
  }

  Widget _bidBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF49336A).withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        "$activeBids BIDS",
        style: const TextStyle(
          color: Color(0xFFD9BFFF),
          fontSize: 10,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section heading
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Marketplace Activities",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              _liveIndicator(),
            ],
          ),
        ),

        const SizedBox(height: 14),

        // Activity card
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF20212B),
            borderRadius: BorderRadius.circular(22),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
          child: Column(
            children: [
              // Active Listings
              _activityItem(
                icon: Icons.storefront_outlined,
                color: const Color(0xFFFF7900),
                title: "Active Listings & Drafts",
                subtitle:
                    "$liveListings live drops • $pendingDrafts pending drafts",
                onTap: onListingsTap,
                trailing: Container(
                  width: 9,
                  height: 9,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF7900),
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              // Live Bids
              _activityItem(
                icon: Icons.gavel_rounded,
                color: const Color(0xFFC9A5FF),
                title: "Live Bids & Watchlist",
                subtitle:
                    "Leading $leadingAuctions of $activeBids active auctions",
                subtitleColor: const Color(0xFF56D9B7),
                onTap: onBidsTap,
                trailing: _bidBadge(),
              ),

              // Orders
              _activityItem(
                icon: Icons.inventory_2_outlined,
                color: const Color(0xFFC7C7D5),
                title: "Order History & Orders",
                subtitle: "$completedOrders completed deliveries",
                onTap: onOrdersTap,
              ),

              // Saved searches
              _activityItem(
                icon: Icons.saved_search,
                color: const Color(0xFFC7C7D5),
                title: "Saved Searches & Alerts",
                subtitle: "Rolex Submariner, Vintage GPUs",
                onTap: onSavedSearchesTap,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
