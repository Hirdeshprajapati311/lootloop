import 'package:material_ui/material_ui.dart';

class DeliveryAddressCard extends StatelessWidget {
  final VoidCallback onChange;

  const DeliveryAddressCard({super.key, required this.onChange});

  @override
  Widget build(BuildContext context) {
    const Color cardColor = Color(0xFF20202B);
    const Color innerColor = Color(0xFF191923);
    const Color purple = Color(0xFF9239F5);
    const Color mutedText = Color(0xFFB7B5C4);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.04)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              const Icon(
                Icons.local_shipping_outlined,
                color: Color(0xFFC8B5FF),
                size: 21,
              ),
              const SizedBox(width: 9),
              const Expanded(
                child: Text(
                  'Delivery Address',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              GestureDetector(
                onTap: onChange,
                child: const Row(
                  children: [
                    Text(
                      'Change',
                      style: TextStyle(
                        color: Color(0xFFD2C3FF),
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    Icon(
                      Icons.chevron_right,
                      color: Color(0xFFD2C3FF),
                      size: 19,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Address details
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: innerColor,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name and default badge
                Row(
                  children: [
                    const Expanded(
                      child: Row(
                        children: [
                          Text(
                            'Home',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            '(Aarav Sharma)',
                            style: TextStyle(color: mutedText, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: purple,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'DEFAULT',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 9),

                // Address
                const Text(
                  'Flat 402, Palm Heights, 12th Main, Indiranagar, Bengaluru, Karnataka - 560038',
                  style: TextStyle(
                    color: mutedText,
                    fontSize: 13,
                    height: 1.65,
                  ),
                ),

                const SizedBox(height: 9),

                // Phone number
                const Row(
                  children: [
                    Icon(Icons.phone, color: Color(0xFF4ED6B0), size: 15),
                    SizedBox(width: 7),
                    Text(
                      '+91 98450 12345',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
