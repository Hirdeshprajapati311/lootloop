import 'package:lootloop_app/core/theme/app_colors.dart';
import 'package:lootloop_app/shared/widgets/badges.dart';
import 'package:material_ui/material_ui.dart';

class LiveHeader extends StatelessWidget {
  const LiveHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Badges(
            name: "LIVE AUCTION",
            icon: Icons.circle,
            badgeColor: AppColors.primaryOrange.withValues(alpha: 0.8),
            iconColor: Colors.red,
          ),
        ],
      ),
    );
  }
}
