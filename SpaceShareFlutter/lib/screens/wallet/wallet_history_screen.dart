import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../store/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';
import '../../widgets/empty_state_widget.dart';

class WalletHistoryScreen extends StatelessWidget {
  const WalletHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(builder: (context, state, _) {
      final ledger = state.ledger;
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: const AppHeader(title: 'Lịch sử giao dịch'),
        body: ledger.isEmpty
            ? const EmptyStateWidget(icon: Icons.receipt_long_outlined, title: 'Chưa có giao dịch', subtitle: 'Các giao dịch nạp tiền và thanh toán sẽ hiện ở đây')
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: ledger.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, i) {
                  final entry = ledger[i];
                  final isCredit = entry.type == 'top_up' || entry.type == 'topup' || entry.type == 'refund';
                  final color = isCredit ? AppColors.success : const Color(0xFFEF4444);
                  return InkWell(
                    onTap: () => context.push('/wallet-transaction-detail', extra: entry),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFFE2E8F0))),
                      child: Row(children: [
                        Container(
                          width: 40, height: 40,
                          decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
                          child: Icon(isCredit ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded, size: 18, color: color),
                        ),
                        const SizedBox(width: 12),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(entry.description, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text)),
                          Text(entry.createdAt.toString().substring(0, 16), style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                        ])),
                        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                          Text('${isCredit ? '+' : '-'}${(entry.amount / 1000).toStringAsFixed(0)}k₫', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: color)),
                          Text('${(entry.balanceAfter / 1000).toStringAsFixed(0)}k₫', style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                        ]),
                      ]),
                    ),
                  );
                },
              ),
      );
    });
  }
}
