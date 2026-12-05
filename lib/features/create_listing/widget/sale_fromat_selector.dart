import 'package:lootloop_app/models/sale_format.dart';
import 'package:material_ui/material_ui.dart';

class SaleFormatSelector extends StatefulWidget {
  final SaleFormat initialValue;
  final ValueChanged<SaleFormat>? onChanged;

  const SaleFormatSelector({
    super.key,
    this.initialValue = SaleFormat.liveAuction,
    this.onChanged,
  });

  @override
  State<SaleFormatSelector> createState() => _SaleFormatSelectorState();
}

class _SaleFormatSelectorState extends State<SaleFormatSelector> {
  late SaleFormat _selectedFormat;

  @override
  void initState() {
    super.initState();
    _selectedFormat = widget.initialValue;
  }

  void _selectFormat(SaleFormat format) {
    setState(() {
      _selectedFormat = format;
    });

    widget.onChanged?.call(format);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // SECTION HEADER
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Sale Format',
              style: TextStyle(
                color: Color(0xFFEAE6F0),
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),

            const Text(
              'Instant bids vs Fixed buy',
              style: TextStyle(color: Color(0xFFA49BAD), fontSize: 11),
            ),
          ],
        ),

        const SizedBox(height: 10),

        // SELECTOR CONTAINER
        Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: const Color(0xFF20212B),
            borderRadius: BorderRadius.circular(17),
          ),
          child: Row(
            children: [
              // LIVE AUCTION
              Expanded(
                child: _buildOption(
                  format: SaleFormat.liveAuction,
                  icon: Icons.gavel_rounded,
                  title: 'LIVE AUCTION',
                  subtitle: 'Real-time room bidding',
                  isHot: true,
                ),
              ),

              const SizedBox(width: 6),

              // FIXED PRICE
              Expanded(
                child: _buildOption(
                  format: SaleFormat.fixedPrice,
                  icon: Icons.sell_outlined,
                  title: 'FIXED PRICE',
                  subtitle: 'Direct instant checkout',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOption({
    required SaleFormat format,
    required IconData icon,
    required String title,
    required String subtitle,
    bool isHot = false,
  }) {
    final isSelected = _selectedFormat == format;

    return GestureDetector(
      onTap: () => _selectFormat(format),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeInOut,
        height: 65,
        decoration: BoxDecoration(
          gradient:
              isSelected
                  ? const LinearGradient(
                    colors: [Color(0xFFFF7900), Color(0xFFEF6500)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                  : null,
          color: isSelected ? null : const Color(0xFF292A34),
          borderRadius: BorderRadius.circular(13),
          boxShadow:
              isSelected
                  ? [
                    BoxShadow(
                      color: const Color(0xFFFF7900).withValues(alpha: 0.22),
                      blurRadius: 12,
                      offset: const Offset(0, 3),
                    ),
                  ]
                  : [],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        icon,
                        size: 18,
                        color:
                            isSelected
                                ? const Color(0xFF301C0D)
                                : const Color(0xFFC9B8E0),
                      ),

                      const SizedBox(width: 7),

                      Flexible(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color:
                                isSelected
                                    ? const Color(0xFF301C0D)
                                    : const Color(0xFFD7D1DF),
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color:
                          isSelected
                              ? const Color(0xFF61300F)
                              : const Color(0xFFA49BAD),
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),

            // HOT BADGE
            if (isHot)
              Positioned(
                top: -11,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF873B0A),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.local_fire_department,
                        color: Color(0xFFFFC18B),
                        size: 10,
                      ),
                      SizedBox(width: 2),
                      Text(
                        'HOT',
                        style: TextStyle(
                          color: Color(0xFFFFD0A7),
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
