import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_header.dart';

class SeatSwitchReasonScreen extends StatefulWidget {
  const SeatSwitchReasonScreen({super.key});
  @override
  State<SeatSwitchReasonScreen> createState() => _SeatSwitchReasonScreenState();
}

class _SeatSwitchReasonScreenState extends State<SeatSwitchReasonScreen> {
  String? _selected;
  final reasons = [
    (icon: Icons.volume_up, label: 'Quá ồn ào', value: 'noisy'),
    (icon: Icons.wb_sunny, label: 'Ánh sáng không tốt', value: 'light'),
    (icon: Icons.ac_unit, label: 'Quá lạnh / nóng', value: 'temperature'),
    (icon: Icons.groups, label: 'Quá đông người', value: 'crowded'),
    (icon: Icons.chair_alt, label: 'Ghế không thoải mái', value: 'seat'),
    (icon: Icons.wifi_off, label: 'Wifi yếu', value: 'wifi'),
    (icon: Icons.more_horiz, label: 'Lý do khác', value: 'other'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Lý do đổi chỗ'),
      body: Column(children: [
        Expanded(child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: reasons.length,
          itemBuilder: (c, i) {
            final r = reasons[i];
            final sel = _selected == r.value;
            return GestureDetector(
              onTap: () => setState(() => _selected = r.value),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: sel ? AppColors.primary.withValues(alpha: 0.05) : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: sel ? AppColors.primary : const Color(0xFFE2E8F0)),
                ),
                child: Row(children: [
                  Container(
                    width: 44, height: 44,
                    decoration: BoxDecoration(
                      color: sel ? AppColors.primary.withValues(alpha: 0.1) : const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(r.icon, size: 22, color: sel ? AppColors.primary : AppColors.textSecondary),
                  ),
                  const SizedBox(width: 14),
                  Text(r.label, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600,
                    color: sel ? AppColors.primary : AppColors.text)),
                  const Spacer(),
                  if (sel) const Icon(Icons.check_circle, color: AppColors.primary, size: 22),
                ]),
              ),
            );
          },
        )),
        SafeArea(child: Padding(
          padding: const EdgeInsets.all(16),
          child: AppButton(
            label: 'Tìm chỗ mới',
            onPressed: _selected != null ? () => context.push('/seat-switch-options') : null,
            fullWidth: true,
          ),
        )),
      ]),
    );
  }
}
