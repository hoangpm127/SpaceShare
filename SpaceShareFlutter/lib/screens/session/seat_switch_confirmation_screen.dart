import 'package:flutter/material.dart';
import '../../models/models.dart';
import 'package:go_router/go_router.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_header.dart';
import '../../widgets/app_chip.dart';

class SeatSwitchConfirmationScreen extends StatelessWidget {
  final String clusterId;
  const SeatSwitchConfirmationScreen({super.key, required this.clusterId});

  @override
  Widget build(BuildContext context) {
    final newCluster = mockClusters.firstWhere((c) => c.clusterId == clusterId, orElse: () => mockClusters[1]);
    final oldCluster = mockClusters[0];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Xác nhận đổi chỗ'),
      body: Column(children: [
        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // From → To
            Row(children: [
              Expanded(child: _clusterMini(oldCluster, 'Chỗ hiện tại', const Color(0xFFF1F5F9), AppColors.textSecondary)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Container(
                  width: 36, height: 36,
                  decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), shape: BoxShape.circle),
                  child: const Icon(Icons.arrow_forward, size: 18, color: AppColors.primary),
                ),
              ),
              Expanded(child: _clusterMini(newCluster, 'Chỗ mới', AppColors.success.withValues(alpha: 0.08), AppColors.success)),
            ]),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
              child: Column(children: [
                _infoRow('Phí đổi chỗ', 'Miễn phí (lần đầu)', AppColors.success),
                const SizedBox(height: 10),
                _infoRow('Giá mới', formatCurrency(newCluster.pricePerHour) + '/giờ', AppColors.primary),
                const SizedBox(height: 10),
                _infoRow('Chỗ trống', '${newCluster.availableCount} chỗ còn lại', AppColors.success),
              ]),
            ),
            const SizedBox(height: 20),
            const Text('Tiện ích tại chỗ mới', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: newCluster.amenityTags.map((t) => AppChip(label: t)).toList()),
          ]),
        )),
        SafeArea(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            Expanded(child: AppButton(label: 'Huỷ', variant: AppButtonVariant.outline, onPressed: () => context.pop())),
            const SizedBox(width: 10),
            Expanded(flex: 2, child: AppButton(label: 'Xác nhận đổi chỗ',
              onPressed: () => context.go('/active-session'))),
          ]),
        )),
      ]),
    );
  }

  Widget _clusterMini(cluster, String label, Color bg, Color color) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: color.withValues(alpha: 0.7))),
      const SizedBox(height: 4),
      Text(cluster.displayName, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.text)),
    ]),
  );

  Widget _infoRow(String label, String value, Color valueColor) => Row(children: [
    Text(label, style: const TextStyle(fontSize: 14, color: AppColors.textSecondary)),
    const Spacer(),
    Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: valueColor)),
  ]);
}
