class AuctionProduct {
  final String title;
  final String seller;
  final List<String> images;

  final int currentBid;
  final int nextMinimumBid;
  final int totalBids;
  final int totalBidders;

  final int? instantBuyPrice;
  final String remainingTime;

  final String condition;
  final String category;

  final String description;
  final Map<String, String> specifications;

  const AuctionProduct({
    required this.title,
    required this.seller,
    required this.images,
    required this.currentBid,
    required this.nextMinimumBid,
    required this.totalBids,
    required this.totalBidders,
    this.instantBuyPrice,
    required this.remainingTime,
    required this.condition,
    required this.category,
    required this.description,
    required this.specifications,
  });
}

const featuredAuction = AuctionProduct(
  title: "Sony PlayStation 5 Pro Spider-Man 2 Limited Edition Console",
  seller: "CyberLoot India",
  images: [
    "assets/images/ps5.png",
    "assets/images/ps51.png",
    "assets/images/ps52.png",
  ],
  currentBid: 68500,
  nextMinimumBid: 70000,
  totalBids: 24,
  totalBidders: 9,
  instantBuyPrice: 85000,
  remainingTime: "1h 10m",
  condition: "MINT / SEALED IN BOX",
  category: "Gaming/Consoles",
  description:
      "Authentic Collector-preserved PlayStation 5 Pro Spider-Man 2 Limited Edition Console package.",
  specifications: {
    "Included Plates": "Original Symbiote Faceplates",
    "Controller": "DualSense Spider-Man 2 Edition",
    "Voucher Code": "Unredeemed / Active Code",
    "Warranty": "1-Year Sony India + GST Bill",
  },
);
