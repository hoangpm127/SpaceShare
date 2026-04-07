import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';

class NavigationPreviewScreen extends StatefulWidget {
  final String locationId;
  const NavigationPreviewScreen({super.key, required this.locationId});

  @override
  State<NavigationPreviewScreen> createState() => _NavigationPreviewScreenState();
}

class _NavigationPreviewScreenState extends State<NavigationPreviewScreen> {
  String _mode = 'walk';

  @override
  Widget build(BuildContext context) {
    final loc = mockLocations.firstWhere(
      (l) => l.locationId == widget.locationId,
      orElse: () => mockLocations[0],
    );

    return Scaffold(
      backgroundColor: const Color(0xFFE8F2E8),
      appBar: AppHeader(title: 'Chỉ đường', centerTitle: true),
      body: Stack(children: [
        // Map placeholder background
        Positioned.fill(
          child: Container(
            color: const Color(0xFFE8F2E8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 76,
                  height: 76,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.75),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.directions,
                    size: 38,
                    color: Color(0xFF94A3B8),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Bản đồ chỉ đường',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF94A3B8),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Bottom info card
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: SafeArea(
            child: Container(
              margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 24,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Location name
                    Text(
                      loc.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      loc.address,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Distance / time pills
                    Row(children: [
                      _infoPill(
                        Icons.directions_walk,
                        '${loc.etaMinutes ?? 5} phút đi bộ',
                        AppColors.primary,
                      ),
                      const SizedBox(width: 10),
                      _infoPill(
                        Icons.straighten,
                        '${loc.distanceKm ?? 0.5} km',
                        const Color(0xFF64748B),
                      ),
                    ]),
                    const SizedBox(height: 16),

                    // Lối vào
                    const Text(
                      'Lối vào',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Cổng chính mặt đường, tầng 1.',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Transport mode buttons
                    Row(children: [
                      _modeBtn('walk', Icons.directions_walk, 'Đi bộ'),
                      const SizedBox(width: 8),
                      _modeBtn('motorbike', Icons.motorcycle, 'Xe máy'),
                      const SizedBox(width: 8),
                      _modeBtn('car', Icons.directions_car_outlined, 'Ô tô'),
                      const SizedBox(width: 8),
                      _modeBtn('taxi', Icons.local_taxi_outlined, 'Taxi'),
                    ]),
                    const SizedBox(height: 16),

                    // CTA
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: () => _openGoogleMaps(loc),
                        icon: const Icon(Icons.directions, size: 20),
                        label: const Text(
                          'Chỉ đường bằng Google Maps',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF10B981),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }

  // ── Open Google Maps with directions ──────────────────────────────────────
  Future<void> _openGoogleMaps(dynamic loc) async {
    // Travel mode mapping: Google Maps uses 'd' (driving), 'w' (walking),
    // 'b' (bicycling) – no separate motorbike/taxi, default to driving.
    final travelMode = switch (_mode) {
      'walk'      => 'w',
      'car'       => 'd',
      'taxi'      => 'd',
      _           => 'd', // motorbike → driving
    };

    final lat = loc.lat as double;
    final lng = loc.lng as double;
    final name = Uri.encodeComponent(loc.name as String);

    // Universal Google Maps directions URL (works in both app and browser)
    final uri = Uri.parse(
      'https://www.google.com/maps/dir/?api=1'
      '&destination=$lat,$lng'
      '&destination_place_id=$name'
      '&travelmode=$travelMode'
      '&dir_action=navigate',
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Widget _infoPill(IconData icon, String label, Color color) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      );

  Widget _modeBtn(String mode, IconData icon, String label) {
    final sel = _mode == mode;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _mode = mode),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: sel ? AppColors.primary : const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon,
                  size: 20,
                  color: sel ? Colors.white : AppColors.textSecondary),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: sel ? Colors.white : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}