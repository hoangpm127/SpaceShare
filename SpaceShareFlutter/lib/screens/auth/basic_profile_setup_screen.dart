import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';

class BasicProfileSetupScreen extends StatefulWidget {
  const BasicProfileSetupScreen({super.key});
  @override
  State<BasicProfileSetupScreen> createState() => _BasicProfileSetupScreenState();
}

class _BasicProfileSetupScreenState extends State<BasicProfileSetupScreen> {
  final _nameCtrl = TextEditingController();
  String? _selectedPersona;
  bool _loading = false;

  final personas = [
    (icon: Icons.laptop_mac, label: 'Freelancer', value: 'freelancer', desc: 'Làm việc tự do'),
    (icon: Icons.school, label: 'Sinh viên', value: 'student', desc: 'Học bài, nghiên cứu'),
    (icon: Icons.groups, label: 'Remote employee', value: 'remote', desc: 'Làm việc từ xa'),
    (icon: Icons.rocket_launch, label: 'Startup founder', value: 'founder', desc: 'Khởi nghiệp'),
  ];

  @override
  void dispose() { _nameCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => context.pop())),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Thiết lập hồ sơ', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.text)),
              const SizedBox(height: 8),
              const Text('Cho chúng tôi biết một chút về bạn.', style: TextStyle(fontSize: 15, color: AppColors.textSecondary)),
              const SizedBox(height: 32),
              const Text('Họ và tên', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text)),
              const SizedBox(height: 8),
              TextField(
                controller: _nameCtrl,
                decoration: InputDecoration(
                  hintText: 'Nguyễn Văn A',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.primary, width: 2)),
                ),
              ),
              const SizedBox(height: 28),
              const Text('Bạn là ai?', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text)),
              const SizedBox(height: 12),
              ...personas.map((p) => GestureDetector(
                onTap: () => setState(() => _selectedPersona = p.value),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: _selectedPersona == p.value ? AppColors.primary.withValues(alpha: 0.06) : Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: _selectedPersona == p.value ? AppColors.primary : const Color(0xFFE2E8F0)),
                  ),
                  child: Row(children: [
                    Container(
                      width: 44, height: 44,
                      decoration: BoxDecoration(
                        color: _selectedPersona == p.value ? AppColors.primary.withValues(alpha: 0.1) : const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(p.icon, size: 22, color: _selectedPersona == p.value ? AppColors.primary : AppColors.textSecondary),
                    ),
                    const SizedBox(width: 14),
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(p.label, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600,
                        color: _selectedPersona == p.value ? AppColors.primary : AppColors.text)),
                      Text(p.desc, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                    ]),
                    const Spacer(),
                    if (_selectedPersona == p.value) const Icon(Icons.check_circle, color: AppColors.primary, size: 22),
                  ]),
                ),
              )),
              const SizedBox(height: 32),
              AppButton(
                label: 'Tiếp theo',
                onPressed: _nameCtrl.text.isNotEmpty && _selectedPersona != null ? () => context.go('/preference-onboarding') : null,
                loading: _loading,
                fullWidth: true,
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
