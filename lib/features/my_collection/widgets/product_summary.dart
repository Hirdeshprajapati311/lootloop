class ProductSummary {
  final String id;
  final String name;
  final String image;
  final String? productInfo;
  final String? condition;

  const ProductSummary({
    required this.id,
    required this.name,
    required this.image,
    this.productInfo,
    this.condition,
  });
}

sealed class CollectionEntry {
  const CollectionEntry();
  ProductSummary get product;
}

sealed class WatchlistDetails {
  const WatchlistDetails();
}

class ActiveListingEntry extends CollectionEntry {
  @override
  final ProductSummary product;

  final int totalBids;
  final int highestBid;
  final DateTime endTime;

  const ActiveListingEntry({
    required this.product,
    required this.totalBids,
    required this.highestBid,
    required this.endTime,
  });
}

class OutbidEntry extends CollectionEntry {
  @override
  final ProductSummary product;
  final int previousBid;
  final int currentBid;

  const OutbidEntry({
    required this.product,
    required this.previousBid,
    required this.currentBid,
  });
}

class WonEntry extends CollectionEntry {
  @override
  final ProductSummary product;
  final int hammerPrice;
  final String deliveryStatus;

  const WonEntry({
    required this.product,
    required this.hammerPrice,
    required this.deliveryStatus,
  });
}

class FixedPriceEntry extends CollectionEntry {
  @override
  final ProductSummary product;
  final int price;
  final int offers;
  const FixedPriceEntry({
    required this.product,
    required this.price,
    required this.offers,
  });
}

enum PaymentStatus { released, transit, canceled }

class SoldEntry extends CollectionEntry {
  @override
  final ProductSummary product;
  final int price;
  final DateTime soldOn;
  final PaymentStatus paymentStatus;

  const SoldEntry({
    required this.product,
    required this.price,
    required this.soldOn,
    required this.paymentStatus,
  });
}

class AuctionWatchDetails extends WatchlistDetails {
  final int currentBid;
  final int totalBids;
  final DateTime endTime;

  const AuctionWatchDetails({
    required this.currentBid,
    required this.totalBids,
    required this.endTime,
  });
}

class FixedPriceWatchDetails extends WatchlistDetails {
  final int price;

  const FixedPriceWatchDetails({required this.price});
}

class WatchListEntry extends CollectionEntry {
  @override
  final ProductSummary product;

  final WatchlistDetails details;

  const WatchListEntry({required this.product, required this.details});
}
