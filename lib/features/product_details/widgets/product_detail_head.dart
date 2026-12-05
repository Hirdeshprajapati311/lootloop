import 'package:lootloop_app/models/auction_product.dart';
import 'package:material_ui/material_ui.dart';

class ProductDetailHead extends StatelessWidget {
  final AuctionProduct item;
  const ProductDetailHead({super.key, required this.item});

  Widget _imageCounter() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.photo_library_outlined,
            size: 13,
            color: Colors.white,
          ),
          const SizedBox(width: 5),
          Text(
            '1/${item.images.length}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _verifiedBadge() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 79, 130, 81).withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle, size: 20, color: Colors.greenAccent),
          SizedBox(width: 8),
          Text(
            'VERIFIED BY LOOTLOOP LAB',
            style: TextStyle(
              fontWeight: FontWeight.w900,
              color: Colors.greenAccent,
            ),
          ),
        ],
      ),
    );
  }

  Widget _productHead() {
    return Column(
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                item.condition,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: const Color.fromARGB(255, 190, 128, 201),
                ),
              ),
            ),
            SizedBox(width: 5),
            Text(
              "• ${item.category}",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        SizedBox(height: 10),

        Text(
          item.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 30,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 350,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(18)),
                child: Image.asset(
                  item.images[0],
                  width: double.infinity,
                  height: 350,
                  fit: BoxFit.cover,
                ),
              ),

              Positioned(bottom: 12, left: 12, child: _verifiedBadge()),

              Positioned(bottom: 12, right: 12, child: _imageCounter()),
            ],
          ),
        ),
        SizedBox(height: 30),
        _productHead(),
      ],
    );
  }
}
