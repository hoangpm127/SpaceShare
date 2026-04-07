import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const Spacer(),
              Container(
                height: 280,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(32),
                ),
                child: const Center(
                  child: Icon(Icons.chair_alt, size: 120, color: AppColors.primary),
                ),
              ),
              const SizedBox(height: 40),
              const Text('Tìm chỗ ngồi\nhoàn hảo cho bạn', textAlign: TextAlign.center,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: AppColors.text, height: 1.3)),
              const SizedBox(height: 16),
              const Text('Café, thư viện, không gian coworking — đặt chỗ ngay và làm việc hiệu quả hơn.',
                textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color: AppColors.textSecondary, height: 1.5)),
              const Spacer(),
              AppButton(label: 'Bắt đầu ngay', onPressed: () => context.go('/permission-intro'), fullWidth: true),
              const SizedBox(height: 12),
              AppButton(label: 'Đăng nhập', onPressed: () => context.go('/login?mode=login'),
                fullWidth: true, variant: AppButtonVariant.outline),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
