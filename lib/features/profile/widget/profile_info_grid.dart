import 'package:lootloop_app/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class ProfileInfoGrid extends StatelessWidget {
  const ProfileInfoGrid({super.key});

  Widget _statCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required IconData subtitleIcon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title and icon
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withValues(alpha: 0.75),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color.withValues(alpha: 0.15),
                ),
                child: Icon(icon, size: 19, color: color),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Main value
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 2),

          // Subtitle
          Row(
            children: [
              Icon(subtitleIcon, size: 15, color: color),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    color: color,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.35,
      children: [
        // GMV Traded
        _statCard(
          title: "GMV Traded",
          value: "₹12.4 L",
          subtitle: "Top 5% Tier",
          icon: Icons.account_balance_wallet_outlined,
          subtitleIcon: Icons.trending_up,
          color: Colors.purpleAccent,
        ),

        // Auctions Won
        _statCard(
          title: "Auctions Won",
          value: "48",
          subtitle: "Active Bidder",
          icon: Icons.gavel_rounded,
          subtitleIcon: Icons.local_fire_department,
          color: Colors.deepOrangeAccent,
        ),

        // Dispatch Rate
        _statCard(
          title: "Dispatch Rate",
          value: "99.4%",
          subtitle: "Under 24 hrs",
          icon: Icons.access_time_rounded,
          subtitleIcon: Icons.bolt,
          color: Colors.tealAccent,
        ),

        // Followers
        _statCard(
          title: "Followers",
          value: "2.4k",
          subtitle: "18 added today",
          icon: Icons.people_alt_outlined,
          subtitleIcon: Icons.wifi,
          color: Colors.blueGrey,
        ),
      ],
    );
  }
}
