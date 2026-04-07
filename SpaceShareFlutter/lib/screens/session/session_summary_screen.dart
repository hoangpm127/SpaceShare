import 'package:flutter/material.dart';
import '../../models/models.dart';
import 'package:go_router/go_router.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';

class SessionSummaryScreen extends StatelessWidget {
  const SessionSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = mockSessions[0];
    final stats = [
      (Icons.timer_outlined, '2 giờ 3 phút', 'Thời gian'),
      (Icons.payments_outlined, formatCurrency(session.totalCost ?? 0), 'Chi phí'),
      (Icons.swap_horiz_rounded, '${session.switchCount} lần', 'Đổi chỗ'),
      (Icons.bolt_rounded, '8.4 pts', 'Điểm thói quen'),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          const Spacer(),
          Container(
            width: 80, height: 80,
            decoration: const BoxDecoration(color: Color(0xFFD1FAE5), shape: BoxShape.circle),
            child: const Icon(Icons.check_circle_rounded, size: 44, color: AppColors.success),
          ),
          const SizedBox(height: 20),
          const Text('Phiên kết thúc!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.text)),
          const SizedBox(height: 6),
          const Text('Bạn đã hoàn thành phiên làm việc hôm nay.\nHẹn gặp lại lần sau!', textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.5)),
          const SizedBox(height: 32),
          GridView.count(
            shrinkWrap: true, crossAxisCount: 2, childAspectRatio: 1.6,
            crossAxisSpacing: 12, mainAxisSpacing: 12, physics: const NeverScrollableScrollPhysics(),
            children: stats.map((s) => Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(s.$1, size: 20, color: AppColors.primary),
                const Spacer(),
                Text(s.$2, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.text)),
                Text(s.$3, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              ]),
            )).toList(),
          ),
          const Spacer(),
          AppButton(label: 'Về trang chủ', fullWidth: true, onPressed: () => context.go('/home')),
          const SizedBox(height: 12),
          AppButton(
            label: 'Đặt chỗ lại',
            variant: AppButtonVariant.outline,
            fullWidth: true,
            onPressed: () => context.go('/search'),
          ),
        ]),
      )),
    );
  }
}
