class Bidder {
  final String bidderName;
  final String location;
  final int bidTime;
  final int bidAmount;

  Bidder({
    required this.bidderName,
    required this.location,
    required this.bidTime,
    required this.bidAmount,
  });
}

final List<Bidder> bidders = [
  Bidder(
    bidderName: "Bikram Renda",
    location: "Bengaluru",
    bidTime: 6,
    bidAmount: 67800,
  ),
  Bidder(
    bidderName: "Ananya Sharma",
    location: "Mumbai",
    bidTime: 9,
    bidAmount: 67200,
  ),
  Bidder(
    bidderName: "Rohit Verma",
    location: "Delhi",
    bidTime: 13,
    bidAmount: 66500,
  ),
  Bidder(
    bidderName: "Priya Nair",
    location: "Kochi",
    bidTime: 18,
    bidAmount: 65900,
  ),
  Bidder(
    bidderName: "Arjun Mehta",
    location: "Pune",
    bidTime: 24,
    bidAmount: 65200,
  ),
  Bidder(
    bidderName: "Sneha Iyer",
    location: "Chennai",
    bidTime: 31,
    bidAmount: 64700,
  ),
  Bidder(
    bidderName: "Karan Malhotra",
    location: "Hyderabad",
    bidTime: 38,
    bidAmount: 64000,
  ),
  Bidder(
    bidderName: "Divya Pillai",
    location: "Ahmedabad",
    bidTime: 45,
    bidAmount: 63400,
  ),
  Bidder(
    bidderName: "Vikram Singh",
    location: "Jaipur",
    bidTime: 52,
    bidAmount: 62800,
  ),
];
