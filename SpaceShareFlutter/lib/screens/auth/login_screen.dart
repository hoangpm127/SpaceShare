import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';

class LoginScreen extends StatefulWidget {
  final bool isLogin;
  const LoginScreen({super.key, this.isLogin = false});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneCtrl = TextEditingController();
  bool _loading = false;

  void _continue() async {
    final phone = _phoneCtrl.text.trim();
    if (phone.length < 9) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Vui lòng nhập số điện thoại hợp lệ')));
      return;
    }
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 800));
    if (mounted) {
      setState(() => _loading = false);
      final mode = widget.isLogin ? '&mode=login' : '';
      context.go('/otp?phone=${Uri.encodeComponent(phone)}$mode');
    }
  }

  @override
  void dispose() { _phoneCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              Container(
                width: 56, height: 56,
                decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(16)),
                child: const Icon(Icons.phone_iphone, size: 28, color: AppColors.primary),
              ),
              const SizedBox(height: 24),
              const Text('Đăng nhập', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.text)),
              const SizedBox(height: 8),
              const Text('Nhập số điện thoại để nhận mã OTP xác thực.',
                style: TextStyle(fontSize: 15, color: AppColors.textSecondary)),
              const SizedBox(height: 40),
              const Text('Số điện thoại', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text)),
              const SizedBox(height: 8),
              TextField(
                controller: _phoneCtrl,
                keyboardType: TextInputType.phone,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(11)],
                decoration: InputDecoration(
                  hintText: '09xxxxxxxx',
                  prefixIcon: const Icon(Icons.phone_outlined, size: 20),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.primary, width: 2)),
                ),
                onSubmitted: (_) => _continue(),
              ),
              const SizedBox(height: 32),
              AppButton(label: 'Gửi mã OTP', onPressed: _continue, loading: _loading, fullWidth: true),
              const SizedBox(height: 24),
              Center(
                child: Text.rich(TextSpan(
                  text: 'Chưa có tài khoản? ',
                  style: const TextStyle(color: AppColors.textSecondary),
                  children: [
                    WidgetSpan(child: GestureDetector(
                      onTap: () => context.go('/permission-intro'),
                      child: const Text('Đăng ký ngay', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
                    )),
                  ],
                )),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
