import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';

class PaymentFailureScreen extends StatelessWidget {
  const PaymentFailureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Spacer(),
          Container(
            width: 80, height: 80,
            decoration: const BoxDecoration(color: Color(0xFFFEE2E2), shape: BoxShape.circle),
            child: const Icon(Icons.payment_outlined, size: 40, color: Color(0xFFEF4444)),
          ),
          const SizedBox(height: 20),
          const Text('Thanh toán thất bại', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.text)),
          const SizedBox(height: 8),
          const Text('Giao dịch không thể hoàn thành.\nVui lòng thử lại hoặc liên hệ hỗ trợ.', textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.5)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: const Color(0xFFFEF3C7), borderRadius: BorderRadius.circular(12)),
            child: const Row(children: [
              Icon(Icons.info_outline_rounded, size: 18, color: Color(0xFFD97706)),
              SizedBox(width: 8),
              Expanded(child: Text('Số tiền chưa bị trừ khỏi tài khoản của bạn.', style: TextStyle(fontSize: 12, color: Color(0xFFD97706)))),
            ]),
          ),
          const Spacer(),
          AppButton(label: 'Thử lại', fullWidth: true, onPressed: () => context.pop()),
          const SizedBox(height: 12),
          AppButton(label: 'Liên hệ hỗ trợ', variant: AppButtonVariant.outline, fullWidth: true, onPressed: () => context.push('/contact-support')),
          const SizedBox(height: 12),
          AppButton(label: 'Về trang chủ', variant: AppButtonVariant.ghost, fullWidth: true, onPressed: () => context.go('/home')),
        ]),
      )),
    );
  }
}
