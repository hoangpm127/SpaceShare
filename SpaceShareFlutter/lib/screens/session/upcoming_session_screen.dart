import 'package:flutter/material.dart';
import '../../models/models.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_header.dart';

class UpcomingSessionScreen extends StatelessWidget {
  final String bookingId;
  const UpcomingSessionScreen({super.key, required this.bookingId});

  @override
  Widget build(BuildContext context) {
    final booking = mockBookings.firstWhere((b) => b.bookingId == bookingId, orElse: () => mockBookings[0]);
    final cluster = booking.cluster ?? mockClusters[0];
    final loc = booking.location ?? mockLocations[0];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Chi tiết đặt chỗ'),
      body: Column(children: [
        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Status banner
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [AppColors.primary, Color(0xFF7C3AED)]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(children: [
                const Icon(Icons.calendar_today, color: Colors.white, size: 24),
                const SizedBox(width: 12),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Đặt chỗ đã xác nhận', style: TextStyle(fontSize: 13, color: Colors.white70)),
                  Text('${booking.bookingDate} · ${booking.startTime} - ${booking.endTime}',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                ]),
              ]),
            ),
            const SizedBox(height: 20),
            _detailCard(context, cluster, loc, booking),
            const SizedBox(height: 16),
            _actionRow(context, loc, cluster, booking),
          ]),
        )),
        SafeArea(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            Expanded(child: AppButton(label: 'Huỷ đặt chỗ', variant: AppButtonVariant.danger,
              onPressed: () => _cancelDialog(context))),
            const SizedBox(width: 10),
            Expanded(child: AppButton(label: 'Xem lộ trình', leftIcon: Icons.directions,
              onPressed: () async {
                final uri = Uri.parse(
                  'https://www.google.com/maps/dir/?api=1'
                  '&destination=${loc.lat},${loc.lng}'
                  '&travelmode=d&dir_action=navigate',
                );
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                } else {
                  await launchUrl(
                    Uri.parse('https://maps.google.com/?q=${loc.lat},${loc.lng}'),
                    mode: LaunchMode.externalApplication,
                  );
                }
              })),
          ]),
        )),
      ]),
    );
  }

  Widget _detailCard(BuildContext context, cluster, loc, booking) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
    child: Column(children: [
      _row('Địa điểm', loc.name),
      const SizedBox(height: 10),
      _row('Khu vực', cluster.displayName),
      const SizedBox(height: 10),
      _row('Ngày', booking.bookingDate),
      const SizedBox(height: 10),
      _row('Giờ', '${booking.startTime} - ${booking.endTime}'),
      const Divider(height: 20),
      Row(children: [
        const Text('Tổng tiền', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
        const Spacer(),
        Text(formatCurrency(booking.totalAmount), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.primary)),
      ]),
    ]),
  );

  Widget _row(String label, String value) => Row(children: [
    Text(label, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
    const Spacer(),
    Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text)),
  ]);

  Widget _actionRow(BuildContext context, loc, cluster, booking) => Row(children: [
    Expanded(child: GestureDetector(
      onTap: () => context.push('/walk-in-qr?clusterId=${cluster.clusterId}'),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.06), borderRadius: BorderRadius.circular(14)),
        child: const Column(children: [
          Icon(Icons.qr_code, color: AppColors.primary, size: 24),
          SizedBox(height: 6),
          Text('QR Check-in', style: TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.w600)),
        ]),
      ),
    )),
    const SizedBox(width: 10),
    Expanded(child: GestureDetector(
      onTap: () async {
        final uri = Uri.parse(
          'https://www.google.com/maps/dir/?api=1'
          '&destination=${loc.lat},${loc.lng}'
          '&travelmode=d&dir_action=navigate',
        );
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        } else {
          await launchUrl(
            Uri.parse('https://maps.google.com/?q=${loc.lat},${loc.lng}'),
            mode: LaunchMode.externalApplication,
          );
        }
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: AppColors.success.withValues(alpha: 0.06), borderRadius: BorderRadius.circular(14)),
        child: const Column(children: [
          Icon(Icons.directions, color: AppColors.success, size: 24),
          SizedBox(height: 6),
          Text('Chỉ đường', style: TextStyle(fontSize: 12, color: AppColors.success, fontWeight: FontWeight.w600)),
        ]),
      ),
    )),
  ]);

  void _cancelDialog(BuildContext context) => showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: const Text('Huỷ đặt chỗ?'),
      content: const Text('Bạn có chắc muốn huỷ đặt chỗ này?'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Không')),
        TextButton(onPressed: () { Navigator.pop(context); context.pop(); }, child: const Text('Huỷ đặt chỗ', style: TextStyle(color: AppColors.error))),
      ],
    ),
  );
}
