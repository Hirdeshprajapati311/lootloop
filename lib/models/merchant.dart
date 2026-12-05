class Merchant {
  final String name;
  final String image;
  final double rating;
  final int reviewCount;
  final bool isVerified;
  final String verificationLabel;
  final String dispatchLabel;

  const Merchant({
    required this.name,
    required this.image,
    required this.rating,
    required this.reviewCount,
    required this.isVerified,
    required this.verificationLabel,
    required this.dispatchLabel,
  });
}

const featuredMerchant = Merchant(
  name: 'CyberLoot India',
  image: 'assets/images/cyberloot.png',
  rating: 4.9,
  reviewCount: 428,
  isVerified: true,
  verificationLabel: 'Pro Verified Merchant',
  dispatchLabel: '100% On-time dispatch',
);
