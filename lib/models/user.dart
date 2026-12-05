import 'package:material_ui/material_ui.dart';

abstract final class TryParse {
  static T? fromLabel<T extends Enum>(
    List<T> values,
    String? value,
    String Function(T) labelOf,
  ) {
    if (value == null || value.trim().isEmpty) return null;
    final upper = value.trim().toUpperCase();
    for (final e in values) {
      if (labelOf(e).toUpperCase() == upper) return e;
    }
    return null;
  }
}

enum CollectorLevel {
  pro("PRO COLLECTOR", Icons.diamond_outlined, Colors.deepPurple),
  rookie("ROOKIE COLLECTOR", Icons.workspace_premium, Colors.blue),
  novice("NOVICE COLLECTOR", Icons.spa, Colors.teal);

  final String label;
  final IconData icon;
  final Color color;

  const CollectorLevel(this.label, this.icon, this.color);
  static CollectorLevel? tryParse(String? value) =>
      TryParse.fromLabel(CollectorLevel.values, value, (e) => e.label);
}

enum SellerTrust {
  standard("STANDARD SELLER", Icons.storefront, Colors.grey),
  rising("RISING SELLER", Icons.trending_up_outlined, Colors.amber),
  verified("VERIFIED SELLER", Icons.check_circle, Colors.green);

  final String label;
  final IconData icon;
  final Color color;
  const SellerTrust(this.label, this.icon, this.color);

  static SellerTrust? tryParse(String? value) =>
      TryParse.fromLabel(SellerTrust.values, value, (e) => e.label);
}

class User {
  final String name;
  final String? profileImage;
  final CollectorLevel collectorLevel;
  final SellerTrust sellerTrust;
  final String userName;
  final DateTime joinedDate;
  final String location;

  final double? rating;
  final int reviewCount;

  const User({
    required this.name,
    this.profileImage,
    this.collectorLevel = CollectorLevel.rookie,
    this.sellerTrust = SellerTrust.standard,
    required this.userName,
    required this.joinedDate,
    required this.location,
    this.rating,
    this.reviewCount = 0,
  });
}

final user = User(
  name: "Aarav Sharma",
  userName: "@aarav_drops",
  joinedDate: DateTime(2023, 4, 12),
  location: "BENGALURU",
  rating: 4.9,
);
