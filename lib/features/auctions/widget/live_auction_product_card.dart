import 'package:material_ui/material_ui.dart';

class LiveAuctionProductCard extends StatelessWidget {
  final String imagePath;
  final String productName;
  final String productSubtitle;
  final String closesIn;
  final int totalBids;
  final bool isBookmarked;
  final bool isVerified;

  final VoidCallback? onView360Tap;
  final VoidCallback? onBookmarkTap;

  const LiveAuctionProductCard({
    super.key,
    this.imagePath = 'assets/explore/images/sekio_watch.png',
    this.productName = 'Seiko Prospex Automatic',
    this.productSubtitle = '41mm • Stainless Steel • Full Set Box & Papers',
    this.closesIn = '00:47',
    this.totalBids = 43,
    this.isBookmarked = false,
    this.isVerified = true,
    this.onView360Tap,
    this.onBookmarkTap,
  });

  // 360 degree badge
  Widget _view360Badge() {
    return Material(
      color: const Color(0xFF171820).withValues(alpha: 0.9),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onView360Tap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.panorama_horizontal_rounded,
                color: Color(0xFFD7BFFF),
                size: 16,
              ),
              const SizedBox(width: 6),
              const Text(
                "360° VIEW ACTIVE",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Verified badge
  Widget _verifiedBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFF087F5B).withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.verified_rounded, color: Color(0xFF62F2C2), size: 14),
          SizedBox(width: 5),
          Text(
            "LOOTLOOP VERIFIED",
            style: TextStyle(
              color: Color(0xFF8CF5D0),
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  // Auction countdown
  Widget _countdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.local_fire_department_rounded,
              color: Color(0xFFFF8433),
              size: 15,
            ),
            SizedBox(width: 4),
            Text(
              "CLOSES IN",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
              ),
            ),
          ],
        ),

        const SizedBox(height: 5),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
          decoration: BoxDecoration(
            color: const Color(0xFF15151C),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: const Color(0xFFFF781F).withValues(alpha: 0.25),
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFF6A00).withValues(alpha: 0.15),
                blurRadius: 15,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                closesIn,
                style: const TextStyle(
                  color: Color(0xFFFFB38F),
                  fontSize: 23,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2.5,
                ),
              ),
              const SizedBox(width: 5),
              Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                  color: Color(0xFFFF781F),
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Total bids
  Widget _bidCount() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const Text(
          "TOTAL BIDS PLACED",
          style: TextStyle(
            color: Colors.white70,
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          "$totalBids",
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }

  // Product image section
  Widget _productImage() {
    return SizedBox(
      height: 265,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF101016),
                  Color(0xFF25212B),
                  Color(0xFF34303A),
                ],
              ),
            ),
          ),

          // Watch image
          // Full-size product image
          Positioned.fill(
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
              alignment: Alignment.center,
            ),
          ),

          // Dark gradient at bottom for overlay readability
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 115,
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Color(0xDD17171F)],
                ),
              ),
            ),
          ),

          // Top badges
          Positioned(
            top: 12,
            left: 12,
            right: 12,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [_view360Badge(), if (isVerified) _verifiedBadge()],
            ),
          ),

          // Timer and bids
          Positioned(
            bottom: 12,
            left: 14,
            right: 14,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [_countdown(), _bidCount()],
            ),
          ),
        ],
      ),
    );
  }

  // Product details
  Widget _productDetails() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15, 13, 12, 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  productName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    height: 1.3,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  productSubtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.65),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // Bookmark
          Material(
            color: const Color(0xFF30313D),
            shape: const CircleBorder(),
            child: InkWell(
              onTap: onBookmarkTap,
              customBorder: const CircleBorder(),
              child: SizedBox(
                width: 43,
                height: 43,
                child: Icon(
                  isBookmarked
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color:
                      isBookmarked ? const Color(0xFFD4B1FF) : Colors.white70,
                  size: 21,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF20212B),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withValues(alpha: 0.04)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [_productImage(), _productDetails()],
      ),
    );
  }
}
