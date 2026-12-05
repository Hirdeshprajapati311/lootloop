enum AuctionDuration {
  oneHour('1 HOUR', 'FLASH'),
  twentyFourHours('24 HRS', 'FAST'),
  threeDays('3 DAYS', 'WEEKEND'),
  sevenDays('7 DAYS', 'SELECTED');

  final String label;
  final String subtitle;

  const AuctionDuration(this.label, this.subtitle);
}

class AuctionEconomics {
  final int startingMinimumBid;
  final bool reservePriceEnabled;
  final int? reservePrice;
  final AuctionDuration duration;
  final int? instantBuyoutPrice;

  const AuctionEconomics({
    required this.startingMinimumBid,
    required this.reservePriceEnabled,
    this.reservePrice,
    required this.duration,
    this.instantBuyoutPrice,
  });
}
