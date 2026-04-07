import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_header.dart';

class SearchEmptyScreen extends StatelessWidget {
  const SearchEmptyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Không tìm thấy'),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 100, height: 100,
              decoration: BoxDecoration(color: const Color(0xFFF1F5F9), shape: BoxShape.circle),
              child: const Icon(Icons.search_off, size: 48, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 24),
            const Text('Không tìm thấy chỗ nào phù hợp', textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 12),
            const Text('Thử điều chỉnh bộ lọc hoặc tìm kiếm ở khu vực khác.',
              textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.5)),
            const SizedBox(height: 32),
            AppButton(label: 'Xóa bộ lọc', onPressed: () => context.go('/list-search'),
              variant: AppButtonVariant.outline, fullWidth: true),
            const SizedBox(height: 12),
            AppButton(label: 'AI gợi ý cho tôi', onPressed: () => context.push('/ai-suggestions'),
              leftIcon: Icons.auto_awesome, fullWidth: true),
          ]),
        ),
      ),
    );
  }
}
