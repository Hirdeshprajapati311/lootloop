import 'package:lootloop_app/features/my_collection/widgets/product_summary.dart';

final List<CollectionEntry> collectionDummyData = [
  // ACTIVE LISTING
  ActiveListingEntry(
    product: const ProductSummary(
      id: 'P001',
      name: 'Leica M6 0.72 Black Chrome',
      image: 'assets/explore/images/leica_camera.png',
      productInfo: 'Film Camera • 2023',
      condition: 'Excellent',
    ),
    totalBids: 8,
    highestBid: 142000,
    endTime: DateTime.now().add(const Duration(hours: 2)),
  ),

  // FIXED PRICE LISTING
  FixedPriceEntry(
    product: const ProductSummary(
      id: 'P002',
      name: 'AirPods Max Space Gray',
      image: 'assets/explore/images/airpods_max.png',
      productInfo: 'Apple • Wireless Headphones',
      condition: 'Like New',
    ),
    price: 39999,
    offers: 2,
  ),

  // OUTBID
  OutbidEntry(
    product: const ProductSummary(
      id: 'P003',
      name: 'Rolex GMT-Master II 126710BLRO',
      image: 'assets/explore/images/rolex_watch.png',
      productInfo: 'Luxury Watch • 2022',
      condition: 'Pre-owned',
    ),
    previousBid: 420000,
    currentBid: 450000,
  ),

  // WON AUCTION
  WonEntry(
    product: const ProductSummary(
      id: 'P004',
      name: 'Travis Scott x AJ1 Low Reverse Mocha',
      image: 'assets/explore/images/travis_scott.png',
      productInfo: 'Nike • Limited Edition',
      condition: 'Deadstock',
    ),
    hammerPrice: 84000,
    deliveryStatus: 'In Transit',
  ),

  // WATCHLIST: AUCTION
  WatchListEntry(
    product: const ProductSummary(
      id: 'P005',
      name: 'Sony WH-1000XM5',
      image: 'assets/explore/images/sony_headphones.png',
      productInfo: 'Sony • Wireless Audio',
      condition: 'Brand New',
    ),
    details: AuctionWatchDetails(
      currentBid: 18500,
      totalBids: 12,
      endTime: DateTime.now().add(const Duration(hours: 5)),
    ),
  ),

  // WATCHLIST: FIXED PRICE
  WatchListEntry(
    product: const ProductSummary(
      id: 'P006',
      name: 'PS5 5th Anniversary Edition',
      image: 'assets/explore/images/ps5.png',
      productInfo: 'Sony • Gaming Console',
      condition: 'Brand New',
    ),
    details: FixedPriceWatchDetails(price: 65000),
  ),

  // SOLD
  SoldEntry(
    product: const ProductSummary(
      id: 'P007',
      name: 'Vintage Camera Collection',
      image: 'assets/explore/images/vintage_camera.png',
      productInfo: 'Collectibles • Vintage',
      condition: 'Good',
    ),
    price: 55000,
    soldOn: DateTime.now().subtract(const Duration(days: 2)),
    paymentStatus: PaymentStatus.released,
  ),
];
