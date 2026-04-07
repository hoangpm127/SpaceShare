import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../store/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';

class WalletMainScreen extends StatelessWidget {
  const WalletMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(builder: (context, state, _) {
      final wallet = state.wallet;
      final ledger = state.ledger;
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: const AppHeader(title: 'Ví Space Share', showBack: false),
        body: SingleChildScrollView(child: Column(children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)]),
              borderRadius: BorderRadius.all(Radius.circular(24)),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Số dư', style: TextStyle(fontSize: 13, color: Colors.white70)),
              const SizedBox(height: 8),
              Text(wallet != null ? '${(wallet.balance / 1000).toStringAsFixed(0)}.000₫' : '0₫', style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w900, color: Colors.white)),
              const SizedBox(height: 16),
              Row(children: [
                _BalanceAction(icon: Icons.add_rounded, label: 'Nạp tiền', onTap: () => context.push('/wallet-topup')),
                const SizedBox(width: 12),
                _BalanceAction(icon: Icons.history_rounded, label: 'Lịch sử', onTap: () => context.push('/wallet-history')),
              ]),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Row(children: [
              const Text('Giao dịch gần đây', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
              const Spacer(),
              TextButton(onPressed: () => context.push('/wallet-history'), child: const Text('Xem tất cả', style: TextStyle(fontSize: 12, color: AppColors.primary))),
            ]),
          ),
          ...ledger.take(5).map((entry) {
              final isCredit = entry.type == 'top_up' || entry.type == 'topup' || entry.type == 'refund';
            return ListTile(
              leading: Container(
                width: 40, height: 40,
                decoration: BoxDecoration(color: (isCredit ? AppColors.success : const Color(0xFFEF4444)).withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
                child: Icon(isCredit ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded, size: 18, color: isCredit ? AppColors.success : const Color(0xFFEF4444)),
              ),
              title: Text(entry.description, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text)),
              subtitle: Text(entry.createdAt.toString().substring(0, 16), style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
              trailing: Text('${isCredit ? '+' : '-'}${(entry.amount / 1000).toStringAsFixed(0)}k₫', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: isCredit ? AppColors.success : const Color(0xFFEF4444))),
              onTap: () => context.push('/wallet-transaction-detail', extra: entry),
            );
          }),
          const SizedBox(height: 16),
        ])),
      );
    });
  }
}

class _BalanceAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _BalanceAction({required this.icon, required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
      child: Row(children: [Icon(icon, size: 16, color: Colors.white), const SizedBox(width: 6), Text(label, style: const TextStyle(fontSize: 13, color: Colors.white, fontWeight: FontWeight.w600))]),
    ),
  );
}
