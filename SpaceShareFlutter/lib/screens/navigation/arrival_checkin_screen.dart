import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_header.dart';

class ArrivalCheckinScreen extends StatefulWidget {
  const ArrivalCheckinScreen({super.key});
  @override
  State<ArrivalCheckinScreen> createState() => _ArrivalCheckinScreenState();
}

class _ArrivalCheckinScreenState extends State<ArrivalCheckinScreen> {
  bool _scanning = false;
  bool _success = false;

  void _scan() async {
    setState(() => _scanning = true);
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) setState(() { _scanning = false; _success = true; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Check-in'),
      body: _success ? _buildSuccess(context) : _buildScanner(context),
    );
  }

  Widget _buildScanner(BuildContext context) => Column(children: [
    Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Container(
        width: 260, height: 260,
        decoration: BoxDecoration(
          color: Colors.black87, borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 20)],
        ),
        child: Stack(alignment: Alignment.center, children: [
          if (_scanning)
            const CircularProgressIndicator(valueColor: AlwaysStoppedAnimation(Colors.white))
          else ...[
            _corner(false, false),
            _corner(true, false),
            _corner(false, true),
            _corner(true, true),
            const Icon(Icons.qr_code_scanner, color: Colors.white54, size: 80),
          ],
        ]),
      ),
      const SizedBox(height: 24),
      Text(_scanning ? 'Đang quét...' : 'Hướng camera vào mã QR',
        style: const TextStyle(fontSize: 15, color: AppColors.textSecondary)),
    ])),
    SafeArea(child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(children: [
        AppButton(label: 'Quét Check-in', leftIcon: Icons.qr_code_scanner,
          loading: _scanning, onPressed: _scan, fullWidth: true),
        const SizedBox(height: 8),
        AppButton(label: 'Nhập mã thủ công', variant: AppButtonVariant.ghost,
          onPressed: () {}, fullWidth: true),
      ]),
    )),
  ]);

  Widget _buildSuccess(BuildContext context) => Center(child: Padding(
    padding: const EdgeInsets.all(32),
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      Container(
        width: 100, height: 100,
        decoration: BoxDecoration(color: AppColors.success.withValues(alpha: 0.1), shape: BoxShape.circle),
        child: const Icon(Icons.check_circle, size: 60, color: AppColors.success),
      ),
      const SizedBox(height: 24),
      const Text('Check-in thành công!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.text)),
      const SizedBox(height: 12),
      const Text('Phiên làm việc của bạn đã bắt đầu. Làm việc hiệu quả nhé!',
        textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.5)),
      const SizedBox(height: 32),
      AppButton(label: 'Xem phiên hiện tại', onPressed: () => context.go('/active-session'), fullWidth: true),
      const SizedBox(height: 10),
      AppButton(label: 'Về trang chủ', variant: AppButtonVariant.ghost,
        onPressed: () => context.go('/home'), fullWidth: true),
    ]),
  ));

  Widget _corner(bool right, bool bottom) => Positioned(
    left: right ? null : 20, right: right ? 20 : null,
    top: bottom ? null : 20, bottom: bottom ? 20 : null,
    child: Container(
      width: 28, height: 28,
      decoration: BoxDecoration(border: Border(
        top: bottom ? BorderSide.none : const BorderSide(color: AppColors.primary, width: 3),
        bottom: bottom ? const BorderSide(color: AppColors.primary, width: 3) : BorderSide.none,
        left: right ? BorderSide.none : const BorderSide(color: AppColors.primary, width: 3),
        right: right ? const BorderSide(color: AppColors.primary, width: 3) : BorderSide.none,
      )),
    ),
  );
}
