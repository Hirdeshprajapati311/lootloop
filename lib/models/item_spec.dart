enum ItemCondition {
  brandNew('BRAND NEW'),
  likeNewMint('LIKE NEW/MINT'),
  gentlyUsed('GENTLY USED'),
  fair('FAIR'),
  forParts('FOR PARTS');

  final String label;

  const ItemCondition(this.label);

  static ItemCondition? tryParse(String? value) {
    if (value == null) return null;
    final upper = value.toUpperCase();
    for (final e in ItemCondition.values) {
      if (e.label.toUpperCase() == upper) return e;
    }
    return null;
  }
}

class ItemSpec {
  final String listingTitle;
  final String categoryMarketplace;
  final ItemCondition itemCondition;
  final String description;

  ItemSpec({
    required this.listingTitle,
    required this.categoryMarketplace,
    required this.itemCondition,
    required this.description,
  });

  ItemSpec copyWith({
    String? listingTitle,
    String? categoryMarketplace,
    ItemCondition? itemCondition,
    String? description,
  }) {
    return ItemSpec(
      listingTitle: listingTitle ?? this.listingTitle,
      categoryMarketplace: categoryMarketplace ?? this.categoryMarketplace,
      itemCondition: itemCondition ?? this.itemCondition,
      description: description ?? this.description,
    );
  }
}
