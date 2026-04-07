import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';

class HabitStreakScreen extends StatelessWidget {
  const HabitStreakScreen({super.key});

  static const _days = ['T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN'];
  static const _active = [true, true, true, false, true, false, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Chuỗi thói quen'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)]),
              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
            child: Row(children: [
              const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Chuỗi hiện tại', style: TextStyle(fontSize: 13, color: Colors.white70)),
                SizedBox(height: 4),
                Row(children: [
                  Icon(Icons.local_fire_department_rounded, size: 28, color: Color(0xFFFCD34D)),
                  SizedBox(width: 6),
                  Text('4 ngày', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.white)),
                ]),
              ]),
              const Spacer(),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                const Text('Kỷ lục', style: TextStyle(fontSize: 12, color: Colors.white60)),
                const Text('12 ngày', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
                const SizedBox(height: 4),
                Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)), child: const Text('Top 8%', style: TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w600))),
              ]),
            ]),
          ),
          const SizedBox(height: 24),
          const Text('Tuần này', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
          const SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: List.generate(7, (i) => _DayBubble(day: _days[i], active: _active[i], isToday: i == 4))),
          const SizedBox(height: 24),
          const Text('Thống kê tháng', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true, crossAxisCount: 3, childAspectRatio: 1.3, crossAxisSpacing: 12, mainAxisSpacing: 12, physics: const NeverScrollableScrollPhysics(),
            children: const [
              _StatBox(value: '18', label: 'Ngày hoạt động'),
              _StatBox(value: '47h', label: 'Tổng giờ'),
              _StatBox(value: '24', label: 'Phiên làm việc'),
            ],
          ),
        ]),
      ),
    );
  }
}

class _DayBubble extends StatelessWidget {
  final String day;
  final bool active;
  final bool isToday;
  const _DayBubble({required this.day, required this.active, required this.isToday});
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(day, style: TextStyle(fontSize: 11, color: isToday ? AppColors.primary : AppColors.textSecondary, fontWeight: isToday ? FontWeight.w700 : FontWeight.w400)),
      const SizedBox(height: 4),
      Container(
        width: 36, height: 36,
        decoration: BoxDecoration(
          color: active ? AppColors.primary : const Color(0xFFE2E8F0),
          shape: BoxShape.circle,
          border: isToday ? Border.all(color: AppColors.primary, width: 2) : null,
        ),
        child: active ? const Icon(Icons.check_rounded, size: 18, color: Colors.white) : null,
      ),
    ]);
  }
}

class _StatBox extends StatelessWidget {
  final String value, label;
  const _StatBox({required this.value, required this.label});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFFE2E8F0))),
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.text)),
      Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
    ]),
  );
}
