import 'package:flutter/material.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_header.dart';

class AccountInfoScreen extends StatefulWidget {
  const AccountInfoScreen({super.key});
  @override
  State<AccountInfoScreen> createState() => _AccountInfoScreenState();
}

class _AccountInfoScreenState extends State<AccountInfoScreen> {
  bool _editing = false;
  late TextEditingController _nameCtrl;
  late TextEditingController _emailCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: mockUser.displayName);
    _emailCtrl = TextEditingController(text: mockUser.email ?? '');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final fields = [
      ('Tên hiển thị', _nameCtrl, Icons.person_outline_rounded),
      ('Email', _emailCtrl, Icons.email_outlined),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppHeader(
        title: 'Thông tin tài khoản',
        rightAction: TextButton(
          onPressed: () => setState(() => _editing = !_editing),
          child: Text(_editing ? 'Huỷ' : 'Sửa', style: const TextStyle(color: AppColors.primary)),
        ),
      ),
      body: Column(children: [
        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(children: [
            CircleAvatar(radius: 40, backgroundColor: AppColors.primary.withValues(alpha: 0.15), child: Text(mockUser.displayName.substring(0, 1), style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w700, color: AppColors.primary))),
            const SizedBox(height: 24),
            ...fields.map((f) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: TextField(
                controller: f.$2,
                enabled: _editing,
                decoration: InputDecoration(
                  labelText: f.$1,
                  prefixIcon: Icon(f.$3, size: 20, color: AppColors.primary),
                  filled: true, fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                  disabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.primary, width: 2)),
                ),
              ),
            )),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(14)),
              child: Row(children: [
                const Icon(Icons.phone_outlined, size: 18, color: AppColors.textSecondary),
                const SizedBox(width: 10),
                Text(mockUser.phone, style: const TextStyle(fontSize: 14, color: AppColors.text)),
                const Spacer(),
                const Text('Đã xác thực', style: TextStyle(fontSize: 12, color: AppColors.success, fontWeight: FontWeight.w600)),
              ]),
            ),
          ]),
        )),
        if (_editing) SafeArea(child: Padding(
          padding: const EdgeInsets.all(16),
          child: AppButton(label: 'Lưu thay đổi', fullWidth: true, onPressed: () => setState(() => _editing = false)),
        )),
      ]),
    );
  }
}
