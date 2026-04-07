import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';

class PermissionIntroScreen extends StatelessWidget {
  const PermissionIntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final perms = [
      (Icons.location_on, 'Vị trí', 'Tìm chỗ gần bạn và hướng dẫn đường đi'),
      (Icons.notifications, 'Thông báo', 'Nhắc nhở phiên làm việc và cập nhật đặt chỗ'),
      (Icons.camera_alt, 'Camera', 'Quét QR check-in tại địa điểm'),
    ];
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              Container(
                width: 56, height: 56,
                decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(16)),
                child: const Icon(Icons.security, size: 28, color: AppColors.primary),
              ),
              const SizedBox(height: 24),
              const Text('Cần một số quyền\ntruy cập', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.text, height: 1.3)),
              const SizedBox(height: 8),
              const Text('Space Share cần các quyền sau để hoạt động tốt nhất.',
                style: TextStyle(fontSize: 15, color: AppColors.textSecondary)),
              const SizedBox(height: 32),
              ...perms.map((p) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Row(children: [
                  Container(
                    width: 48, height: 48,
                    decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(14)),
                    child: Icon(p.$1, size: 24, color: AppColors.primary),
                  ),
                  const SizedBox(width: 16),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(p.$2, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.text)),
                    Text(p.$3, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                  ])),
                ]),
              )),
              const Spacer(),
              AppButton(label: 'Cho phép và tiếp tục', onPressed: () => context.go('/login'), fullWidth: true),
              const SizedBox(height: 12),
              AppButton(label: 'Bỏ qua', onPressed: () => context.go('/login'), fullWidth: true, variant: AppButtonVariant.ghost),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
