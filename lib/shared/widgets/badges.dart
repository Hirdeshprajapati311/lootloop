import 'package:lootloop_app/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class Badges extends StatelessWidget {
  final String name;
  final ValueChanged<String>? action;
  final IconData? icon;
  final Color badgeColor;
  final Color? iconColor;
  final int? itemCount;
  final Color? itemCountColor;
  final VoidCallback? onTap;
  final double? textSize;
  final double? borderSide;
  final bool isActive;
  const Badges({
    super.key,
    required this.name,
    this.action,
    this.onTap,
    this.icon,
    this.iconColor,
    this.itemCount,
    this.itemCountColor,
    this.textSize = 12,
    this.borderSide = 0.1,
    this.isActive = false,
    this.badgeColor = AppColors.primaryOrange,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = isActive ? badgeColor : Colors.white.withValues(alpha: 0.1);
    final borderColor =
        isActive ? Colors.transparent : Colors.white.withValues(alpha: 0.15);

    return InputChip(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      label: Row(
        children: [
          Text(
            name,
            style: TextStyle(
              fontSize: textSize,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          if (itemCount != null) ...[
            const SizedBox(width: 6),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color:
                    isActive
                        ? Colors.black.withValues(alpha: 0.2)
                        : Colors.black.withValues(alpha: 0.4),
              ),
              child: Text(
                '$itemCount',
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  color: itemCountColor ?? Colors.white,
                ),
              ),
            ),
          ],
        ],
      ),
      avatar:
          icon != null
              ? Icon(
                icon,
                size: 12,
                color: iconColor ?? AppColors.primaryOrange,
              )
              : null,

      backgroundColor: bgColor,
      side: BorderSide(color: badgeColor.withValues(alpha: borderSide)),
      onDeleted: action != null ? () => action!(name) : null,
      deleteIcon: Icon(Icons.close, size: 16, color: Colors.white),
      onPressed: onTap,
    );
  }
}
