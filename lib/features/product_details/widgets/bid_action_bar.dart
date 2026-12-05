import 'package:lootloop_app/models/auction_product.dart';
import 'package:material_ui/material_ui.dart';

class BidActionBar extends StatefulWidget {
  final AuctionProduct item;
  final ValueChanged<int>? onPlaceBid;
  final VoidCallback? onInstantBuy;

  const BidActionBar({
    super.key,
    required this.item,
    this.onPlaceBid,
    this.onInstantBuy,
  });

  @override
  State<BidActionBar> createState() => _BidActionBarState();
}

class _BidActionBarState extends State<BidActionBar> {
  int _selectedStep = 0;

  final List<int> _bidSteps = [1000, 2500, 5000];

  int get _bidAmount {
    if (_selectedStep == 0) {
      return widget.item.nextMinimumBid;
    }

    final selectedIncrement = _bidSteps[_selectedStep - 1];

    return (widget.item.currentBid + selectedIncrement).clamp(
      widget.item.nextMinimumBid,
      999999999,
    );
  }

  String _formatAmount(int amount) {
    final digits = amount.toString();
    final result = StringBuffer();

    for (int i = 0; i < digits.length; i++) {
      result.write(digits[i]);

      final remaining = digits.length - i - 1;

      if (remaining > 0 && remaining % 3 == 0) {
        result.write(',');
      }
    }

    return result.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF191A22),
        boxShadow: [
          BoxShadow(
            color: Colors.black45,
            blurRadius: 20,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // DRAG HANDLE (VISUAL)
              Container(
                height: 6,
                width: 66,
                decoration: BoxDecoration(
                  color: const Color(0xFF514B5B),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),

              const SizedBox(height: 20),

              // QUICK BID STEPS
              Row(
                children: [
                  const Text(
                    'QUICK STEP:',
                    style: TextStyle(
                      color: Color(0xFFA49BAD),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(width: 12),

                  ...List.generate(_bidSteps.length, (index) {
                    final isSelected = _selectedStep == index + 1;

                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: index == _bidSteps.length - 1 ? 0 : 8,
                        ),
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              _selectedStep = index + 1;
                            });
                          },
                          borderRadius: BorderRadius.circular(13),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 11),
                            decoration: BoxDecoration(
                              color:
                                  isSelected
                                      ? const Color(0xFF453651)
                                      : const Color(0xFF20212B),
                              borderRadius: BorderRadius.circular(13),
                              border: Border.all(
                                color:
                                    isSelected
                                        ? const Color(0xFFC18AFF)
                                        : Colors.transparent,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '+₹${_formatAmount(_bidSteps[index])}',
                              style: TextStyle(
                                color:
                                    isSelected
                                        ? const Color(0xFFD9B8FF)
                                        : const Color(0xFFE7E3EC),
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),

              const SizedBox(height: 17),

              // MAIN ACTION BUTTONS
              Row(
                children: [
                  // INSTANT BUY
                  InkWell(
                    onTap: widget.onInstantBuy,
                    borderRadius: BorderRadius.circular(50),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 13,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF292A34),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            'INSTANT BUY',
                            style: TextStyle(
                              color: Color(0xFFA59BAB),
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),

                          const SizedBox(height: 3),

                          Text(
                            widget.item.instantBuyPrice == null
                                ? 'Unavailable'
                                : '₹${_formatAmount(widget.item.instantBuyPrice!)}',
                            style: const TextStyle(
                              color: Color(0xFFE9E5EF),
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // PLACE BID GRADIENT BUTTON
                  Expanded(
                    child: InkWell(
                      onTap:
                          widget.onPlaceBid == null
                              ? null
                              : () => widget.onPlaceBid!(_bidAmount),
                      borderRadius: BorderRadius.circular(50),
                      child: Ink(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFFFF7800),
                              Color(0xFFFFA77F),
                              Color(0xFF933BEB),
                            ],
                            stops: [0.0, 0.48, 1.0],
                          ),
                          borderRadius: BorderRadius.circular(50),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                0xFFB65BFF,
                              ).withValues(alpha: 0.2),
                              blurRadius: 16,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          child: Row(
                            children: [
                              // BID AMOUNT
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Text(
                                      'TAP TO BID',
                                      style: TextStyle(
                                        color: Color(0xFF542B25),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),

                                    Text(
                                      '₹${_formatAmount(_bidAmount)}',
                                      style: const TextStyle(
                                        color: Color(0xFF50251D),
                                        fontSize: 23,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // PLACE BID LABEL
                              const Flexible(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Place Bid',
                                      style: TextStyle(
                                        color: Color(0xFF50251D),
                                        fontSize: 15,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),

                                    SizedBox(width: 3),

                                    Icon(
                                      Icons.bolt,
                                      color: Color(0xFF50251D),
                                      size: 23,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
