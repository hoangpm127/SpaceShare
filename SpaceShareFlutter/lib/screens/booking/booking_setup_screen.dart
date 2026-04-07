import 'package:flutter/material.dart';
import '../../models/models.dart';
import 'package:go_router/go_router.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_header.dart';

class BookingSetupScreen extends StatefulWidget {
  final String clusterId;
  const BookingSetupScreen({super.key, required this.clusterId});
  @override
  State<BookingSetupScreen> createState() => _BookingSetupScreenState();
}

class _BookingSetupScreenState extends State<BookingSetupScreen> {
  DateTime _date = DateTime.now().add(const Duration(days: 1));
  String _startTime = '09:00';
  int _personCount = 1;
  final _times = ['07:00', '08:00', '09:00', '10:00', '11:00', '12:00', '13:00', '14:00', '15:00', '16:00', '17:00', '18:00', '19:00', '20:00'];

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context, initialDate: _date,
      firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (d != null) setState(() => _date = d);
  }

  @override
  Widget build(BuildContext context) {
    final cluster = mockClusters.firstWhere((c) => c.clusterId == widget.clusterId, orElse: () => mockClusters[0]);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Thiết lập đặt chỗ'),
      body: Column(children: [
        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Location info
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
              child: Row(children: [
                Container(
                  width: 48, height: 48,
                  decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.chair_alt, color: AppColors.primary, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(cluster.displayName, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
                  Text(cluster.location?.name ?? '', style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                  Text(formatCurrency(cluster.pricePerHour) + '/giờ', style: const TextStyle(fontSize: 12, color: AppColors.primary)),
                ])),
              ]),
            ),
            const SizedBox(height: 24),
            _label('Ngày'),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: _pickDate,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE2E8F0))),
                child: Row(children: [
                  const Icon(Icons.calendar_today, size: 18, color: AppColors.primary),
                  const SizedBox(width: 10),
                  Text('${_date.day}/${_date.month}/${_date.year}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                  const Spacer(),
                  const Icon(Icons.keyboard_arrow_down, color: AppColors.textSecondary),
                ]),
              ),
            ),
            const SizedBox(height: 20),
            _label('Giờ bắt đầu'),
            const SizedBox(height: 8),
            SizedBox(
              height: 44,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _times.length,
                itemBuilder: (c, i) {
                  final t = _times[i];
                  final sel = t == _startTime;
                  return GestureDetector(
                    onTap: () => setState(() => _startTime = t),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: sel ? AppColors.primary : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: sel ? AppColors.primary : const Color(0xFFE2E8F0)),
                      ),
                      child: Center(child: Text(t, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: sel ? Colors.white : AppColors.text))),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            _label('Số người'),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Row(children: [
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: _personCount > 1 ? () => setState(() => _personCount--) : null,
                  color: _personCount > 1 ? AppColors.primary : const Color(0xFFCBD5E1),
                ),
                Expanded(
                  child: Center(child: Text(
                    '$_personCount người',
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.text),
                  )),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: _personCount < 10 ? () => setState(() => _personCount++) : null,
                  color: _personCount < 10 ? AppColors.primary : const Color(0xFFCBD5E1),
                ),
              ]),
            ),
            const SizedBox(height: 24),
            if (_startTime.isNotEmpty) Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(14)),
              child: Row(children: [
                const Icon(Icons.people_outline, size: 18, color: AppColors.primary),
                const SizedBox(width: 8),
                Text('$_personCount người', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text)),
                const Spacer(),
                Text(formatCurrency(cluster.pricePerHour * _personCount), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.primary)),
              ]),
            ),
          ]),
        )),
        SafeArea(child: Padding(
          padding: const EdgeInsets.all(16),
          child: AppButton(
            label: 'Xem lại đặt chỗ',
            onPressed: _startTime.isNotEmpty ? () => context.push('/booking-review') : null,
            fullWidth: true,
          ),
        )),
      ]),
    );
  }

  Widget _label(String t) => Text(t, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text));
}
