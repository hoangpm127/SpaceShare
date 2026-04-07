import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

// ─────────────────────────────────────────────────────────────────────────────
// SeatClusterCard — canonical cluster card used across the whole app.
//
// Layout (top → bottom):
//   Row 1 : Tên chỗ  +  [% phù hợp badge]
//   Row 2 : 🏪 Tên quán
//   Row 3 : chips — [x/y trống]  [giá/giờ]  [⭐ sao]  [📍 km]
//
// Left accent bar colour-coded by status (green / amber / red).
// ─────────────────────────────────────────────────────────────────────────────

class SeatClusterCard extends StatelessWidget {
  final SeatClusterModel cluster;
  final VoidCallback? onTap;

  // Keep flags for call-site backward compat (all ignored in layout now —
  // chips only appear when the data is actually present on the model).
  final bool showFitScore;
  final bool showDistance;
  final bool showRating;
  final bool showAmenities;

  const SeatClusterCard({
    super.key,
    required this.cluster,
    this.onTap,
    this.showFitScore  = false,
    this.showDistance  = true,
    this.showRating    = true,
    this.showAmenities = false,
  });

  // ── Derived values ──────────────────────────────────────────────────────────

  Color get _statusColor {
    switch (cluster.status) {
      case 'available': return AppColors.success;
      case 'waiting':   return AppColors.warning;
      default:          return AppColors.error;
    }
  }

  // ── Build ───────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final loc   = cluster.location;
    final color = _statusColor;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── Left accent bar ────────────────────────────────
                Container(width: 4, color: color),

                // ── Card body ──────────────────────────────────────
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(13, 12, 13, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        // ── Row 1: Tên chỗ  +  Mức độ phù hợp ──────
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Text(
                                cluster.displayName,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.text,
                                  height: 1.2,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (cluster.fitScore != null) ...[
                              const SizedBox(width: 6),
                              _fitBadge(cluster.fitScore!),
                            ],
                          ],
                        ),

                        // ── Row 2: Tên quán ──────────────────────────
                        if (loc != null) ...[
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(
                                Icons.storefront_outlined,
                                size: 12,
                                color: AppColors.textSecondary,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  loc.name,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],

                        const SizedBox(height: 10),

                        // ── Row 3: chips ─────────────────────────────
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [

                            // x/y trống
                            _chip(
                              icon: Icons.chair_outlined,
                              label: '${cluster.availableCount}/${cluster.capacityTotal} trống',
                              iconColor: color,
                              textColor: color,
                              bgColor: color.withValues(alpha: 0.10),
                            ),

                            // Giá tiền
                            _chip(
                              icon: Icons.payments_outlined,
                              label: '${_compactPrice(cluster.pricePerHour)}/giờ',
                              iconColor: AppColors.primary,
                              textColor: AppColors.primary,
                              bgColor: AppColors.primary.withValues(alpha: 0.08),
                            ),

                            // Số sao đánh giá
                            if (loc != null && loc.rating > 0)
                              _chip(
                                icon: Icons.star_rounded,
                                label: loc.rating.toStringAsFixed(1),
                                iconColor: const Color(0xFFF59E0B),
                                textColor: const Color(0xFFF59E0B),
                                bgColor: const Color(0xFFF59E0B).withValues(alpha: 0.10),
                              ),

                            // Cách ... km
                            if (loc != null && loc.distanceKm != null)
                              _chip(
                                icon: Icons.near_me_outlined,
                                label: '${loc.distanceKm!.toStringAsFixed(1)} km',
                                iconColor: AppColors.textSecondary,
                                textColor: AppColors.textSecondary,
                                bgColor: const Color(0xFFF1F5F9),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Helper widgets ──────────────────────────────────────────────────────────

  /// Formats a VND amount as compact "k" notation, e.g. 5000 → "5k", 5500 → "5.5k".
  String _compactPrice(double amount) {
    final k = amount / 1000;
    if (k == k.truncateToDouble()) {
      return '${k.toInt()}k';
    }
    return '${k.toStringAsFixed(1)}k';
  }

  Widget _chip({
    required IconData icon,
    required String label,
    required Color iconColor,
    required Color textColor,
    required Color bgColor,
  }) =>
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 12, color: iconColor),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
          ],
        ),
      );

  Widget _fitBadge(double score) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(100),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.auto_awesome, size: 10, color: AppColors.primary),
          const SizedBox(width: 3),
          Text(
            '${score.round()}% phù hợp',
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ]),
      );
}

