import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';

class PermissionDeniedScreen extends StatelessWidget {
  const PermissionDeniedScreen({super.key});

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
            decoration: BoxDecoration(color: const Color(0xFFFEF3C7), borderRadius: BorderRadius.circular(24)),
            child: const Icon(Icons.location_off_outlined, size: 40, color: Color(0xFFD97706)),
          ),
          const SizedBox(height: 20),
          const Text('Quyền truy cập bị từ chối', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.text)),
          const SizedBox(height: 10),
          const Text('Space Share cần quyền truy cập vị trí để tìm địa điểm gần bạn và cung cấp trải nghiệm tốt nhất.', textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.5)),
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
            child: const Column(children: [
              _Step(num: '1', text: 'Mở Cài đặt thiết bị'),
              SizedBox(height: 10),
              _Step(num: '2', text: 'Chọn Ứng dụng → Space Share'),
              SizedBox(height: 10),
              _Step(num: '3', text: 'Bật Vị trí → Trong khi dùng ứng dụng'),
            ]),
          ),
          const Spacer(),
          AppButton(label: 'Mở Cài đặt', fullWidth: true, onPressed: () {}),
          const SizedBox(height: 12),
          AppButton(label: 'Bỏ qua', variant: AppButtonVariant.ghost, fullWidth: true, onPressed: () => context.go('/home')),
        ]),
      )),
    );
  }
}

class _Step extends StatelessWidget {
  final String num, text;
  const _Step({required this.num, required this.text});
  @override
  Widget build(BuildContext context) => Row(children: [
    Container(width: 24, height: 24, decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle), child: Center(child: Text(num, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white)))),
    const SizedBox(width: 12),
    Text(text, style: const TextStyle(fontSize: 13, color: AppColors.text)),
  ]);
}
