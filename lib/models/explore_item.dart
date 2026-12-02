import 'package:material_ui/material_ui.dart';

class ExploreItem {
  final String title;
  final String seller;
  final String image;
  final int price;
  final int? originalPrice;
  final double? rating;
  final AuctionType type;
  final int? totalBids;
  final String? size;
  final BidCondition? condition;
  final Tag? deliveryTag;
  final String? remainingTime;

  const ExploreItem({
    required this.title,
    required this.seller,
    required this.image,
    required this.price,
    this.originalPrice,
    this.rating,
    required this.type,
    this.totalBids,
    this.size,
    this.condition,
    this.deliveryTag,
    this.remainingTime,
  });
}

class BidCondition {
  final String label;
  final IconData icon;
  final Color color;

  const BidCondition({
    required this.label,
    required this.icon,
    required this.color,
  });

  static const active = BidCondition(
    label: "ACTIVE",
    icon: Icons.trending_up,
    color: Color(0xFF2E7D32),
  );

  static const hot = BidCondition(
    label: "HOT",
    icon: Icons.local_fire_department,
    color: Color(0xFFFF6D00),
  );

  static const mint = BidCondition(
    label: "MINT",
    icon: Icons.check_circle,
    color: Color(0xFF00BFA5),
  );
}

class Tag {
  final String tagName;
  final IconData? tagIcon;
  final Color tagColor;

  const Tag({
    required this.tagName,
    this.tagIcon,
    this.tagColor = const Color(0xFF00BFA5),
  });

  static const express = Tag(tagName: "EXPRESS", tagIcon: Icons.bolt_outlined);

  static const freeship = Tag(
    tagName: "FREESHIP",
    tagIcon: Icons.local_shipping_rounded,
  );

  static const sizeUK = Tag(tagName: "UK 8.5");
}

enum AuctionType { bid, drop }

final List<ExploreItem> exploreItems = [
  const ExploreItem(
    title: "Seiko Presage Cocktail Time",
    seller: "TimepieceIndia",
    image: "assets/explore/images/sekio_watch.png",
    price: 34500,
    rating: 4.9,
    remainingTime: "18m",
    totalBids: 8,
    type: AuctionType.bid,
    condition: BidCondition.active,
  ),

  const ExploreItem(
    title: "Sony WH-1000XMS Wireless Headphones",
    seller: "SoundHeaven",
    image: "assets/explore/images/sony_headphone.png",
    price: 22990,
    rating: 4.8,
    type: AuctionType.drop,
    originalPrice: 29990,
    deliveryTag: Tag.express,
  ),

  const ExploreItem(
    title: "Mewtwo VSTAR Rainbow Secret PSA",
    seller: "PokeVault.IN",
    image: "assets/explore/images/mewtwo_psa.png",
    price: 14200,
    rating: 5.0,
    remainingTime: "45m",
    totalBids: 16,
    type: AuctionType.bid,
    condition: BidCondition.hot,
  ),

  const ExploreItem(
    title: "Olympus OM-135mm SLR+50mm",
    seller: "RetroGlass",
    image: "assets/explore/images/fujifilm.png",
    price: 19800,
    rating: 4.7,
    remainingTime: "18m",
    type: AuctionType.bid,
    condition: BidCondition.mint,
  ),

  const ExploreItem(
    title: "Nike Dunk Low Retro Panda",
    seller: "SneakerSpot",
    image: "assets/explore/images/shoes.png",
    price: 11499,
    rating: 4.8,
    type: AuctionType.drop,
  ),

  const ExploreItem(
    title: "Keychorn Q1 Pro Wireless Custom",
    seller: "KeepHubs",
    image: "assets/explore/images/keyboard.png",
    price: 16500,
    rating: 4.8,
    type: AuctionType.drop,
    deliveryTag: Tag.express,
  ),
];
