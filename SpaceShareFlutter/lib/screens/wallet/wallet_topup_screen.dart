import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../store/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_header.dart';

class WalletTopupScreen extends StatefulWidget {
  const WalletTopupScreen({super.key});
  @override
  State<WalletTopupScreen> createState() => _WalletTopupScreenState();
}

class _WalletTopupScreenState extends State<WalletTopupScreen> {
  final _amounts = [50000, 100000, 200000, 500000, 1000000];
  int? _selectedAmount;
  String _paymentMethod = 'card';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Nạp tiền'),
      body: Column(children: [
        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Chọn số tiền', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 12),
            GridView.count(
              shrinkWrap: true, crossAxisCount: 3, childAspectRatio: 1.8,
              crossAxisSpacing: 10, mainAxisSpacing: 10, physics: const NeverScrollableScrollPhysics(),
              children: _amounts.map((a) {
                final selected = _selectedAmount == a;
                return InkWell(
                  onTap: () => setState(() => _selectedAmount = a),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: selected ? AppColors.primary : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: selected ? AppColors.primary : const Color(0xFFE2E8F0), width: selected ? 2 : 1),
                    ),
                    child: Text('${a ~/ 1000}k₫', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: selected ? Colors.white : AppColors.text)),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            const Text('Phương thức thanh toán', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 12),
            ...[
              ('card', Icons.credit_card_outlined, 'Thẻ ngân hàng'),
              ('momo', Icons.account_balance_wallet_outlined, 'MoMo'),
              ('zalopay', Icons.payment_outlined, 'ZaloPay'),
            ].map((m) => _PaymentOption(id: m.$1, icon: m.$2, label: m.$3, selected: _paymentMethod == m.$1, onTap: () => setState(() => _paymentMethod = m.$1))),
          ]),
        )),
        SafeArea(child: Padding(
          padding: const EdgeInsets.all(16),
          child: AppButton(
            label: _selectedAmount != null ? 'Nạp ${_selectedAmount! ~/ 1000}.000₫' : 'Chọn số tiền',
            fullWidth: true,
            onPressed: _selectedAmount != null ? () {
              context.read<AppState>().addWalletTopup(_selectedAmount!);
              context.pop();
            } : null,
          ),
        )),
      ]),
    );
  }
}

class _PaymentOption extends StatelessWidget {
  final String id, label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  const _PaymentOption({required this.id, required this.icon, required this.label, required this.selected, required this.onTap});
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(14),
    child: Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: selected ? AppColors.primary.withValues(alpha: 0.06) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: selected ? AppColors.primary : const Color(0xFFE2E8F0), width: selected ? 2 : 1),
      ),
      child: Row(children: [
        Icon(icon, size: 22, color: selected ? AppColors.primary : AppColors.textSecondary),
        const SizedBox(width: 12),
        Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: selected ? AppColors.primary : AppColors.text)),
        const Spacer(),
        if (selected) const Icon(Icons.check_circle_rounded, size: 20, color: AppColors.primary),
      ]),
    ),
  );
}
