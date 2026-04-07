import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';

class ForceUpdateScreen extends StatelessWidget {
  const ForceUpdateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Spacer(),
            Container(
              width: 80, height: 80,
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)]),
                borderRadius: BorderRadius.all(Radius.circular(24)),
              ),
              child: const Icon(Icons.system_update_rounded, size: 40, color: Colors.white),
            ),
            const SizedBox(height: 20),
            const Text('Cần cập nhật ứng dụng', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.text)),
            const SizedBox(height: 10),
            const Text('Phiên bản mới có nhiều tính năng và bảo mật tốt hơn. Vui lòng cập nhật để tiếp tục sử dụng.', textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.5)),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.07), borderRadius: BorderRadius.circular(12)),
              child: const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('Phiên bản hiện tại', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                Text('1.0.0', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text)),
              ]),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: const Color(0xFFD1FAE5), borderRadius: BorderRadius.circular(12)),
              child: const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('Phiên bản mới', style: TextStyle(fontSize: 13, color: AppColors.success)),
                Text('2.0.0', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.success)),
              ]),
            ),
            const Spacer(),
            AppButton(label: 'Cập nhật ngay', fullWidth: true, onPressed: () {}),
          ]),
        )),
      ),
    );
  }
}
