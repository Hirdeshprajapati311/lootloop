class FixedPriceInventory {
  final int sellingPrice;
  final int? originalMrp;
  final bool acceptOffers;
  final int quantity;

  const FixedPriceInventory({
    required this.sellingPrice,
    this.originalMrp,
    required this.acceptOffers,
    required this.quantity,
  });
}
