import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../store/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_header.dart';

class WalletEntryScreen extends StatelessWidget {
  const WalletEntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(builder: (context, state, _) {
      final wallet = state.wallet;
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: const AppHeader(title: 'Ví Space Share'),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)]),
                borderRadius: BorderRadius.all(Radius.circular(24)),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Số dư khả dụng', style: TextStyle(fontSize: 13, color: Colors.white70)),
                const SizedBox(height: 8),
                Text(wallet != null ? '${wallet.balance ~/ 1000}.000₫' : '0₫', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.white)),
                const SizedBox(height: 4),
                Text('Cập nhật: ${DateTime.now().toString().substring(0, 10)}', style: const TextStyle(fontSize: 11, color: Colors.white54)),
              ]),
            ),
            const SizedBox(height: 24),
            const Text('Quản lý ví của bạn trong mục Ví để xem lịch sử và nạp tiền.', textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.5)),
            const SizedBox(height: 32),
            AppButton(label: 'Mở ví đầy đủ', fullWidth: true, onPressed: () => context.push('/wallet')),
            const SizedBox(height: 12),
            AppButton(label: 'Nạp tiền nhanh', variant: AppButtonVariant.outline, fullWidth: true, onPressed: () => context.push('/wallet-topup')),
          ]),
        ),
      );
    });
  }
}
