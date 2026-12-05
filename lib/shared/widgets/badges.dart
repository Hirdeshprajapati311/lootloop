import 'package:lootloop_app/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class Badges extends StatelessWidget {
  final String name;
  final ValueChanged<String>? action;
  final IconData? icon;
  final Color badgeColor;
  final Color? iconColor;
  const Badges({
    super.key,
    required this.name,
    this.action,
    this.icon,
    this.iconColor,
    this.badgeColor = AppColors.primaryOrange,
  });

  @override
  Widget build(BuildContext context) {
    return InputChip(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      label: Text(
        name,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
      ),
      avatar:
          icon != null
              ? Icon(
                icon,
                size: 12,
                color: iconColor ?? AppColors.primaryOrange,
              )
              : null,

      backgroundColor: badgeColor.withValues(alpha: 0.2),
      side: BorderSide(color: badgeColor.withValues(alpha: 0.1)),
      onDeleted: action != null ? () => action!(name) : null,
      deleteIcon: Icon(Icons.close, size: 16, color: Colors.white),
      onPressed: () {},
    );
  }
}
