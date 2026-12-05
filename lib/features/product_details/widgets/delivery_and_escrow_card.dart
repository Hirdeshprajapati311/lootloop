import 'package:material_ui/material_ui.dart';

class DeliveryAndEscrowCard extends StatelessWidget {
  const DeliveryAndEscrowCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF20212B),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // DELIVERY SECTION
          _buildInfoSection(
            icon: Icons.local_shipping_outlined,
            iconColor: const Color(0xFFD0B3FF),
            iconBackground: const Color(0xFF392B55),
            title: 'Insured Bluedart Express Delivery',
            description:
                'Complimentary tamper-proof priority transit '
                'with OTP handover (2–3 business days across India).',
          ),

          const SizedBox(height: 18),

          // ESCROW SECTION
          _buildInfoSection(
            icon: Icons.shield_outlined,
            iconColor: const Color(0xFF43E0AC),
            iconBackground: const Color(0xFF203D3A),
            title: 'LootLoop Escrow Protection',
            description:
                'Your bid amount is held securely in reserve. '
                'Funds are disbursed to the merchant only after '
                'delivery confirmation and your 48-hour physical '
                'inspection window.',
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection({
    required IconData icon,
    required Color iconColor,
    required Color iconBackground,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ICON
        Container(
          height: 42,
          width: 42,
          decoration: BoxDecoration(
            color: iconBackground,
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(icon, color: iconColor, size: 22),
        ),

        const SizedBox(width: 12),

        // TEXT CONTENT
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFFE9E5EF),
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  height: 1.3,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                description,
                style: const TextStyle(
                  color: Color(0xFFBDB6C8),
                  fontSize: 16,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
