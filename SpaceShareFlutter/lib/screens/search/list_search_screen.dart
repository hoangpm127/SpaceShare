import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../data/mock_data.dart';
import '../../store/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';
import '../../widgets/seat_cluster_card.dart';

class ListSearchScreen extends StatefulWidget {
  const ListSearchScreen({super.key});
  @override
  State<ListSearchScreen> createState() => _ListSearchScreenState();
}

class _ListSearchScreenState extends State<ListSearchScreen> {
  String _sort = 'nearest';

  @override
  Widget build(BuildContext context) {
    final sorted = [...mockClusters]..sort((a, b) {
      if (_sort == 'price') return a.pricePerHour.compareTo(b.pricePerHour);
      if (_sort == 'rating') return (b.location?.rating ?? 0).compareTo(a.location?.rating ?? 0);
      return (a.location?.distanceKm ?? 0).compareTo(b.location?.distanceKm ?? 0);
    });
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppHeader(
        title: 'Danh sách chỗ ngồi',
        rightAction: IconButton(icon: const Icon(Icons.tune, size: 22), onPressed: () => context.push('/list-filter')),
      ),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Row(children: [
            Text('${sorted.length} kết quả', style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
            const Spacer(),
            PopupMenuButton<String>(
              initialValue: _sort,
              onSelected: (v) => setState(() => _sort = v),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFFE2E8F0))),
                child: Row(children: [
                  const Icon(Icons.sort, size: 16, color: AppColors.primary),
                  const SizedBox(width: 4),
                  Text(_sort == 'nearest' ? 'Gần nhất' : _sort == 'price' ? 'Giá thấp' : 'Đánh giá', style: const TextStyle(fontSize: 13, color: AppColors.text)),
                  const Icon(Icons.keyboard_arrow_down, size: 16, color: AppColors.text),
                ]),
              ),
              itemBuilder: (_) => [
                const PopupMenuItem(value: 'nearest', child: Text('Gần nhất')),
                const PopupMenuItem(value: 'price', child: Text('Giá thấp nhất')),
                const PopupMenuItem(value: 'rating', child: Text('Đánh giá cao nhất')),
              ],
            ),
          ]),
        ),
        Expanded(child: ListView.builder(
          itemCount: sorted.length,
          itemBuilder: (c, i) => SeatClusterCard(
            cluster: sorted[i], showFitScore: true,
            onTap: () => context.push('/cluster-detail?clusterId=${sorted[i].clusterId}'),
          ),
        )),
      ]),
    );
  }
}
