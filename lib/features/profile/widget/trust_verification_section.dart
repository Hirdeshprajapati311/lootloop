import 'package:material_ui/material_ui.dart';

class TrustVerificationSection extends StatelessWidget {
  final VoidCallback? onKycTap;
  final VoidCallback? onAuthenticityTap;

  final String verificationLevel;
  final String kycStatus;
  final String authenticityStatus;

  const TrustVerificationSection({
    super.key,
    this.onKycTap,
    this.onAuthenticityTap,
    this.verificationLevel = "TIER 3 VERIFIED",
    this.kycStatus = "COMPLETED",
    this.authenticityStatus = "ACTIVE",
  });

  Widget _verificationItem({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required String status,
    required VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
          child: Row(
            children: [
              // Icon
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 22),
              ),

              const SizedBox(width: 12),

              // Information
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // Status badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.check_circle_outline, size: 12, color: color),
                    const SizedBox(width: 4),
                    Text(
                      status,
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        color: color,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section heading
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Trust & Verification",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              Text(
                verificationLevel,
                style: const TextStyle(
                  color: Color(0xFF55D9B7),
                  fontSize: 9,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // Verification container
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF20212B),
            borderRadius: BorderRadius.circular(18),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
          child: Column(
            children: [
              _verificationItem(
                icon: Icons.badge_outlined,
                color: const Color(0xFF42E5B1),
                title: "Government KYC",
                subtitle: "Aadhaar • PAN Card Linked",
                status: kycStatus,
                onTap: onKycTap,
              ),

              Divider(
                height: 1,
                indent: 65,
                color: Colors.white.withValues(alpha: 0.035),
              ),

              _verificationItem(
                icon: Icons.security,
                color: const Color(0xFFB58AFF),
                title: "Authenticity Vault",
                subtitle: "Physical Lab Inspection Active",
                status: authenticityStatus,
                onTap: onAuthenticityTap,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
