import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_header.dart';

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key});
  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  String _selected = 'wallet';

  final methods = [
    (id: 'wallet', icon: Icons.account_balance_wallet_outlined, label: 'Ví Space Share', sub: 'Số dư: 350.000₫', color: AppColors.success),
    (id: 'momo', icon: Icons.payment, label: 'MoMo', sub: 'Ví điện tử MoMo', color: Color(0xFFAE2070)),
    (id: 'vnpay', icon: Icons.credit_card, label: 'VNPay', sub: 'QR / Ngân hàng nội địa', color: Color(0xFF006B5B)),
    (id: 'card', icon: Icons.credit_card_outlined, label: 'Thẻ quốc tế', sub: 'Visa / Mastercard', color: AppColors.primary),
    (id: 'cash', icon: Icons.payments_outlined, label: 'Tiền mặt', sub: 'Thanh toán tại quầy', color: AppColors.warning),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Phương thức thanh toán'),
      body: Column(children: [
        Expanded(child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: methods.length,
          itemBuilder: (c, i) {
            final m = methods[i];
            final sel = _selected == m.id;
            return GestureDetector(
              onTap: () => setState(() => _selected = m.id),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: sel ? AppColors.primary.withValues(alpha: 0.05) : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: sel ? AppColors.primary : const Color(0xFFE2E8F0)),
                ),
                child: Row(children: [
                  Container(
                    width: 44, height: 44,
                    decoration: BoxDecoration(color: m.color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                    child: Icon(m.icon, color: m.color, size: 22),
                  ),
                  const SizedBox(width: 14),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(m.label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                    Text(m.sub, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  ]),
                  const Spacer(),
                  if (sel) const Icon(Icons.check_circle, color: AppColors.primary, size: 22),
                ]),
              ),
            );
          },
        )),
        SafeArea(child: Padding(
          padding: const EdgeInsets.all(16),
          child: AppButton(label: 'Chọn phương thức này', onPressed: () => context.pop(), fullWidth: true),
        )),
      ]),
    );
  }
}
