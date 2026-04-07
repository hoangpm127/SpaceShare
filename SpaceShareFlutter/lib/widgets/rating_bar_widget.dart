import 'package:flutter/material.dart';

class RatingBarWidget extends StatelessWidget {
  final double value;
  final double maxValue;
  final Color? color;
  final double height;

  const RatingBarWidget({
    super.key,
    required this.value,
    this.maxValue = 5,
    this.color,
    this.height = 6,
  });

  @override
  Widget build(BuildContext context) {
    final pct = (value / maxValue).clamp(0.0, 1.0);
    final c = color ?? _ratingColor(value, maxValue);
    return LayoutBuilder(builder: (context, constraints) {
      return Container(
        height: height,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: const Color(0xFFE2E8F0),
          borderRadius: BorderRadius.circular(100),
        ),
        child: FractionallySizedBox(
          alignment: Alignment.centerLeft,
          widthFactor: pct,
          child: Container(
            decoration: BoxDecoration(
              color: c,
              borderRadius: BorderRadius.circular(100),
            ),
          ),
        ),
      );
    });
  }

  Color _ratingColor(double v, double max) {
    final pct = v / max;
    if (pct >= 0.8) return const Color(0xFF10B981);
    if (pct >= 0.5) return const Color(0xFFF59E0B);
    return const Color(0xFFEF4444);
  }
}

class StarRating extends StatelessWidget {
  final double rating;
  final double size;

  const StarRating({super.key, required this.rating, this.size = 14});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star, color: const Color(0xFFF59E0B), size: size),
        const SizedBox(width: 2),
        Text(rating.toStringAsFixed(1), style: TextStyle(fontSize: size, fontWeight: FontWeight.w600)),
      ],
    );
  }
}
