import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_header.dart';

class ArrivalGuideScreen extends StatelessWidget {
  const ArrivalGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final steps = [
      (Icons.door_front_door_outlined, 'Đi vào cửa chính', 'Cửa chính ở mặt tiền đường Đinh Tiên Hoàng'),
      (Icons.stairs, 'Lên tầng 1', 'Cầu thang bên phải ngay khi vào cửa'),
      (Icons.chair_alt, 'Tìm khu Cửa Sổ', 'Khu vực đặt chỗ nằm sát dãy cửa sổ bên trái'),
      (Icons.qr_code_scanner, 'Quét QR check-in', 'Quét mã QR tại bàn hoặc dùng Walk-in QR'),
    ];
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Hướng dẫn đến chỗ'),
      body: Column(children: [
        Expanded(child: ListView(padding: const EdgeInsets.all(20), children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [AppColors.primary, Color(0xFF7C3AED)]),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(children: [
              Icon(Icons.location_on, color: Colors.white, size: 22),
              SizedBox(width: 10),
              Expanded(child: Text('The Coffee House - Đinh Tiên Hoàng\n45 Đinh Tiên Hoàng, Hoàn Kiếm',
                style: TextStyle(color: Colors.white, fontSize: 13, height: 1.4))),
            ]),
          ),
          const SizedBox(height: 24),
          const Text('Các bước làm tiếp theo', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
          const SizedBox(height: 16),
          ...List.generate(steps.length, (i) {
            final s = steps[i];
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Column(children: [
                  Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), shape: BoxShape.circle),
                    child: Icon(s.$1, size: 20, color: AppColors.primary),
                  ),
                  if (i < steps.length - 1) Container(width: 2, height: 24, color: const Color(0xFFE2E8F0)),
                ]),
                const SizedBox(width: 14),
                Expanded(child: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(s.$2, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text)),
                    const SizedBox(height: 2),
                    Text(s.$3, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary, height: 1.4)),
                  ]),
                )),
              ]),
            );
          }),
        ])),
        SafeArea(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            Expanded(child: AppButton(label: 'Đã đến nơi', leftIcon: Icons.check,
              onPressed: () => context.push('/arrival-checkin'))),
            const SizedBox(width: 10),
            AppButton(label: 'Bản đồ', variant: AppButtonVariant.outline,
              leftIcon: Icons.map_outlined, onPressed: () => context.pop()),
          ]),
        )),
      ]),
    );
  }
}
