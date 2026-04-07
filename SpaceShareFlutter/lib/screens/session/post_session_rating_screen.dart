import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_header.dart';

class PostSessionRatingScreen extends StatefulWidget {
  const PostSessionRatingScreen({super.key});
  @override
  State<PostSessionRatingScreen> createState() => _PostSessionRatingScreenState();
}

class _PostSessionRatingScreenState extends State<PostSessionRatingScreen> {
  final Map<String, int> _scores = {'wifi': 0, 'noise': 0, 'seat': 0, 'privacy': 0};
  final Map<String, String> _labels = {'wifi': 'WiFi', 'noise': 'Tiếng ồn', 'seat': 'Ghế ngồi', 'privacy': 'Riêng tư'};
  final Map<String, IconData> _icons = {
    'wifi': Icons.wifi,
    'noise': Icons.volume_down_outlined,
    'seat': Icons.chair_outlined,
    'privacy': Icons.shield_outlined,
  };

  bool get _canSubmit => _scores.values.every((s) => s > 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Đánh giá phiên làm việc'),
      body: Column(children: [
        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(children: [
            const SizedBox(height: 8),
            Text('Trải nghiệm của bạn thế nào?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 4),
            const Text('Đánh giá của bạn giúp mọi người được cải thiện gợi ý hơn', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
            const SizedBox(height: 28),
            ..._scores.keys.map((key) => _buildCriteria(key)),
            const SizedBox(height: 20),
            InkWell(
              onTap: () => context.push('/detailed-review'),
              borderRadius: BorderRadius.circular(14),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.primary.withValues(alpha: 0.4)),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(Icons.edit_outlined, size: 18, color: AppColors.primary),
                  SizedBox(width: 8),
                  Text('Thêm đánh giá chi tiết', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
                ]),
              ),
            ),
          ]),
        )),
        SafeArea(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            Expanded(child: AppButton(
              label: 'Bỏ qua',
              variant: AppButtonVariant.outline,
              onPressed: () => context.push('/favorite-save-prompt'),
            )),
            const SizedBox(width: 12),
            Expanded(child: AppButton(
              label: 'Gửi đánh giá',
              onPressed: _canSubmit ? () => context.push('/favorite-save-prompt') : null,
            )),
          ]),
        )),
      ]),
    );
  }

  Widget _buildCriteria(String key) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
      child: Row(children: [
        Container(
          width: 36, height: 36,
          decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
          child: Icon(_icons[key], size: 18, color: AppColors.primary),
        ),
        const SizedBox(width: 12),
        Text(_labels[key]!, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text)),
        const Spacer(),
        Row(children: List.generate(5, (i) {
          final filled = i < _scores[key]!;
          return GestureDetector(
            onTap: () => setState(() => _scores[key] = i + 1),
            child: Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Icon(filled ? Icons.star_rounded : Icons.star_outline_rounded, size: 28, color: filled ? const Color(0xFFF59E0B) : const Color(0xFFCBD5E1)),
            ),
          );
        })),
      ]),
    );
  }
}
