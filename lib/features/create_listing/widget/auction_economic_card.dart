import 'package:lootloop_app/models/auction_economics.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class AuctionEconomicsCard extends StatefulWidget {
  final ValueChanged<AuctionEconomics>? onChanged;

  const AuctionEconomicsCard({super.key, this.onChanged});

  @override
  State<AuctionEconomicsCard> createState() => _AuctionEconomicsCardState();
}

class _AuctionEconomicsCardState extends State<AuctionEconomicsCard> {
  final _startingBidController = TextEditingController();
  final _reservePriceController = TextEditingController();
  final _buyoutPriceController = TextEditingController();

  bool _reserveEnabled = true;
  AuctionDuration _selectedDuration = AuctionDuration.sevenDays;

  @override
  void dispose() {
    _startingBidController.dispose();
    _reservePriceController.dispose();
    _buyoutPriceController.dispose();
    super.dispose();
  }

  int? _parsePrice(String value) {
    final cleaned = value.replaceAll(',', '').trim();

    if (cleaned.isEmpty) return null;

    return int.tryParse(cleaned);
  }

  void _notifyChanges() {
    widget.onChanged?.call(
      AuctionEconomics(
        startingMinimumBid: _parsePrice(_startingBidController.text) ?? 0,
        reservePriceEnabled: _reserveEnabled,
        reservePrice:
            _reserveEnabled ? _parsePrice(_reservePriceController.text) : null,
        duration: _selectedDuration,
        instantBuyoutPrice: _parsePrice(_buyoutPriceController.text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1D1E27),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // CARD HEADER
          Row(
            children: [
              const Icon(Icons.circle, color: Color(0xFFFF7900), size: 13),
              const SizedBox(width: 9),
              const Expanded(
                child: Text(
                  'Auction Economics',
                  style: TextStyle(
                    color: Color(0xFFEAE6F0),
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              _tierBadge(),
            ],
          ),

          const SizedBox(height: 20),

          // STARTING MINIMUM BID
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _label('Starting Minimum Bid'),
              const Text(
                'Recommended: ₹1,10,000+',
                style: TextStyle(color: Color(0xFFB7AFC0), fontSize: 11),
              ),
            ],
          ),

          const SizedBox(height: 7),

          _priceField(
            controller: _startingBidController,
            hint: '1,20,000',
            prefix: '₹',
            suffix: 'INR',
            prefixColor: const Color(0xFFFFA16C),
            onChanged: (_) => _notifyChanges(),
          ),

          const SizedBox(height: 16),

          // RESERVE PRICE LOCK
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF20212B),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: const [
                              Text(
                                'Reserve Price Lock',
                                style: TextStyle(
                                  color: Color(0xFFE4DFEA),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(width: 5),
                              Icon(
                                Icons.shield_outlined,
                                color: Color(0xFFD0B3FF),
                                size: 17,
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          const Text(
                            'Protects against undervalue closes',
                            style: TextStyle(
                              color: Color(0xFFA9A2B3),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Switch(
                      value: _reserveEnabled,
                      activeThumbColor: Colors.white,
                      activeTrackColor: const Color(0xFF8738ED),
                      onChanged: (value) {
                        setState(() {
                          _reserveEnabled = value;
                          _notifyChanges();
                        });
                      },
                    ),
                  ],
                ),

                if (_reserveEnabled) ...[
                  const SizedBox(height: 9),
                  _priceField(
                    controller: _reservePriceController,
                    hint: '1,50,000',
                    prefix: '₹',
                    prefixColor: const Color(0xFFD0B3FF),
                    onChanged: (_) => _notifyChanges(),
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: 18),

          // AUCTION DURATION
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _label('Drop Duration'),
              const Text(
                'Standard 7-Day Window',
                style: TextStyle(color: Color(0xFFFFA16C), fontSize: 11),
              ),
            ],
          ),

          const SizedBox(height: 9),

          Row(
            children:
                AuctionDuration.values.map((duration) {
                  final selected = _selectedDuration == duration;

                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 5),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedDuration = duration;
                            _notifyChanges();
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          padding: const EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 2,
                          ),
                          decoration: BoxDecoration(
                            color:
                                selected
                                    ? const Color(0xFFFF7900)
                                    : const Color(0xFF20212B),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow:
                                selected
                                    ? [
                                      BoxShadow(
                                        color: const Color(
                                          0xFFFF7900,
                                        ).withValues(alpha: 0.2),
                                        blurRadius: 10,
                                      ),
                                    ]
                                    : [],
                          ),
                          child: Column(
                            children: [
                              Text(
                                duration.label,
                                style: TextStyle(
                                  color:
                                      selected
                                          ? const Color(0xFF301C0D)
                                          : const Color(0xFFD2CBDC),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                duration.subtitle,
                                style: TextStyle(
                                  color:
                                      selected
                                          ? const Color(0xFF66300E)
                                          : const Color(0xFF9690A0),
                                  fontSize: 9,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
          ),

          const SizedBox(height: 19),

          // INSTANT BUYOUT
          Row(
            children: [
              const Icon(Icons.bolt, color: Color(0xFF40E0B0), size: 20),
              const SizedBox(width: 5),
              Expanded(child: _label('Instant Buyout Option (Optional)')),
              _vipBadge(),
            ],
          ),

          const SizedBox(height: 8),

          _priceField(
            controller: _buyoutPriceController,
            hint: 'Enter buyout price',
            prefix: '₹',
            prefixColor: const Color(0xFF40E0B0),
            onChanged: (_) => _notifyChanges(),
          ),

          const SizedBox(height: 7),

          const Text(
            'Bypass remaining bidding time if a collector matches this price.',
            style: TextStyle(
              color: Color(0xFFB7AFC0),
              fontSize: 11,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _tierBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFF34353F),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Text(
        'STANDARD TIER',
        style: TextStyle(
          color: Color(0xFFFFA16C),
          fontSize: 9,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Widget _vipBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFF34353F),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        'VIP SNAG',
        style: TextStyle(
          color: Color(0xFF40E0B0),
          fontSize: 10,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Widget _label(String value) {
    return Text(
      value,
      style: const TextStyle(
        color: Color(0xFFE2DDE8),
        fontSize: 13,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _priceField({
    required TextEditingController controller,
    required String hint,
    required String prefix,
    required Color prefixColor,
    required ValueChanged<String> onChanged,
    String? suffix,
  }) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onChanged: onChanged,
      style: const TextStyle(
        color: Color(0xFFEAE6F0),
        fontSize: 21,
        fontWeight: FontWeight.w800,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          color: Color(0xFF777280),
          fontSize: 19,
          fontWeight: FontWeight.w700,
        ),
        prefixText: '$prefix ',
        prefixStyle: TextStyle(
          color: prefixColor,
          fontSize: 19,
          fontWeight: FontWeight.w800,
        ),
        suffixText: suffix,
        suffixStyle: const TextStyle(color: Color(0xFF686273), fontSize: 11),
        filled: true,
        fillColor: const Color(0xFF34353F),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 13,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(color: Color(0xFF9B5CFA), width: 1.2),
        ),
      ),
    );
  }
}
