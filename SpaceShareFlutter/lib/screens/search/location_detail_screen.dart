import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_chip.dart';
import '../../widgets/rating_bar_widget.dart';
import '../../widgets/seat_cluster_card.dart';

class LocationDetailScreen extends StatelessWidget {
  final String locationId;
  const LocationDetailScreen({super.key, required this.locationId});

  @override
  Widget build(BuildContext context) {
    final loc = mockLocations.firstWhere((l) => l.locationId == locationId, orElse: () => mockLocations[0]);
    final clusters = mockClusters.where((c) => c.locationId == locationId).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(slivers: [
        SliverAppBar(
          expandedHeight: 200,
          pinned: true,
          backgroundColor: AppColors.primary,
          flexibleSpace: FlexibleSpaceBar(
            title: Text(loc.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            background: Container(
              color: AppColors.primary.withValues(alpha: 0.15),
              child: const Center(child: Icon(Icons.storefront, size: 64, color: AppColors.primary)),
            ),
          ),
          leading: GestureDetector(
            onTap: () => context.pop(),
            child: Container(margin: const EdgeInsets.all(8), decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
              child: const Icon(Icons.arrow_back_ios_new, size: 18, color: AppColors.text)),
          ),
        ),
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              StarRating(rating: loc.rating, size: 16),
              const SizedBox(width: 6),
              Text('(${loc.reviewCount} đánh giá)', style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
              const Spacer(),
              const Icon(Icons.access_time, size: 14, color: AppColors.textSecondary),
              const SizedBox(width: 4),
              Text(loc.openHours, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
            ]),
            const SizedBox(height: 8),
            Row(children: [
              const Icon(Icons.location_on_outlined, size: 14, color: AppColors.textSecondary),
              const SizedBox(width: 4),
              Expanded(child: Text(loc.address, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary))),
            ]),
            const SizedBox(height: 16),
            Wrap(spacing: 8, runSpacing: 8, children: loc.amenities.map((a) => AppChip(label: a)).toList()),
            const SizedBox(height: 20),
            Row(children: [
              Expanded(child: AppButton(label: 'Chỉ đường', variant: AppButtonVariant.outline,
                leftIcon: Icons.directions, onPressed: () async {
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
                })),
              const SizedBox(width: 10),
              Expanded(child: AppButton(label: 'Walk-in QR', variant: AppButtonVariant.secondary,
                leftIcon: Icons.qr_code_scanner, onPressed: () => context.push('/walk-in-qr?clusterId=${clusters.isNotEmpty ? clusters[0].clusterId : "cl1"}'))),
            ]),
            const SizedBox(height: 24),
            const Text('Khu vực ngồi', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.text)),
          ]),
        )),
        if (clusters.isEmpty)
          const SliverToBoxAdapter(child: Center(child: Padding(
            padding: EdgeInsets.all(40),
            child: Text('Chưa có khu vực nào', style: TextStyle(color: AppColors.textSecondary)),
          )))
        else
          SliverList(delegate: SliverChildBuilderDelegate(
            (c, i) => SeatClusterCard(cluster: clusters[i],
              onTap: () => context.push('/cluster-detail?clusterId=${clusters[i].clusterId}')),
            childCount: clusters.length,
          )),
        const SliverPadding(padding: EdgeInsets.only(bottom: 24)),
      ]),
    );
  }
}
