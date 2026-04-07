import 'package:flutter/material.dart';
import '../../models/models.dart';
import 'package:go_router/go_router.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';

class BookingReviewScreen extends StatefulWidget {
  const BookingReviewScreen({super.key});
  @override
  State<BookingReviewScreen> createState() => _BookingReviewScreenState();
}

class _BookingReviewScreenState extends State<BookingReviewScreen> {
  String _payMethod = 'wallet';

  static final List<(String, String, IconData, Color, String)> _methods = [
    ('wallet', 'Ví Space Wallet', Icons.account_balance_wallet_outlined, const Color(0xFF10B981), 'Số dư: 350.000₫'),
    ('card', 'Thẻ Tín Dụng/Ghi Nợ', Icons.credit_card, const Color(0xFF4F46E5), ''),
    ('bank', 'Chuyển Khoản/Banking', Icons.account_balance_outlined, const Color(0xFF0EA5E9), ''),
    ('momo', 'Momo', Icons.phone_iphone, const Color(0xFFAB1F8C), ''),
    ('zalopay', 'ZaloPay', Icons.payment, const Color(0xFF0068FF), ''),
  ];

  String _abbrevName(String n) =>
      n.replaceAll('Tầng ', 'T').replaceAll('tầng ', 'T');

  @override
  Widget build(BuildContext context) {
    final cluster = mockClusters[0];
    final loc = mockLocations[0];
    const int hours = 2;
    final double total = cluster.pricePerHour * hours;

    final rows = [
      ('Địa điểm', loc.name),
      ('Khu vực', _abbrevName(cluster.displayName)),
      ('Ngày', '12/3/2026'),
      ('Giờ', '09:00 - 11:00'),
      ('Thời lượng', '2 giờ'),
      ('Số người', '1 người'),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Xác nhận đặt chỗ'),
      body: Column(children: [
        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            // Card 1: Thông tin đặt chỗ
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE2E8F0))),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Thông tin đặt chỗ',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.text)),
                const SizedBox(height: 16),
                ...rows.map((r) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(r.$1,
                      style: const TextStyle(fontSize: 14, color: Color(0xFF64748B))),
                    const SizedBox(width: 24),
                    Expanded(child: Text(r.$2,
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text))),
                  ]),
                )),
              ]),
            ),
            const SizedBox(height: 12),

            // Card 2: Chính sách huỷ
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF3F0FE),
                borderRadius: BorderRadius.circular(16)),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  width: 30, height: 30,
                  decoration: const BoxDecoration(
                    color: Color(0xFF4F46E5), shape: BoxShape.circle),
                  child: const Center(child: Text('i',
                    style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14)))),
                const SizedBox(width: 12),
                const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Chính sách huỷ',
                    style: TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF4338CA))),
                  SizedBox(height: 4),
                  Text('Huỷ miễn phí trước 30 phút. Sau đó phí huỷ 30% tổng giá trị.',
                    style: TextStyle(
                      fontSize: 13, color: Color(0xFF6D5FDB), height: 1.45)),
                ])),
              ]),
            ),
            const SizedBox(height: 12),

            // Card 3: Voucher
            GestureDetector(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE2E8F0))),
                child: Row(children: [
                  Container(
                    width: 38, height: 38,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF7ED),
                      borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.local_offer_outlined,
                      color: Color(0xFFF97316), size: 20)),
                  const SizedBox(width: 12),
                  const Text('Thêm mã giảm giá / voucher',
                    style: TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text)),
                  const Spacer(),
                  const Icon(Icons.chevron_right, color: AppColors.textSecondary),
                ]),
              ),
            ),
            const SizedBox(height: 20),

            // Phương thức thanh toán
            const Text('Phương thức thanh toán',
              style: TextStyle(
                fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE2E8F0))),
              child: Column(children: List.generate(_methods.length, (i) {
                final m = _methods[i];
                final sel = _payMethod == m.$1;
                final isFirst = i == 0;
                final isLast = i == _methods.length - 1;
                return InkWell(
                  onTap: () => setState(() => _payMethod = m.$1),
                  borderRadius: BorderRadius.only(
                    topLeft: isFirst ? const Radius.circular(16) : Radius.zero,
                    topRight: isFirst ? const Radius.circular(16) : Radius.zero,
                    bottomLeft: isLast ? const Radius.circular(16) : Radius.zero,
                    bottomRight: isLast ? const Radius.circular(16) : Radius.zero),
                  child: Column(children: [
                    if (!isFirst)
                      const Divider(height: 1, indent: 16, endIndent: 16,
                        color: Color(0xFFF1F5F9)),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 13),
                      child: Row(children: [
                        Container(
                          width: 38, height: 38,
                          decoration: BoxDecoration(
                            color: m.$4.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(10)),
                          child: Icon(m.$3, color: m.$4, size: 20)),
                        const SizedBox(width: 12),
                        Expanded(child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(m.$2,
                              style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w600,
                                color: AppColors.text)),
                            if (m.$5.isNotEmpty)
                              Text(m.$5,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary)),
                          ])),
                        Container(
                          width: 20, height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: sel ? AppColors.primary : Colors.transparent,
                            border: Border.all(
                              color: sel
                                  ? AppColors.primary
                                  : const Color(0xFFCBD5E1),
                              width: 2)),
                          child: sel
                              ? const Icon(Icons.check, size: 11,
                                  color: Colors.white)
                              : null),
                      ]),
                    ),
                  ]),
                );
              })),
            ),
            const SizedBox(height: 20),

            // Card 4: Chi tiết thanh toán
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE2E8F0))),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Chi tiết thanh toán',
                  style: TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.text)),
                const SizedBox(height: 16),
                Row(children: [
                  Text('${formatCurrency(cluster.pricePerHour)} × $hours giờ',
                    style: const TextStyle(fontSize: 14, color: Color(0xFF64748B))),
                  const Spacer(),
                  Text(formatCurrency(total),
                    style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text)),
                ]),
                const SizedBox(height: 12),
                const Row(children: [
                  Text('Giảm giá',
                    style: TextStyle(fontSize: 14, color: Color(0xFF64748B))),
                  Spacer(),
                  Text('-0đ',
                    style: TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text)),
                ]),
                const SizedBox(height: 16),
                const Divider(height: 1, color: Color(0xFFF1F5F9)),
                const SizedBox(height: 16),
                Row(children: [
                  const Text('Tổng cộng',
                    style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.text)),
                  const Spacer(),
                  Text(formatCurrency(total),
                    style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.w800,
                      color: AppColors.primary)),
                ]),
              ]),
            ),
          ]),
        )),

        // CTA
        SafeArea(child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          child: SizedBox(
            width: double.infinity, height: 56,
            child: ElevatedButton(
              onPressed: () => context.push('/booking-success'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20))),
              child: Text('Thanh toán ${formatCurrency(total)}',
                style: const TextStyle(
                  fontSize: 17, fontWeight: FontWeight.w800)),
            ),
          ),
        )),
      ]),
    );
  }
}