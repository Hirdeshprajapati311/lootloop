import 'package:material_ui/material_ui.dart'; // Assuming you have this

class ProTipBanner extends StatelessWidget {
  const ProTipBanner({super.key});

  @override
  Widget build(BuildContext context) {
    const Color iconBgColor = Color(0xFF3B2516); // Dark brown/orange background
    const Color iconColor = Color(0xFFE27C4D); // Orange icon
    const Color highlightOrange = Color(0xFFE27C4D);
    const Color highlightGreen = Color(0xFF69F0AE); // Bright mint/green
    const Color bannerBgColor = Color(
      0xFF16181D,
    ); // Dark grayish-blue background

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: bannerBgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // 1. The Sun Icon
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: iconBgColor,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.wb_sunny_outlined, // Or Icons.wb_sunny
              color: iconColor,
              size: 20,
            ),
          ),

          const SizedBox(width: 14),

          // 2. The Text (Using RichText to mix colors)
          Expanded(
            child: RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  height: 1.3,
                ),
                children: [
                  TextSpan(
                    text: 'Pro Tip: ',
                    style: TextStyle(
                      color: highlightOrange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: 'Clear daylight photos receive ',
                    style: TextStyle(color: Colors.white70),
                  ),
                  TextSpan(
                    text: '3.4x more\nbids ',
                    style: TextStyle(
                      color: highlightGreen,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: 'in live drops!',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
