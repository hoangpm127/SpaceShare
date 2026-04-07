import 'package:flutter/material.dart';
import '../../models/models.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../data/mock_data.dart';
import '../../store/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_header.dart';

class SessionCheckoutScreen extends StatelessWidget {
  const SessionCheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = mockSessions[0];
    final rows = [
      ('Địa điểm', session.location?.name ?? ''),
      ('Khu vực', session.cluster?.displayName ?? ''),
      ('Bắt đầu', '09:15'),
      ('Kết thúc', '11:18'),
      ('Thời gian', '2 giờ 3 phút'),
      ('Đổi chỗ', '${session.switchCount} lần'),
    ];

    final congratsMessages = [
      '🎉 Tuyệt vời! Bạn vừa hoàn thành một phiên làm việc hiệu quả. Hãy tự thưởng cho mình một điều gì đó xứng đáng!',
      '✨ Chúc mừng! Mỗi phiên làm việc là một bước tiến. Bạn đang xây dựng thói quen tuyệt vời!',
      '🚀 Hoàn thành rồi! Sự kiên trì của bạn thật đáng ngưỡng mộ. Hẹn gặp lại lần sau nhé!',
      '💪 Xuất sắc! Bạn đã dành thời gian chất lượng cho công việc. Chúng tôi tự hào vì bạn!',
    ];
    final congrats = congratsMessages[session.sessionId.hashCode.abs() % congratsMessages.length];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Tóm tắt phiên'),
      body: Column(children: [
        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Info rows
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
              child: Column(children: rows.map((r) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(children: [
                  Text(r.$1, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                  const Spacer(),
                  Text(r.$2, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text)),
                ]),
              )).toList()),
            ),
            const SizedBox(height: 16),
            // Cost summary (below info rows)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [AppColors.primary.withValues(alpha: 0.08), Colors.white]),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(children: [
                const Text('Tổng chi phí', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                const SizedBox(height: 8),
                Text(formatCurrency(session.totalCost ?? 0), style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w900, color: AppColors.primary)),
              ]),
            ),
            const SizedBox(height: 16),
            // AI congrats message
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
              ),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('🤖', style: TextStyle(fontSize: 18)),
                const SizedBox(width: 10),
                Expanded(child: Text(congrats,
                  style: const TextStyle(fontSize: 13, color: AppColors.text, height: 1.5))),
              ]),
            ),
          ]),
        )),
        SafeArea(child: Padding(
          padding: const EdgeInsets.all(16),
          child: AppButton(
            label: 'Kết thúc',
            onPressed: () {
              context.read<AppState>().checkoutSession(session.sessionId);
              context.push('/post-session-rating');
            },
            fullWidth: true,
          ),
        )),
      ]),
    );
  }
}
