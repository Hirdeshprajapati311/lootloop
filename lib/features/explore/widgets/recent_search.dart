import 'package:material_ui/material_ui.dart';
import 'package:lootloop_app/core/theme/app_colors.dart';
import 'package:lootloop_app/shared/widgets/badges.dart';

class RecentSearch extends StatelessWidget {
  const RecentSearch({super.key});

  @override
  Widget build(BuildContext context) {
    final recentSearches = ["LIVE AUCTIONS", "ELECTRONICS & COLLECTIBLES"];

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 45,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: recentSearches.length,
            itemBuilder: (context, index) {
              final item = recentSearches[index];

              final Color color =
                  index.isEven
                      ? AppColors.primaryOrange
                      : AppColors.accentPurple;

              final IconData? icon =
                  item == "LIVE AUCTIONS" ? Icons.circle : null;

              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                child: Badges(
                  name: item,
                  badgeColor: color,
                  icon: icon,
                  action: (value) {
                    debugPrint("Removed: $value");
                  },
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: TextButton(
            onPressed: () {
              debugPrint("Clear all tapped");
            },
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: const Size(0, 32),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              "Clear All",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
