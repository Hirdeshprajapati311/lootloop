import 'package:material_ui/material_ui.dart';

class ProfileFooter extends StatelessWidget {
  final VoidCallback? onLogout;
  final String appVersion;

  const ProfileFooter({super.key, this.onLogout, this.appVersion = "2.4.0"});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Logout button
        TextButton.icon(
          onPressed: onLogout,
          icon: const Icon(
            Icons.logout_rounded,
            size: 18,
            color: Color(0xFFFFA8B5),
          ),
          label: const Text(
            "Log Out Account",
            style: TextStyle(
              color: Color(0xFFFFA8B5),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          ),
        ),

        const SizedBox(height: 10),

        // App version
        Text(
          "LootLoop v$appVersion (Flutter Engine)",
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.35),
            fontSize: 11,
          ),
        ),

        const SizedBox(height: 4),

        // Security information
        Text(
          "Encrypted End-to-End Auction Protocol",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.25),
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}
