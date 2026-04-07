import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';

class PrivacyAIScreen extends StatefulWidget {
  const PrivacyAIScreen({super.key});
  @override
  State<PrivacyAIScreen> createState() => _PrivacyAIScreenState();
}

class _PrivacyAIScreenState extends State<PrivacyAIScreen> {
  final Map<String, bool> _toggles = {
    'Phân tích thói quen làm việc': true,
    'Cải thiện gợi ý AI': true,
    'Chia sẻ dữ liệu ẩn danh': false,
    'Gợi ý dựa trên vị trí': true,
    'Nhớ sở thích theo thời gian': true,
  };
  final Map<String, String> _desc = {
    'Phân tích thói quen làm việc': 'Cho phép AI học lịch làm việc để gợi ý tốt hơn',
    'Cải thiện gợi ý AI': 'Dùng lịch sử đặt chỗ để tinh chỉnh đề xuất',
    'Chia sẻ dữ liệu ẩn danh': 'Đóng góp dữ liệu ẩn danh để cải thiện hệ thống',
    'Gợi ý dựa trên vị trí': 'Dùng vị trí hiện tại để tìm địa điểm gần nhất',
    'Nhớ sở thích theo thời gian': 'AI điều chỉnh sở thích tự động theo hành vi',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Quyền riêng tư & AI'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.07), borderRadius: BorderRadius.circular(12)),
            child: const Row(children: [
              Icon(Icons.psychology_outlined, size: 20, color: AppColors.primary),
              SizedBox(width: 10),
              Expanded(child: Text('Dữ liệu của bạn được mã hóa và không bao giờ bán cho bên thứ ba.', style: TextStyle(fontSize: 12, color: AppColors.primary, height: 1.4))),
            ]),
          ),
          const SizedBox(height: 16),
          ..._toggles.keys.map((k) => Container(
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFFE2E8F0))),
            child: SwitchListTile(
              title: Text(k, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text)),
              subtitle: Text(_desc[k]!, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary, height: 1.4)),
              value: _toggles[k]!,
              activeColor: AppColors.primary,
              onChanged: (v) => setState(() => _toggles[k] = v),
            ),
          )),
          const SizedBox(height: 8),
          TextButton(onPressed: () {}, child: const Text('Xoá toàn bộ dữ liệu AI của tôi', style: TextStyle(color: Color(0xFFEF4444), fontWeight: FontWeight.w600))),
        ],
      ),
    );
  }
}
