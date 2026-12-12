import 'package:material_ui/material_ui.dart';

enum ShippingSpeed { express, standard }

class ShippingSpeedCard extends StatefulWidget {
  final ShippingSpeed selectedSpeed;
  final ValueChanged<ShippingSpeed> onChanged;

  const ShippingSpeedCard({
    super.key,
    required this.selectedSpeed,
    required this.onChanged,
  });

  @override
  State<ShippingSpeedCard> createState() => _ShippingSpeedCardState();
}

class _ShippingSpeedCardState extends State<ShippingSpeedCard> {
  static const Color cardColor = Color(0xFF20202B);
  static const Color selectedColor = Color(0xFF292934);
  static const Color primaryPurple = Color(0xFFBFA5FF);
  static const Color mutedText = Color(0xFFAAA9B7);
  static const Color green = Color(0xFF36D6A0);

  Widget buildRadio(bool selected) {
    return Container(
      height: 17,
      width: 17,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? Colors.white : const Color(0xFFAAAAAF),
        border: selected ? Border.all(color: primaryPurple, width: 2.5) : null,
      ),
      child:
          selected
              ? const Center(
                child: CircleAvatar(
                  radius: 5,
                  backgroundColor: Color(0xFF8F50F5),
                ),
              )
              : null,
    );
  }

  Widget buildExpressOption() {
    final selected = widget.selectedSpeed == ShippingSpeed.express;

    return GestureDetector(
      onTap: () => widget.onChanged(ShippingSpeed.express),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected ? selectedColor : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 5),
              child: buildRadio(selected),
            ),
            const SizedBox(width: 13),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Text('⚡', style: TextStyle(fontSize: 17)),
                      SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          'Bluedart Express\nInsured Air',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            height: 1.35,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  const Text(
                    'Guaranteed delivery in 2 Business Days • Fully insured transit vault',
                    style: TextStyle(
                      color: mutedText,
                      fontSize: 12,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 6),

            Column(
              children: [
                const Text(
                  '₹499',
                  style: TextStyle(
                    color: Color(0xFF85838F),
                    fontSize: 12,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                const SizedBox(height: 3),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF174D43),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: const Text(
                    'FREE',
                    style: TextStyle(
                      color: green,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildStandardOption() {
    final selected = widget.selectedSpeed == ShippingSpeed.standard;

    return GestureDetector(
      onTap: () => widget.onChanged(ShippingSpeed.standard),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 3),
              child: buildRadio(selected),
            ),
            const SizedBox(width: 13),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Standard Surface Transit',
                    style: TextStyle(
                      color: selected ? Colors.white : mutedText,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Arrives in 4-5 Business Days',
                    style: TextStyle(color: Color(0xFF85838F), fontSize: 12),
                  ),
                ],
              ),
            ),

            const Text(
              'FREE',
              style: TextStyle(
                color: mutedText,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.04)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Text('⚡', style: TextStyle(fontSize: 19)),
              SizedBox(width: 8),
              Text(
                'Shipping Speed',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),

          const SizedBox(height: 13),

          buildExpressOption(),

          buildStandardOption(),
        ],
      ),
    );
  }
}
