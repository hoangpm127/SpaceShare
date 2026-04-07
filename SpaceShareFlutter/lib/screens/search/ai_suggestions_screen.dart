import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';
import '../../widgets/seat_cluster_card.dart';

class AiSuggestionsScreen extends StatelessWidget {
  const AiSuggestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final suggestions = mockClusters.where((c) => c.fitScore != null).toList()
      ..sort((a, b) => (b.fitScore ?? 0).compareTo(a.fitScore ?? 0));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Gợi ý cho bạn'),
      body: CustomScrollView(slivers: [
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [AppColors.primary, Color(0xFF7C3AED)]),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(children: [
              const Icon(Icons.auto_awesome, color: Colors.white, size: 28),
              const SizedBox(width: 12),
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('AI đang phân tích cho bạn', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
                Text('Dựa trên thói quen và sở thích của bạn.', style: TextStyle(fontSize: 12, color: Colors.white70)),
              ])),
            ]),
          ),
        )),
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: Text('${suggestions.length} gợi ý phù hợp', style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
        )),
        SliverList(delegate: SliverChildBuilderDelegate(
          (c, i) => SeatClusterCard(cluster: suggestions[i], showFitScore: true,
            onTap: () => context.push('/cluster-detail?clusterId=${suggestions[i].clusterId}')),
          childCount: suggestions.length,
        )),
        const SliverPadding(padding: EdgeInsets.only(bottom: 24)),
      ]),
    );
  }
}
