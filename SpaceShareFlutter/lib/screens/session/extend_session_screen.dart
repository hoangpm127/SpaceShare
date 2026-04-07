import 'package:flutter/material.dart';
import '../../models/models.dart';
import 'package:go_router/go_router.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_header.dart';

class ExtendSessionScreen extends StatefulWidget {
  const ExtendSessionScreen({super.key});
  @override
  State<ExtendSessionScreen> createState() => _ExtendSessionScreenState();
}

class _ExtendSessionScreenState extends State<ExtendSessionScreen> {
  int _extraHours = 1;

  @override
  Widget build(BuildContext context) {
    final pricePerHour = mockClusters[0].pricePerHour;
    final extraCost = pricePerHour * _extraHours;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Gia hạn phiên'),
      body: Column(children: [
        Expanded(child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
              child: Row(children: [
                const Icon(Icons.access_time, color: AppColors.primary, size: 22),
                const SizedBox(width: 10),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Giờ kết thúc hiện tại', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  const Text('11:00', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.text)),
                ]),
              ]),
            ),
            const SizedBox(height: 28),
            const Text('Gia hạn thêm', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 16),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              IconButton(
                onPressed: _extraHours > 1 ? () => setState(() => _extraHours--) : null,
                icon: Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(
                    border: Border.all(color: _extraHours > 1 ? AppColors.primary : const Color(0xFFE2E8F0)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.remove, color: _extraHours > 1 ? AppColors.primary : AppColors.textSecondary),
                ),
              ),
              const SizedBox(width: 24),
              Column(children: [
                Text('$_extraHours', style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: AppColors.primary)),
                const Text('giờ', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
              ]),
              const SizedBox(width: 24),
              IconButton(
                onPressed: _extraHours < 5 ? () => setState(() => _extraHours++) : null,
                icon: Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(
                    color: _extraHours < 5 ? AppColors.primary : Colors.transparent,
                    border: Border.all(color: _extraHours < 5 ? AppColors.primary : const Color(0xFFE2E8F0)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.add, color: _extraHours < 5 ? Colors.white : AppColors.textSecondary),
                ),
              ),
            ]),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(14)),
              child: Row(children: [
                const Icon(Icons.access_time, size: 18, color: AppColors.primary),
                const SizedBox(width: 8),
                Text('Giờ kết thúc mới: ${11 + _extraHours}:00', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text)),
                const Spacer(),
                Text('+${formatCurrency(extraCost)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.primary)),
              ]),
            ),
          ]),
        )),
        SafeArea(child: Padding(
          padding: const EdgeInsets.all(16),
          child: AppButton(label: 'Xác nhận gia hạn · ${formatCurrency(extraCost)}',
            onPressed: () => context.pop(), fullWidth: true),
        )),
      ]),
    );
  }
}
