import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Image.asset(
              'assets/images/container.png',
              fit: BoxFit.contain,
            ),
          ),

          const Spacer(),

          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
            color: AppColors.textPrimary,
          ),

          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
            color: AppColors.textPrimary,
          ),

          const CircleAvatar(radius: 17, child: Icon(Icons.person, size: 19)),
        ],
      ),
    );
  }
}
