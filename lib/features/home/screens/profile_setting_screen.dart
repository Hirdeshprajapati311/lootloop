import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lootloop_app/features/collection/providers/access_provider.dart';
import 'package:lootloop_app/features/my_collection/screen/my_collection_screen.dart';
import 'package:lootloop_app/features/profile/widget/escrow_vault_card.dart';
import 'package:lootloop_app/features/profile/widget/marketplace_activities.dart';
import 'package:lootloop_app/features/profile/widget/preferences_settings_section.dart';
import 'package:lootloop_app/features/profile/widget/profile_card.dart';
import 'package:lootloop_app/features/profile/widget/profile_footer.dart';
import 'package:lootloop_app/features/profile/widget/profile_info_grid.dart';
import 'package:lootloop_app/features/profile/widget/trust_verification_section.dart';
import 'package:lootloop_app/shared/widgets/slide_right_route.dart';
import 'package:material_ui/material_ui.dart';
import '../widgets/home_header.dart';
import '../../../models/user.dart';

class ProfileSettingScreen extends ConsumerWidget {
  const ProfileSettingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 22, vertical: 4),
        child: Column(
          children: [
            HomeHeader(),
            SizedBox(height: 12),
            ProfileCard(
              user: user,
              onEditProfile: () {
                debugPrint("Navigate to edit profile");
              },
              onShareProfile: () {
                debugPrint("Share profile");
              },
            ),
            SizedBox(height: 22),
            ProfileInfoGrid(),
            SizedBox(height: 22),
            EscrowVaultCard(
              availableBalance: "₹14,250",
              lockedBalance: "₹32,800",
              onDeposit: () {
                debugPrint("Open deposit screen");
              },
              onWithdraw: () {
                debugPrint("Open withdrawal screen");
              },
            ),
            const SizedBox(height: 24),

            MarketplaceActivities(
              onListingsTap: () {
                ref
                    .read(accessProvider.notifier)
                    .selectCategory("Active Listings");
                Navigator.of(
                  context,
                ).push(SlideRightRoute(page: MyCollectionScreen()));
              },
              onBidsTap: () {
                ref.read(accessProvider.notifier).selectCategory("Live Bids");
                Navigator.of(
                  context,
                ).push(SlideRightRoute(page: MyCollectionScreen()));
              },
              onOrdersTap: () {
                debugPrint("Open Orders");
              },
              onSavedSearchesTap: () {
                debugPrint("Open Saved Searches");
              },
            ),
            const SizedBox(height: 24),

            const TrustVerificationSection(),

            const SizedBox(height: 24),

            PreferencesSettingsSection(
              onPaymentTap: () {
                debugPrint("Open payment methods");
              },
              onAddressTap: () {
                debugPrint("Open delivery addresses");
              },
              onSupportTap: () {
                debugPrint("Open dispute center");
              },
              onPushAlertsChanged: (value) {
                debugPrint("Push alerts: $value");
              },
              onHapticsChanged: (value) {
                debugPrint("Haptics: $value");
              },
            ),

            const SizedBox(height: 30),
            ProfileFooter(
              appVersion: "2.4.0",
              onLogout: () {
                debugPrint("Logout requested");
              },
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
