import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';

class AppSettingsScreen extends StatefulWidget {
  const AppSettingsScreen({super.key});
  @override
  State<AppSettingsScreen> createState() => _AppSettingsScreenState();
}

class _AppSettingsScreenState extends State<AppSettingsScreen> {
  String _language = 'Tiếng Việt';
  bool _darkMode = false;
  bool _haptics = true;
  bool _biometric = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Cài đặt ứng dụng'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionTitle('Hiển thị'),
          _tile(Icons.language_rounded, 'Ngôn ngữ', trailing: DropdownButton<String>(
            value: _language,
            underline: const SizedBox(),
            items: const [
              DropdownMenuItem(value: 'Tiếng Việt', child: Text('Tiếng Việt')),
              DropdownMenuItem(value: 'English', child: Text('English')),
            ],
            onChanged: (v) => setState(() => _language = v!),
          )),
          SwitchListTile(
            title: const Text('Chế độ tối', style: TextStyle(fontSize: 14, color: AppColors.text)),
            secondary: const Icon(Icons.dark_mode_outlined, color: AppColors.primary),
            value: _darkMode,
            activeColor: AppColors.primary,
            onChanged: (v) => setState(() => _darkMode = v),
          ),
          const Divider(height: 1),
          _sectionTitle('Hệ thống'),
          SwitchListTile(
            title: const Text('Rung phản hồi', style: TextStyle(fontSize: 14, color: AppColors.text)),
            secondary: const Icon(Icons.vibration_rounded, color: AppColors.primary),
            value: _haptics,
            activeColor: AppColors.primary,
            onChanged: (v) => setState(() => _haptics = v),
          ),
          SwitchListTile(
            title: const Text('Đăng nhập sinh trắc học', style: TextStyle(fontSize: 14, color: AppColors.text)),
            secondary: const Icon(Icons.fingerprint_rounded, color: AppColors.primary),
            value: _biometric,
            activeColor: AppColors.primary,
            onChanged: (v) => setState(() => _biometric = v),
          ),
          const Divider(height: 1),
          _sectionTitle('Thông tin'),
          ListTile(leading: const Icon(Icons.info_outline_rounded, color: AppColors.primary), title: const Text('Phiên bản', style: TextStyle(fontSize: 14, color: AppColors.text)), trailing: const Text('1.0.0', style: TextStyle(color: AppColors.textSecondary))),
          ListTile(leading: const Icon(Icons.description_outlined, color: AppColors.primary), title: const Text('Điều khoản sử dụng', style: TextStyle(fontSize: 14, color: AppColors.text)), trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary), onTap: () {}),
          ListTile(leading: const Icon(Icons.privacy_tip_outlined, color: AppColors.primary), title: const Text('Chính sách bảo mật', style: TextStyle(fontSize: 14, color: AppColors.text)), trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary), onTap: () {}),
        ],
      ),
    );
  }

  Widget _sectionTitle(String t) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 16, 0, 4),
    child: Text(t, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.textSecondary, letterSpacing: 0.5)),
  );

  Widget _tile(IconData icon, String title, {Widget? trailing}) => ListTile(
    leading: Icon(icon, color: AppColors.primary),
    title: Text(title, style: const TextStyle(fontSize: 14, color: AppColors.text)),
    trailing: trailing,
  );
}
