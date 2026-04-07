import 'package:flutter/material.dart';
import '../../models/models.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';

class WalletTransactionDetailScreen extends StatelessWidget {
  final WalletLedgerModel? entry;
  const WalletTransactionDetailScreen({super.key, this.entry});

  @override
  Widget build(BuildContext context) {
    final e = entry;
    if (e == null) return const Scaffold(body: Center(child: Text('Không tìm thấy giao dịch')));
    final isCredit = e.type == 'top_up' || e.type == 'topup' || e.type == 'refund';
    final color = isCredit ? AppColors.success : const Color(0xFFEF4444);
    final rows = [
      ('Loại giao dịch', (e.type == 'topup' || e.type == 'top_up') ? 'Nạp tiền' : e.type == 'payment' ? 'Thanh toán' : 'Hoàn tiền'),
      ('Mô tả', e.description),
      ('Số tiền', '${isCredit ? '+' : '-'}${(e.amount / 1000).toStringAsFixed(0)}.000₫'),
      ('Số dư sau', '${(e.balanceAfter / 1000).toStringAsFixed(0)}.000₫'),
      ('Thời gian', e.createdAt.toString().substring(0, 16)),
      ('Mã giao dịch', e.ledgerId.substring(0, 12).toUpperCase()),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Chi tiết giao dịch'),
      body: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(color: color.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(20), border: Border.all(color: color.withValues(alpha: 0.2))),
          child: Column(children: [
            Icon(isCredit ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded, size: 32, color: color),
            const SizedBox(height: 8),
            Text('${isCredit ? '+' : '-'}${(e.amount / 1000).toStringAsFixed(0)}.000₫', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: color)),
            Text(e.description, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
          ]),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
          child: Column(children: rows.map((r) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(children: [
              Text(r.$1, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
              const Spacer(),
              Text(r.$2, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text)),
            ]),
          )).toList()),
        ),
      ])),
    );
  }
}
