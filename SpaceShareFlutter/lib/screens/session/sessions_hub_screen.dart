import 'package:flutter/material.dart';
import '../../models/models.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../store/app_state.dart';
import '../../theme/app_theme.dart';

class SessionsHubScreen extends StatefulWidget {
  const SessionsHubScreen({super.key});
  @override
  State<SessionsHubScreen> createState() => _SessionsHubScreenState();
}

class _SessionsHubScreenState extends State<SessionsHubScreen> with SingleTickerProviderStateMixin {
  late TabController _tab;
  @override
  void initState() { super.initState(); _tab = TabController(length: 3, vsync: this); }
  @override
  void dispose() { _tab.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final active = state.sessions.where((s) => s.status == 'active').toList();
    final upcoming = state.bookings.where((b) => b.status == 'confirmed').toList();
    final past = state.sessions.where((s) => s.status == 'completed').toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background, elevation: 0, scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        title: const Text('Phiên làm việc', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.text)),
        bottom: TabBar(
          controller: _tab,
          labelColor: AppColors.primary, unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primary,
          tabs: [
            Tab(text: 'Đang diễn ra (${active.length})'),
            Tab(text: 'Sắp tới (${upcoming.length})'),
            Tab(text: 'Đã qua (${past.length})'),
          ],
        ),
      ),
      body: TabBarView(controller: _tab, children: [
        // Tab 1: Đang diễn ra
        active.isEmpty
            ? const Center(child: Text('Không có phiên nào đang diễn ra', style: TextStyle(color: AppColors.textSecondary)))
            : ListView(padding: const EdgeInsets.all(16), children:
                active.map((s) => _ActiveCard(session: s, onTap: () => context.push('/active-session'))).toList()),
        // Tab 2: Sắp tới
        upcoming.isEmpty
            ? const Center(child: Text('Không có phiên nào sắp tới', style: TextStyle(color: AppColors.textSecondary)))
            : ListView(padding: const EdgeInsets.all(16), children:
                upcoming.map((b) => _UpcomingCard(booking: b, onTap: () => context.push('/upcoming-session?bookingId=${b.bookingId}'))).toList()),
        // Tab 3: Đã qua
        past.isEmpty
            ? const Center(child: Text('Chưa có phiên nào', style: TextStyle(color: AppColors.textSecondary)))
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: past.length,
                itemBuilder: (c, i) => _PastCard(session: past[i])),
      ]),
    );
  }
}

class _ActiveCard extends StatelessWidget {
  final session;
  final VoidCallback onTap;
  const _ActiveCard({required this.session, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.success.withValues(alpha: 0.4)),
        boxShadow: [BoxShadow(color: AppColors.success.withValues(alpha: 0.08), blurRadius: 12, offset: const Offset(0, 2))],
      ),
      child: Row(children: [
        Container(width: 48, height: 48,
          decoration: BoxDecoration(color: AppColors.success.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(14)),
          child: const Icon(Icons.play_circle_filled, color: AppColors.success, size: 26)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('ĐANG HOẠT ĐỘNG', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: AppColors.success, letterSpacing: 1)),
          Text(session.cluster?.displayName ?? '', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
          Text(session.location?.name ?? '', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
        ])),
        const Icon(Icons.chevron_right, color: AppColors.textSecondary),
      ]),
    ),
  );
}

class _UpcomingCard extends StatelessWidget {
  final booking;
  final VoidCallback onTap;
  const _UpcomingCard({required this.booking, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
      child: Row(children: [
        Container(width: 48, height: 48,
          decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(14)),
          child: const Icon(Icons.calendar_today, color: AppColors.primary, size: 22)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(booking.cluster?.displayName ?? '', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
          Text('${booking.bookingDate} · ${booking.startTime} - ${booking.endTime}',
            style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          Text(formatCurrency(booking.totalAmount), style: const TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.w600)),
        ])),
        const Icon(Icons.chevron_right, color: AppColors.textSecondary),
      ]),
    ),
  );
}

class _PastCard extends StatelessWidget {
  final session;
  const _PastCard({required this.session});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
    child: Row(children: [
      Container(width: 48, height: 48,
        decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(14)),
        child: const Icon(Icons.history, color: AppColors.textSecondary, size: 22)),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(session.cluster?.displayName ?? '', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
        Text('${session.durationMinutes} phút · ${formatCurrency(session.totalCost ?? 0)}',
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
      ])),
      TextButton(onPressed: () {}, child: const Text('Đánh giá')),
    ]),
  );
}
