import 'package:material_ui/material_ui.dart';

class CurrentWinningBidCard extends StatelessWidget {
  final String winningBid;
  final String marketValue;
  final String winnerName;
  final String winnerRank;

  final bool reserveMet;
  final bool isInLead;

  final VoidCallback? onWinnerTap;

  const CurrentWinningBidCard({
    super.key,
    this.winningBid = "₹9,80,000",
    this.marketValue = "₹12,50,000",
    this.winnerName = "Rajesh_Mumbai",
    this.winnerRank = "RANK #1",
    this.reserveMet = true,
    this.isInLead = true,
    this.onWinnerTap,
  });

  // Reserve status badge
  Widget _reserveBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFF075C4B).withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.trending_up_rounded,
            color: Color(0xFF55DDB5),
            size: 13,
          ),
          const SizedBox(width: 4),
          Text(
            reserveMet ? "Reserve Met" : "Reserve Not Met",
            style: TextStyle(
              color:
                  reserveMet
                      ? const Color(0xFF55DDB5)
                      : const Color(0xFFFFA16D),
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  // Top heading
  Widget _heading() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "CURRENT WINNING BID",
          style: TextStyle(
            color: Color(0xFFFFB59E),
            fontSize: 10,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.7,
          ),
        ),
        _reserveBadge(),
      ],
    );
  }

  // Bid amount and market value
  Widget _bidDetails() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            winningBid,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 27,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.2,
            ),
          ),
        ),

        const SizedBox(width: 8),

        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text(
              "EST. MARKET VALUE",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 9,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              marketValue,
              style: const TextStyle(
                color: Color(0xFFE3D8EF),
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Leader information
  Widget _leaderStrip() {
    return Material(
      color: const Color(0xFF171820).withValues(alpha: 0.9),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onWinnerTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
          child: Row(
            children: [
              // Winner avatar
              Container(
                width: 23,
                height: 23,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFFF781F),
                ),
                child: const Icon(
                  Icons.person_rounded,
                  size: 15,
                  color: Colors.white,
                ),
              ),

              const SizedBox(width: 7),

              // Winner name
              Expanded(
                child: Text(
                  winnerName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(width: 5),

              // Rank badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFF302342),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  winnerRank,
                  style: const TextStyle(
                    color: Color(0xFFD5B4FF),
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),

              const SizedBox(width: 9),

              // Leading status
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.shield_outlined,
                    size: 13,
                    color: isInLead ? const Color(0xFF55DDB5) : Colors.white54,
                  ),
                  const SizedBox(width: 3),
                  Text(
                    isInLead ? "In Lead" : "Outbid",
                    style: TextStyle(
                      color:
                          isInLead ? const Color(0xFF55DDB5) : Colors.white54,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(19),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF292333), Color(0xFF282331), Color(0xFF38254B)],
          stops: [0.0, 0.55, 1.0],
        ),
        border: Border.all(
          color: const Color(0xFFB78BFF).withValues(alpha: 0.12),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF8D42D5).withValues(alpha: 0.10),
            blurRadius: 20,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _heading(),

          const SizedBox(height: 9),

          _bidDetails(),

          const SizedBox(height: 12),

          _leaderStrip(),
        ],
      ),
    );
  }
}
