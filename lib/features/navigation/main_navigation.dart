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

  final GlobalKey<NavigatorState> _profileNavigatorKey =
      GlobalKey<NavigatorState>();

  late final List<Widget> screens = [
    HomeScreen(),
    ExploreScreen(),
    LiveAuctionScreen(),
    Navigator(
      key: _profileNavigatorKey,
      onGenerateRoute: (settings) {
        return SlideRightRoute(page: const ProfileSettingScreen());
      },
    ),
  ];

  void _onNavigationSelected(int index) {
    _profileNavigatorKey.currentState?.popUntil((route) => route.isFirst);

    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: screens),

      bottomNavigationBar: LootloopBottomNav(
        selectedIndex: selectedIndex,
        onItemSelected: _onNavigationSelected,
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
