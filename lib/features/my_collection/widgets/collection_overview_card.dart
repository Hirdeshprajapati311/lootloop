import 'package:material_ui/material_ui.dart';

class CollectionOverviewCard extends StatelessWidget {
  final int activeListings;
  final int wonAndOwned;
  final int savedWatch;

  // Values used to draw the trend line.
  final List<double> trend;

  const CollectionOverviewCard({
    super.key,
    this.activeListings = 4,
    this.wonAndOwned = 18,
    this.savedWatch = 12,
    this.trend = const [45, 48, 42, 43, 55, 46, 35, 39, 62, 54, 72],
  });

  Widget _stat({
    required String value,
    required String label,
    required Color color,
  }) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF9B9BA8),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _trendChart() {
    return SizedBox(
      height: 80,
      width: double.infinity,
      child: CustomPaint(painter: _SparklinePainter(values: trend)),
    );
  }

  Widget _statsContainer() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFF111218),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          _stat(
            value: activeListings.toString(),
            label: "Active Listings",
            color: const Color(0xFFE7E7EF),
          ),
          _stat(
            value: wonAndOwned.toString(),
            label: "Won & Owned",
            color: const Color(0xFF55DDB5),
          ),
          _stat(
            value: savedWatch.toString(),
            label: "Saved Watch",
            color: const Color(0xFFFFB38C),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF24252F),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.04)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [_trendChart(), const SizedBox(height: 7), _statsContainer()],
      ),
    );
  }
}

// Custom painter for the curved trend line.
class _SparklinePainter extends CustomPainter {
  final List<double> values;

  _SparklinePainter({required this.values});

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;

    final minValue = values.reduce((a, b) => a < b ? a : b);

    final maxValue = values.reduce((a, b) => a > b ? a : b);

    final range = maxValue - minValue;

    final points = List.generate(values.length, (i) {
      final x = (i / (values.length - 1)) * size.width;

      final normalized = range == 0 ? 0.5 : (values[i] - minValue) / range;

      final y = size.height * 0.85 - normalized * size.height * 0.7;

      return Offset(x, y);
    });

    final path = Path()..moveTo(points.first.dx, points.first.dy);

    for (int i = 1; i < points.length; i++) {
      final previous = points[i - 1];
      final current = points[i];

      final controlX = (previous.dx + current.dx) / 2;

      path.cubicTo(
        controlX,
        previous.dy,
        controlX,
        current.dy,
        current.dx,
        current.dy,
      );
    }

    // Glow behind the line.
    final glowPaint =
        Paint()
          ..color = const Color(0xFFB69AFF).withValues(alpha: 0.25)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 7
          ..strokeCap = StrokeCap.round
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);

    canvas.drawPath(path, glowPaint);

    // Main line.
    final linePaint =
        Paint()
          ..shader = const LinearGradient(
            colors: [Color(0xFFB69AFF), Color(0xFFD6B5FF)],
          ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3.0
          ..strokeCap = StrokeCap.round;

    canvas.drawPath(path, linePaint);

    // Green endpoint.
    final endPoint = points.last;

    canvas.drawCircle(endPoint, 3, Paint()..color = const Color(0xFF55DDB5));
  }

  @override
  bool shouldRepaint(covariant _SparklinePainter oldDelegate) {
    return oldDelegate.values != values;
  }
}
