import 'package:lootloop_app/models/auction_product.dart';
import 'package:material_ui/material_ui.dart';

class ItemSpecificationsCard extends StatefulWidget {
  final AuctionProduct item;

  const ItemSpecificationsCard({super.key, required this.item});

  @override
  State<ItemSpecificationsCard> createState() => _ItemSpecificationsCardState();
}

class _ItemSpecificationsCardState extends State<ItemSpecificationsCard> {
  bool _isExpanded = true;

  @override
  Widget build(BuildContext context) {
    final specifications = widget.item.specifications.entries.toList();

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF20212B),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER
          InkWell(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            borderRadius: BorderRadius.circular(10),
            child: Row(
              children: [
                const Icon(Icons.tune, color: Color(0xFFC9A6FF), size: 22),

                const SizedBox(width: 10),

                const Expanded(
                  child: Text(
                    'Item Specifications & Scope',
                    style: TextStyle(
                      color: Color(0xFFE9E5EF),
                      fontSize: 19,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                AnimatedRotation(
                  turns: _isExpanded ? 0 : 0.5,
                  duration: const Duration(milliseconds: 250),
                  child: const Icon(
                    Icons.keyboard_arrow_up_rounded,
                    color: Color(0xFFC9C3D1),
                    size: 26,
                  ),
                ),
              ],
            ),
          ),

          // EXPANDABLE CONTENT
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child:
                _isExpanded
                    ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),

                        // PRODUCT DESCRIPTION
                        Text(
                          widget.item.description,
                          style: const TextStyle(
                            color: Color(0xFFC8C1D1),
                            fontSize: 15,
                            height: 1.55,
                          ),
                        ),

                        const SizedBox(height: 22),

                        // SPECIFICATION GRID
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: specifications.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                mainAxisExtent: 84,
                              ),
                          itemBuilder: (context, index) {
                            final specification = specifications[index];

                            return _SpecificationTile(
                              title: specification.key,
                              value: specification.value,
                            );
                          },
                        ),
                      ],
                    )
                    : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

// INDIVIDUAL SPECIFICATION TILE

class _SpecificationTile extends StatelessWidget {
  final String title;
  final String value;

  const _SpecificationTile({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    final isVoucher = title.toLowerCase().contains('voucher');

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        color: const Color(0xFF2B2D37),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Color(0xFF9993A5), fontSize: 13),
          ),

          const SizedBox(height: 4),

          Text(
            value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color:
                  isVoucher ? const Color(0xFF48E5AD) : const Color(0xFFE6E1EB),
              fontSize: 14,
              fontWeight: FontWeight.w500,
              height: 1.25,
            ),
          ),
        ],
      ),
    );
  }
}
