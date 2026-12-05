import 'package:lootloop_app/models/fixed_price_inventory.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class FixedPriceInventoryCard extends StatefulWidget {
  final ValueChanged<FixedPriceInventory>? onChanged;

  const FixedPriceInventoryCard({super.key, this.onChanged});

  @override
  State<FixedPriceInventoryCard> createState() =>
      _FixedPriceInventoryCardState();
}

class _FixedPriceInventoryCardState extends State<FixedPriceInventoryCard> {
  final _sellingPriceController = TextEditingController();
  final _mrpController = TextEditingController();

  bool _acceptOffers = true;
  int _quantity = 1;

  @override
  void dispose() {
    _sellingPriceController.dispose();
    _mrpController.dispose();
    super.dispose();
  }

  int? _parsePrice(String value) {
    final cleaned = value.replaceAll(',', '').trim();

    if (cleaned.isEmpty) return null;

    return int.tryParse(cleaned);
  }

  void _notifyChanges() {
    widget.onChanged?.call(
      FixedPriceInventory(
        sellingPrice: _parsePrice(_sellingPriceController.text) ?? 0,
        originalMrp: _parsePrice(_mrpController.text),
        acceptOffers: _acceptOffers,
        quantity: _quantity,
      ),
    );
  }

  void _updateQuantity(int change) {
    setState(() {
      _quantity = (_quantity + change).clamp(1, 999);
      _notifyChanges();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1D1E27),
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: const Color(0xFF7951D8).withValues(alpha: 0.35),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER
          Row(
            children: [
              const Icon(
                Icons.sell_outlined,
                color: Color(0xFFD0B3FF),
                size: 17,
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Fixed Price & Inventory',
                  style: TextStyle(
                    color: Color(0xFFEAE6F0),
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              _instantBuyBadge(),
            ],
          ),

          const SizedBox(height: 17),

          // SELLING PRICE
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _fieldLabel('Selling Price'),
              const Text(
                'Instant checkout price',
                style: TextStyle(color: Color(0xFFB7AFC0), fontSize: 10),
              ),
            ],
          ),

          const SizedBox(height: 6),

          _priceField(
            controller: _sellingPriceController,
            hint: '1,65,000',
            onChanged: (_) => _notifyChanges(),
          ),

          const SizedBox(height: 12),

          // ORIGINAL MRP
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _fieldLabel('Original MRP (Optional)'),
              _discountBadge(),
            ],
          ),

          const SizedBox(height: 6),

          _priceField(
            controller: _mrpController,
            hint: '1,95,000',
            onChanged: (_) => _notifyChanges(),
          ),

          const SizedBox(height: 13),

          // ACCEPT OFFERS
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
            decoration: BoxDecoration(
              color: const Color(0xFF20212B),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Accept Offers',
                        style: TextStyle(
                          color: Color(0xFFEAE6F0),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Allow verified collectors to submit counter-offers',
                        style: TextStyle(
                          color: Color(0xFFB7AFC0),
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: _acceptOffers,
                  activeThumbColor: Colors.white,
                  activeTrackColor: const Color(0xFF8738ED),
                  onChanged: (value) {
                    setState(() {
                      _acceptOffers = value;
                      _notifyChanges();
                    });
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 13),

          // QUANTITY
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
            decoration: BoxDecoration(
              color: const Color(0xFF20212B),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quantity',
                        style: TextStyle(
                          color: Color(0xFFEAE6F0),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Available units in stock',
                        style: TextStyle(
                          color: Color(0xFFB7AFC0),
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),

                _quantityButton(
                  icon: Icons.remove,
                  onTap: _quantity > 1 ? () => _updateQuantity(-1) : null,
                ),

                SizedBox(
                  width: 38,
                  child: Center(
                    child: Text(
                      '$_quantity',
                      style: const TextStyle(
                        color: Color(0xFFEAE6F0),
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),

                _quantityButton(
                  icon: Icons.add,
                  onTap: _quantity < 999 ? () => _updateQuantity(1) : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _fieldLabel(String value) {
    return Text(
      value,
      style: const TextStyle(
        color: Color(0xFFEAE6F0),
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _priceField({
    required TextEditingController controller,
    required String hint,
    required ValueChanged<String> onChanged,
  }) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onChanged: onChanged,
      style: const TextStyle(
        color: Color(0xFFEAE6F0),
        fontSize: 17,
        fontWeight: FontWeight.w800,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          color: Color(0xFFD5D0DC),
          fontSize: 17,
          fontWeight: FontWeight.w700,
        ),
        prefixText: '₹ ',
        prefixStyle: const TextStyle(
          color: Color(0xFFD0B3FF),
          fontSize: 17,
          fontWeight: FontWeight.w800,
        ),
        suffixText: 'INR',
        suffixStyle: const TextStyle(color: Color(0xFF686273), fontSize: 9),
        filled: true,
        fillColor: const Color(0xFF34353F),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 11,
          vertical: 10,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(11),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(11),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(11),
          borderSide: const BorderSide(color: Color(0xFF9B5CFA), width: 1.2),
        ),
      ),
    );
  }

  Widget _instantBuyBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF343044),
        borderRadius: BorderRadius.circular(7),
      ),
      child: const Text(
        'INSTANT BUY',
        style: TextStyle(
          color: Color(0xFFD0B3FF),
          fontSize: 8,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Widget _discountBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xFF244238),
        borderRadius: BorderRadius.circular(7),
      ),
      child: const Text(
        '15% OFF',
        style: TextStyle(
          color: Color(0xFF40DDA8),
          fontSize: 8,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Widget _quantityButton({
    required IconData icon,
    required VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 27,
        height: 27,
        decoration: BoxDecoration(
          color: const Color(0xFF30313B),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFF454650)),
        ),
        child: Icon(
          icon,
          size: 15,
          color:
              onTap == null ? const Color(0xFF686273) : const Color(0xFFEAE6F0),
        ),
      ),
    );
  }
}
