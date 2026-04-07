import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../data/mock_data.dart';
import '../../models/models.dart';
import '../../store/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/seat_cluster_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Timer? _timer;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatElapsed(String checkinAt) {
    try {
      final start = DateTime.parse(checkinAt);
      final diff = _now.difference(start);
      final h = diff.inHours;
      final m = diff.inMinutes % 60;
      if (h > 0) return '${h}g ${m}ph';
      return '${m}ph';
    } catch (_) {
      return '--';
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final user = state.user;
    final session = state.activeSession;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _buildHeader(context, user)),
          if (session != null)
            SliverToBoxAdapter(child: _buildSessionBanner(context, session)),
          SliverToBoxAdapter(child: _buildQuickActions(context)),
          SliverToBoxAdapter(child: _buildSectionHeader('Gợi ý cho bạn', () => context.push('/ai-suggestions'))),
          SliverList(delegate: SliverChildBuilderDelegate(
            (c, i) => SeatClusterCard(cluster: mockClusters[i], showFitScore: true, onTap: () => context.push('/cluster-detail?clusterId=${mockClusters[i].clusterId}')),
            childCount: mockClusters.length > 3 ? 3 : mockClusters.length,
          )),
          SliverToBoxAdapter(child: _buildSectionHeader('Gần tôi nhất', () => context.push('/list-search'))),
          SliverList(delegate: SliverChildBuilderDelegate(
            (c, i) => SeatClusterCard(cluster: mockClusters[i], onTap: () => context.push('/cluster-detail?clusterId=${mockClusters[i].clusterId}')),
            childCount: mockClusters.length > 4 ? 4 : mockClusters.length,
          )),
          const SliverPadding(padding: EdgeInsets.only(bottom: 24)),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, UserModel? user) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
          colors: [AppColors.primary, Color(0xFF7C3AED)]),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Space Share',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.white54, letterSpacing: 1.2)),
                const SizedBox(height: 2),
                Text('Xin chào, ${user != null ? user!.name.split(' ').map((w) => w[0].toUpperCase()).join() : 'bạn'} 👋',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
                const SizedBox(height: 2),
                Row(children: const [
                  Icon(Icons.location_on, size: 12, color: Colors.white60),
                  SizedBox(width: 3),
                  Text('Hoàn Kiếm, Hà Nội', style: TextStyle(fontSize: 12, color: Colors.white60)),
                ]),
              ]),
              const Spacer(),
              Stack(children: [
                IconButton(
                  icon: const Icon(Icons.notifications_outlined, color: Colors.white, size: 24),
                  onPressed: () => context.push('/notifications'),
                ),
                Positioned(top: 8, right: 8, child: Container(
                  width: 8, height: 8,
                  decoration: BoxDecoration(color: AppColors.warning, shape: BoxShape.circle,
                    border: Border.all(color: AppColors.primary, width: 1.5)),
                )),
              ]),
            ]),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () => context.push('/search'),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(14)),
                child: Row(children: [
                  const Icon(Icons.search, color: Colors.white70, size: 20),
                  const SizedBox(width: 10),
                  const Text('Tìm chỗ ngồi...', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(8)),
                    child: const Text('Lọc', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                  ),
                ]),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _buildSessionBanner(BuildContext context, SessionModel session) {
    final elapsed = _formatElapsed(session.checkinAt);
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.success.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.success.withValues(alpha: 0.3)),
      ),
      child: Row(children: [
        Container(
          width: 40, height: 40,
          decoration: BoxDecoration(color: AppColors.success, borderRadius: BorderRadius.circular(12)),
          child: const Icon(Icons.play_arrow, color: Colors.white, size: 22),
        ),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Phiên đang diễn ra', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.success)),
          Row(children: [
            const Icon(Icons.access_time, size: 12, color: AppColors.textSecondary),
            const SizedBox(width: 4),
            Text('Đã làm việc $elapsed', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          ]),
        ])),
        TextButton(onPressed: () => context.push('/active-session'), child: const Text('Xem', style: TextStyle(color: AppColors.success, fontWeight: FontWeight.w700))),
      ]),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    final actions = [
      (Icons.near_me_outlined, 'Gần tôi', '/map-search', AppColors.primary),
      (Icons.search, 'Tìm chỗ', '/list-search', const Color(0xFF7C3AED)),
      (Icons.layers_outlined, 'Phiên', '/sessions', AppColors.success),
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Row(
        children: actions.map((a) => Expanded(child: GestureDetector(
          onTap: () => context.push(a.$3),
          child: Column(children: [
            Container(
              width: 60, height: 60,
              decoration: BoxDecoration(color: a.$4.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(18)),
              child: Icon(a.$1, size: 27, color: a.$4),
            ),
            const SizedBox(height: 7),
            Text(a.$2, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.text)),
          ]),
        ))).toList(),
      ),
    );
  }

  Widget _buildSectionHeader(String title, VoidCallback onSeeAll) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 4),
      child: Row(children: [
        Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.text)),
        const Spacer(),
        GestureDetector(onTap: onSeeAll, child: const Text('Xem tất cả', style: TextStyle(fontSize: 13, color: AppColors.primary, fontWeight: FontWeight.w600))),
      ]),
    );
  }
}
