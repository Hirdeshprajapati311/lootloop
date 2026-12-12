import 'package:material_ui/material_ui.dart';

class EscrowProtectionCard extends StatelessWidget {
  const EscrowProtectionCard({super.key});

  @override
  Widget build(BuildContext context) {
    const Color green = Color(0xFF4ED6B0);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 43,
            width: 43,
            decoration: BoxDecoration(
              color: const Color(0xFF073B32),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: green.withValues(alpha: 0.12), blurRadius: 15),
              ],
            ),
            child: const Icon(Icons.shield_rounded, color: green, size: 23),
          ),

          const SizedBox(width: 13),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '100% Escrow Protection',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                SizedBox(height: 6),

                Text(
                  'Money is held safely in LootLoop '
                  'Escrow Vault and disbursed to seller '
                  'ONLY after your 48-hour delivery '
                  'verification and unboxing check.',
                  style: TextStyle(
                    color: Color(0xFFB4B4C0),
                    fontSize: 12.5,
                    height: 1.55,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
