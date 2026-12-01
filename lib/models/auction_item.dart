class AuctionTimeLimitedItem {
  String title;
  String subtitle;
  String image;
  int currentBid;
  int bidsCount;
  String remainingTime;

  AuctionTimeLimitedItem({
    required this.title,
    required this.subtitle,
    required this.image,
    required this.currentBid,
    required this.bidsCount,
    required this.remainingTime,
  });
}
