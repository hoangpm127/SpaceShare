import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/mock_data.dart';
import '../../models/models.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_chip.dart';

class MapResultBottomSheet extends StatelessWidget {
  final String clusterId;
  const MapResultBottomSheet({super.key, required this.clusterId});

  @override
  Widget build(BuildContext context) {
    final cluster = mockClusters.firstWhere((c) => c.clusterId == clusterId, orElse: () => mockClusters[0]);
    final loc = cluster.location ?? mockLocations[0];
    final statusColor = cluster.status == 'available' ? AppColors.success : cluster.status == 'waiting' ? AppColors.warning : AppColors.error;
    final statusLabel = cluster.status == 'available' ? 'Còn chỗ' : cluster.status == 'waiting' ? 'Đang chờ' : 'Hết chỗ';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.close), onPressed: () => context.pop()),
        title: const Text('Thông tin khu vực', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.text)),
      ),
      body: Column(children: [
        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Header
            Row(children: [
              Expanded(child: Text(cluster.displayName, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.text))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: statusColor.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(100)),
                child: Text(statusLabel, style: TextStyle(fontSize: 12, color: statusColor, fontWeight: FontWeight.w600)),
              ),
            ]),
            const SizedBox(height: 4),
            Row(children: [
              const Icon(Icons.location_on_outlined, size: 14, color: AppColors.textSecondary),
              const SizedBox(width: 4),
              Expanded(child: Text(loc.name, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary))),
            ]),
            const SizedBox(height: 16),
            // Stats row
            Row(children: [
              _stat(Icons.chair_outlined, '${cluster.availableCount}/${cluster.capacityTotal}', 'chỗ trống', statusColor),
              const SizedBox(width: 12),
              _stat(Icons.payments_outlined, formatCurrency(cluster.pricePerHour), '/giờ', AppColors.primary),
              const SizedBox(width: 12),
              _stat(Icons.star, loc.rating.toStringAsFixed(1), '(${loc.reviewCount})', AppColors.warning),
            ]),
            const SizedBox(height: 20),
            // Amenities
            const Text('Tiện ích', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: cluster.amenityTags.map((t) => AppChip(label: t)).toList()),
            const SizedBox(height: 20),
            // Vibes
            if (cluster.vibeTags.isNotEmpty) ...[
              const Text('Không khí', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text)),
              const SizedBox(height: 8),
              Wrap(spacing: 8, runSpacing: 8, children: cluster.vibeTags.map((t) => AppChip(label: t, selectedColor: const Color(0xFF7C3AED), selected: true)).toList()),
            ],
          ]),
        )),
        // CTA buttons
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(children: [
            Row(children: [
              Expanded(child: AppButton(
                label: 'Chỉ đường',
                variant: AppButtonVariant.outline,
                leftIcon: Icons.navigation_outlined,
                onPressed: () async {
                  final uri = Uri.parse(
                    'https://www.google.com/maps/dir/?api=1'
                    '&destination=${loc.lat},${loc.lng}'
                    '&travelmode=d&dir_action=navigate',
                  );
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  } else {
                    await launchUrl(
                      Uri.parse('https://maps.google.com/?q=${loc.lat},${loc.lng}'),
                      mode: LaunchMode.externalApplication,
                    );
                  }
                },
              )),
              const SizedBox(width: 8),
              Expanded(child: AppButton(
                label: 'Chi tiết',
                variant: AppButtonVariant.secondary,
                onPressed: () => context.push('/cluster-detail?clusterId=${cluster.clusterId}'),
              )),
            ]),
            const SizedBox(height: 10),
            AppButton(
              label: cluster.status == 'available' ? 'Đặt nhanh' : 'Vào danh sách chờ',
              onPressed: cluster.status != 'busy' ? () => context.push('/cluster-detail?clusterId=${cluster.clusterId}') : null,
              fullWidth: true,
            ),
          ]),
        ),
      ]),
    );
  }

  Widget _stat(IconData icon, String val, String sub, Color color) => Expanded(child: Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(color: color.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(12)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [Icon(icon, size: 14, color: color), const SizedBox(width: 4), Text(val, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: color))]),
      Text(sub, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
    ]),
  ));
}
