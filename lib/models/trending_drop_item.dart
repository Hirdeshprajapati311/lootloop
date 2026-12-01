class TrendingDropItem {
  final String title;
  final String seller;
  final String image;
  final int price;
  final int? originalPrice;
  final String? discount;
  final double? rating;

  const TrendingDropItem({
    required this.title,
    required this.seller,
    required this.image,
    required this.price,
    this.originalPrice,
    this.discount,
    this.rating,
  });
}

final List<TrendingDropItem> trendingDrops = [
  const TrendingDropItem(
    title: 'Nothing Ear (2) Black',
    seller: 'TechLabb (Mumbai)',
    image: 'assets/images/nothing_ear.png',
    price: 7999,
    originalPrice: 9999,
    discount: '20% OFF',
  ),

  const TrendingDropItem(
    title: 'Fujifilm X100V Silver',
    seller: 'CameraVault (BLR)',
    image: 'assets/images/fujifilm.png',
    price: 132000,
    rating: 5.0,
  ),

  const TrendingDropItem(
    title: 'Supreme BOGO Hoodie',
    seller: 'HypeKicks_IN',
    image: 'assets/images/supreme_hoodie.png',
    price: 28500,
    rating: 4.9,
  ),

  const TrendingDropItem(
    title: 'Apple Watch Ultra 2',
    seller: 'iResell Pune',
    image: 'assets/images/apple_watch.png',
    price: 64999,
    rating: 4.8,
  ),
];
