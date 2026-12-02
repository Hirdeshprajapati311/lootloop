import 'package:material_ui/material_ui.dart';
import 'package:lootloop_app/core/theme/app_colors.dart';

class LootloopBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  const LootloopBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  Widget navItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final isSelected = selectedIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () => onItemSelected(index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 21,
              color:
                  isSelected ? AppColors.accentPurple : AppColors.textSecondary,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w700,
                color:
                    isSelected
                        ? AppColors.accentPurple
                        : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: AppColors.surface,
      height: 68,
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      padding: EdgeInsets.zero,
      child: Row(
        children: [
          navItem(icon: Icons.home_rounded, label: 'HOME', index: 0),
          navItem(icon: Icons.explore_outlined, label: 'EXPLORE', index: 1),
          const SizedBox(width: 60),
          navItem(icon: Icons.gavel_rounded, label: 'AUCTIONS', index: 2),
          navItem(
            icon: Icons.person_outline_rounded,
            label: 'PROFILE',
            index: 3,
          ),
        ],
      ),
    );
  }
}
