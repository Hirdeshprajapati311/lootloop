import 'package:lootloop_app/features/create_listing/screen/create_listing_screen.dart';
import 'package:lootloop_app/features/home/screens/explore_screen.dart';
import 'package:lootloop_app/features/home/screens/live_auction_screen.dart';
import 'package:lootloop_app/features/home/screens/profile_setting_screen.dart';
import 'package:lootloop_app/shared/widgets/slide_right_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:lootloop_app/core/theme/app_colors.dart';
import 'package:lootloop_app/features/home/screens/home_screen.dart';
import 'package:lootloop_app/shared/widgets/lootloop_bottom_nav.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int selectedIndex = 0;

  final List<Widget> screens = const [
    HomeScreen(),
    ExploreScreen(),
    LiveAuctionScreen(),
    ProfileSettingScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: screens),

      bottomNavigationBar: LootloopBottomNav(
        selectedIndex: selectedIndex,
        onItemSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(
            context,
          ).push(SlideRightRoute(page: CreateListingScreen()));
        },
        backgroundColor: Colors.transparent,
        elevation: 8,
        shape: const CircleBorder(),
        child: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [AppColors.accentPurple, AppColors.primaryOrange],
            ),
          ),
          child: const Icon(Icons.add, color: Colors.black, size: 28),
        ),
      ),
    );
  }
}
