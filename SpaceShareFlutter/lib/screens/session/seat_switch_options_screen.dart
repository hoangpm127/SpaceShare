import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';
import '../../widgets/seat_cluster_card.dart';

class SeatSwitchOptionsScreen extends StatelessWidget {
  const SeatSwitchOptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final available = mockClusters.where((c) => c.status == 'available' && c.clusterId != 'cl1').toList();
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Chọn chỗ mới'),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppColors.warning.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12)),
            child: const Row(children: [
              Icon(Icons.info_outline, size: 16, color: AppColors.warning),
              SizedBox(width: 8),
              Expanded(child: Text('Phí đổi chỗ: 5.000₫ / lần (miễn phí lần đầu hôm nay)',
                style: TextStyle(fontSize: 12, color: AppColors.text))),
            ]),
          ),
        ),
        Expanded(child: ListView.builder(
          itemCount: available.length,
          itemBuilder: (c, i) => SeatClusterCard(
            cluster: available[i], showFitScore: true,
            onTap: () => context.push('/seat-switch-confirmation?clusterId=${available[i].clusterId}'),
          ),
        )),
      ]),
    );
  }
}
