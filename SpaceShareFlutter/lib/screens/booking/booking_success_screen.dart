import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';

class BookingSuccessScreen extends StatelessWidget {
  const BookingSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Success icon
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 600),
                curve: Curves.elasticOut,
                builder: (c, v, child) => Transform.scale(scale: v, child: child),
                child: Container(
                  width: 110, height: 110,
                  decoration: BoxDecoration(
                    color: AppColors.success.withValues(alpha: 0.1),
                    shape: BoxShape.circle),
                  child: const Icon(Icons.check_circle, size: 64, color: AppColors.success),
                ),
              ),
              const SizedBox(height: 24),
              const Text('Đặt chỗ thành công!',
                style: TextStyle(
                  fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.text)),
              const SizedBox(height: 16),

              // Booking code block
              const Text('Mã booking của bạn',
                style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0EDFF),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFCBC4FE), width: 1.5)),
                child: const Text('b-now',
                  style: TextStyle(
                    fontSize: 22, fontWeight: FontWeight.w800,
                    color: Color(0xFF4F46E5), letterSpacing: 3)),
              ),
              const SizedBox(height: 28),

              // Info card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFE2E8F0))),
                child: Column(children: [
                  const _InfoRow(icon: Icons.storefront_outlined, label: 'Địa điểm',
                    value: 'The Coffee House - Đinh Tiên Hoàng'),
                  const SizedBox(height: 12),
                  const _InfoRow(icon: Icons.chair_outlined, label: 'Khu vực',
                    value: 'Khu Cửa Sổ T1'),
                  const SizedBox(height: 12),
                  const _InfoRow(icon: Icons.calendar_today, label: 'Ngày',
                    value: '12/3/2026'),
                  const SizedBox(height: 12),
                  const _InfoRow(icon: Icons.access_time, label: 'Giờ',
                    value: '09:00 - 11:00'),
                ]),
              ),
              const SizedBox(height: 32),

              // Primary CTA
              SizedBox(
                width: double.infinity, height: 56,
                child: ElevatedButton.icon(
                  onPressed: () =>
                      context.push('/seat-guide?locationId=loc1&clusterId=cl1'),
                  icon: const Icon(Icons.directions_walk_outlined, size: 20),
                  label: const Text('Đi tới chỗ ngồi',
                    style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w800)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20))),
                ),
              ),
              const SizedBox(height: 16),

              // Secondary row
              Row(children: [
                GestureDetector(
                  onTap: () => context.go('/sessions'),
                  child: const Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.receipt_long_outlined,
                      size: 15, color: AppColors.primary),
                    SizedBox(width: 5),
                    Text('Xem chi tiết booking',
                      style: TextStyle(
                        fontSize: 14, color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.primary)),
                  ]),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {},
                  child: const Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.share_outlined,
                      size: 15, color: AppColors.textSecondary),
                    SizedBox(width: 5),
                    Text('Chia sẻ',
                      style: TextStyle(
                        fontSize: 14, color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600)),
                  ]),
                ),
              ]),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Row(children: [
    Icon(icon, size: 18, color: AppColors.primary),
    const SizedBox(width: 10),
    Text('$label: ',
      style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
    Expanded(child: Text(value,
      style: const TextStyle(
        fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text),
      overflow: TextOverflow.ellipsis)),
  ]);
}

