import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});
  @override
  State<NotificationSettingsScreen> createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen> {
  final Map<String, bool> _settings = {
    'Nhắc nhở đặt chỗ': true,
    'Cập nhật phiên làm việc': true,
    'Thông báo ví': true,
    'Gợi ý AI': false,
    'Khuyến mãi': false,
    'Cập nhật hệ thống': true,
  };
  final Map<String, String> _subtitles = {
    'Nhắc nhở đặt chỗ': 'Nhắc trước 30 phút khi đến giờ',
    'Cập nhật phiên làm việc': 'Khi phiên bắt đầu, kết thúc hoặc thay đổi',
    'Thông báo ví': 'Biến động số dư và giao dịch',
    'Gợi ý AI': 'Địa điểm đề xuất dựa trên thói quen',
    'Khuyến mãi': 'Ưu đãi và voucher mới',
    'Cập nhật hệ thống': 'Thông báo quan trọng từ hệ thống',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Cài đặt thông báo'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.07), borderRadius: BorderRadius.circular(12)),
            child: const Row(children: [
              Icon(Icons.info_outline_rounded, size: 18, color: AppColors.primary),
              SizedBox(width: 8),
              Expanded(child: Text('Bạn có thể tắt thông báo bất kỳ lúc nào', style: TextStyle(fontSize: 12, color: AppColors.primary))),
            ]),
          ),
          const SizedBox(height: 16),
          ..._settings.keys.map((k) => Container(
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFFE2E8F0))),
            child: SwitchListTile(
              title: Text(k, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text)),
              subtitle: Text(_subtitles[k]!, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              value: _settings[k]!,
              activeColor: AppColors.primary,
              onChanged: (v) => setState(() => _settings[k] = v),
            ),
          )),
        ],
      ),
    );
  }
}
