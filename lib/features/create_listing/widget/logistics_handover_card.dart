import 'package:lootloop_app/models/listing_logistics.dart';
import 'package:material_ui/material_ui.dart';

class LogisticsHandoverCard extends StatefulWidget {
  final ValueChanged<ListingLogistics>? onChanged;

  const LogisticsHandoverCard({super.key, this.onChanged});

  @override
  State<LogisticsHandoverCard> createState() => _LogisticsHandoverCardState();
}

class _LogisticsHandoverCardState extends State<LogisticsHandoverCard> {
  bool _insuredCourier = true;
  bool _freeShipping = true;

  void _notifyChanges() {
    widget.onChanged?.call(
      ListingLogistics(
        insuredCourier: _insuredCourier,
        sellerSponsorsFreeShipping: _freeShipping,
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
        borderRadius: BorderRadius.circular(17),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER
          Row(
            children: [
              const Icon(
                Icons.local_shipping_outlined,
                color: Color(0xFFFFA16C),
                size: 21,
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Logistics & Handover',
                  style: TextStyle(
                    color: Color(0xFFEAE6F0),
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              _statusBadge(),
            ],
          ),

          const SizedBox(height: 17),

          // INSURED COURIER OPTION
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF20212B),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 37,
                  height: 37,
                  decoration: const BoxDecoration(
                    color: Color(0xFF39245F),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.flight,
                    color: Color(0xFFD0B3FF),
                    size: 21,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'LootLoop Insured Air Courier',
                        style: TextStyle(
                          color: Color(0xFFEAE6F0),
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      const Text(
                        'Doorstep vault pickup & high-value transit coverage up to ₹5,00,000.',
                        style: TextStyle(
                          color: Color(0xFFB7AFC0),
                          fontSize: 11,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 5),

                Switch(
                  value: _insuredCourier,
                  activeThumbColor: Colors.white,
                  activeTrackColor: const Color(0xFF8738ED),
                  onChanged: (value) {
                    setState(() {
                      _insuredCourier = value;
                      _notifyChanges();
                    });
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          // SELLER-SPONSORED FREE SHIPPING
          InkWell(
            onTap: () {
              setState(() {
                _freeShipping = !_freeShipping;
                _notifyChanges();
              });
            },
            borderRadius: BorderRadius.circular(10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Checkbox(
                  value: _freeShipping,
                  onChanged: (value) {
                    setState(() {
                      _freeShipping = value ?? false;
                      _notifyChanges();
                    });
                  },
                  activeColor: const Color(0xFF8738ED),
                  checkColor: Colors.white,
                  side: const BorderSide(color: Color(0xFF8C7BA4)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),

                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Free Shipping sponsored by Seller',
                        style: TextStyle(
                          color: Color(0xFFEAE6F0),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Attracts 48% more opening bids from verified collectors.',
                        style: TextStyle(
                          color: Color(0xFFB7AFC0),
                          fontSize: 10,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF293B38),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        'Insured',
        style: TextStyle(
          color: Color(0xFF40DDA8),
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
