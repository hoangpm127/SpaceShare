import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';
import '../../widgets/empty_state_widget.dart';

class PlacesYouSatScreen extends StatelessWidget {
  const PlacesYouSatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sessions = mockSessions;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Nơi đã ngồi'),
      body: sessions.isEmpty
          ? const EmptyStateWidget(icon: Icons.place_outlined, title: 'Chưa có lịch sử', subtitle: 'Các địa điểm bạn đã ghé thăm sẽ hiện ở đây')
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: sessions.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final s = sessions[i];
                return InkWell(
                  onTap: () => context.push('/location-detail', extra: s.location),
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
                    child: Row(children: [
                      Container(
                        width: 48, height: 48,
                        decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(14)),
                        child: const Icon(Icons.place_outlined, color: AppColors.primary, size: 24),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(s.location?.name ?? 'Địa điểm', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text)),
                        Text(s.cluster?.displayName ?? '', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                      ])),
                      Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                        Text(s.checkinAt.substring(0, 10), style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                        const SizedBox(height: 4),
                        Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: const Color(0xFFD1FAE5), borderRadius: BorderRadius.circular(20)), child: Text('${((s.totalCost ?? 0) / 1000).toStringAsFixed(0)}k₫', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.success))),
                      ]),
                    ]),
                  ),
                );
              },
            ),
    );
  }
}
