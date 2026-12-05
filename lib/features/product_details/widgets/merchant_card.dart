import 'package:lootloop_app/models/merchant.dart';
import 'package:material_ui/material_ui.dart';

class MerchantCard extends StatelessWidget {
  final Merchant merchant;
  final VoidCallback? onChat;

  const MerchantCard({super.key, required this.merchant, this.onChat});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF20212B),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          // MERCHANT HEADER
          Row(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  CircleAvatar(
                    radius: 23,
                    backgroundColor: const Color(0xFF34313D),
                    backgroundImage:
                        merchant.image.isNotEmpty
                            ? AssetImage(merchant.image)
                            : null,
                    child:
                        merchant.image.isEmpty
                            ? const Icon(Icons.storefront, color: Colors.white)
                            : null,
                  ),

                  if (merchant.isVerified)
                    Positioned(
                      right: -2,
                      bottom: -1,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: Color(0xFF20212B),
                          shape: BoxShape.circle,
                        ),
                        child: const CircleAvatar(
                          radius: 7,
                          backgroundColor: Color(0xFF39D9A5),
                          child: Icon(
                            Icons.check,
                            size: 10,
                            color: Color(0xFF17251F),
                          ),
                        ),
                      ),
                    ),
                ],
              ),

              const SizedBox(width: 12),

              // MERCHANT NAME AND RATING
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      merchant.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFFECE8F1),
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: Color(0xFFFFA16C),
                          size: 17,
                        ),

                        const SizedBox(width: 3),

                        Text(
                          merchant.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            color: Color(0xFFFFA16C),
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),

                        const SizedBox(width: 5),

                        Text(
                          '(${merchant.reviewCount} reviews)',
                          style: const TextStyle(
                            color: Color(0xFFA9A3B3),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // CHAT BUTTON
              InkWell(
                onTap: onChat,
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 13,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF302B3C),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.chat_outlined,
                        color: Color(0xFFD0B3FF),
                        size: 15,
                      ),
                      const SizedBox(width: 5),
                      const Text(
                        'Chat',
                        style: TextStyle(
                          color: Color(0xFFD0B3FF),
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          // MERCHANT TRUST INDICATORS
          Row(
            children: [
              Expanded(
                child: _merchantFeature(
                  icon: Icons.verified_user_outlined,
                  label: merchant.verificationLabel,
                  iconColor: const Color(0xFF40E1AC),
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: _merchantFeature(
                  icon: Icons.access_time_rounded,
                  label: merchant.dispatchLabel,
                  iconColor: const Color(0xFFFFA16C),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _merchantFeature({
    required IconData icon,
    required String label,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1B24),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 17),

          const SizedBox(width: 7),

          Expanded(
            child: Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFFD1CBD9),
                fontSize: 12.2,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
