import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../store/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String phone;
  final bool isLogin;
  const OtpVerificationScreen({super.key, required this.phone, this.isLogin = false});
  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final List<TextEditingController> _ctrls = List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _nodes = List.generate(6, (_) => FocusNode());
  bool _loading = false;
  int _countdown = 60;

  @override
  void initState() {
    super.initState();
    _startCountdown();
    _nodes[0].requestFocus();
  }

  void _startCountdown() async {
    while (_countdown > 0 && mounted) {
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) setState(() => _countdown--);
    }
  }

  String get _otp => _ctrls.map((c) => c.text).join();

  void _verify() async {
    if (_otp.length < 6) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 800));
    if (mounted) {
      setState(() => _loading = false);
      if (widget.isLogin) {
        Provider.of<AppState>(context, listen: false).login();
        context.go('/home');
      } else {
        context.go('/basic-profile');
      }
    }
  }

  void _onChange(String val, int index) {
    if (val.isNotEmpty && index < 5) {
      _nodes[index + 1].requestFocus();
    } else if (val.isEmpty && index > 0) {
      _nodes[index - 1].requestFocus();
    }
    if (_otp.length == 6) _verify();
  }

  @override
  void dispose() {
    for (final c in _ctrls) c.dispose();
    for (final n in _nodes) n.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => context.pop())),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              const Text('Nhập mã OTP', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.text)),
              const SizedBox(height: 8),
              Text('Mã gồm 6 chữ số đã được gửi đến\n${widget.phone}',
                style: const TextStyle(fontSize: 15, color: AppColors.textSecondary)),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(6, (i) => SizedBox(
                  width: 48, height: 56,
                  child: TextField(
                    controller: _ctrls[i],
                    focusNode: _nodes[i],
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    maxLength: 1,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    onChanged: (v) => _onChange(v, i),
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                    decoration: InputDecoration(
                      counterText: '',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.primary, width: 2)),
                    ),
                  ),
                )),
              ),
              const SizedBox(height: 24),
              Center(child: _countdown > 0
                  ? Text('Gửi lại sau $_countdown giây', style: const TextStyle(color: AppColors.textSecondary))
                  : GestureDetector(
                      onTap: () => setState(() => _countdown = 60),
                      child: const Text('Gửi lại mã', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
                    )),
              const Spacer(),
              AppButton(label: 'Xác nhận', onPressed: _otp.length == 6 ? _verify : null, loading: _loading, fullWidth: true),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
