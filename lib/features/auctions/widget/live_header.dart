import 'package:lootloop_app/core/theme/app_colors.dart';
import 'package:lootloop_app/shared/widgets/badges.dart';
import 'package:material_ui/material_ui.dart';

class LiveHeader extends StatelessWidget {
  const LiveHeader({super.key});

  Widget _volumeButton() {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: const Color(0xFF292936),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.volume_up_rounded,
        color: Colors.white70,
        size: 17,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Badges(
              name: "LIVE AUCTION",
              badgeColor: const Color(0xFF442817),
              icon: Icons.circle,
              iconColor: AppColors.primaryOrange,
            ),

            const SizedBox(width: 8),

            Badges(
              name: "142 Watching",
              badgeColor: const Color(0xFF292936),
              icon: Icons.remove_red_eye_outlined,
              iconColor: const Color(0xFF55D9B7),
            ),

            const SizedBox(width: 8),

            _volumeButton(),

            const SizedBox(width: 8),

            Badges(
              name: "LOT #409",
              badgeColor: const Color(0xFF302342),
              icon: null,
              iconColor: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
