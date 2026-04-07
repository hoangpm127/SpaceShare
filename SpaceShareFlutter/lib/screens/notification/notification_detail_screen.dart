import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../models/models.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_header.dart';

class NotificationDetailScreen extends StatelessWidget {
  final NotificationModel? notif;
  const NotificationDetailScreen({super.key, this.notif});

  @override
  Widget build(BuildContext context) {
    final n = notif;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Chi tiết thông báo'),
      body: n == null
          ? const Center(child: Text('Không tìm thấy thông báo'))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFE2E8F0))),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Container(
                        width: 44, height: 44,
                        decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                        child: const Icon(Icons.notifications_rounded, size: 22, color: AppColors.primary),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Text(n.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.text))),
                    ]),
                    const SizedBox(height: 16),
                    Text(n.body, style: const TextStyle(fontSize: 14, color: AppColors.text, height: 1.6)),
                    const SizedBox(height: 12),
                    Text(n.createdAt.toString().substring(0, 16), style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  ]),
                ),
                const SizedBox(height: 24),
                if (n.type == 'booking') ...[
                  AppButton(label: 'Xem đặt chỗ', fullWidth: true, onPressed: () => context.push('/booking-review')),
                  const SizedBox(height: 12),
                ],
                if (n.type == 'session') ...[
                  AppButton(label: 'Xem phiên', fullWidth: true, onPressed: () => context.push('/active-session')),
                  const SizedBox(height: 12),
                ],
                if (n.type == 'wallet') ...[
                  AppButton(label: 'Xem ví', fullWidth: true, onPressed: () => context.push('/wallet')),
                  const SizedBox(height: 12),
                ],
                AppButton(label: 'Trở lại', variant: AppButtonVariant.outline, fullWidth: true, onPressed: () => context.pop()),
              ]),
            ),
    );
  }
}
