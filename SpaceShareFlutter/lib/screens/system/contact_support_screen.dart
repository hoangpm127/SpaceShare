import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';

class ContactSupportScreen extends StatelessWidget {
  const ContactSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final options = [
      (Icons.chat_bubble_outline_rounded, 'Chat trực tiếp', 'Phản hồi trong vòng 5 phút', AppColors.primary, () {}),
      (Icons.email_outlined, 'Gửi email', 'support@spaceshare.vn', AppColors.success, () {}),
      (Icons.phone_outlined, 'Hotline', '1800 1234 (miễn phí)', const Color(0xFFF59E0B), () {}),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Liên hệ hỗ trợ'),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          const Text('Chúng tôi luôn sẵn sàng hỗ trợ bạn', style: TextStyle(fontSize: 15, color: AppColors.textSecondary, height: 1.5), textAlign: TextAlign.center),
          const SizedBox(height: 24),
          ...options.map((o) => GestureDetector(
            onTap: o.$5,
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
              child: Row(children: [
                Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(color: o.$4.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
                  child: Icon(o.$1, size: 22, color: o.$4),
                ),
                const SizedBox(width: 14),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(o.$2, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text)),
                  Text(o.$3, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                ]),
                const Spacer(),
                const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
              ]),
            ),
          )),
          const Spacer(),
          const Text('Giờ hỗ trợ: 8:00 – 22:00 hàng ngày', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
        ]),
      ),
    );
  }
}
