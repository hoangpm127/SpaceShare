import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../data/mock_data.dart';
import '../../models/models.dart';
import '../../store/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_header.dart';

const _motivationalQuotes = [
  '"Mỗi giờ tập trung hôm nay là một bước tiến đến mục tiêu của bạn." ✨',
  '"Năng suất không phải về làm nhiều hơn, mà là làm đúng hơn." 🎯',
  '"Môi trường tốt tạo ra công việc tốt. Hãy tận hưởng khoảnh khắc này!" 🌱',
  '"Bạn đang xây dựng thói quen làm việc tốt hơn mỗi ngày." 💪',
  '"Sự kiên trì hôm nay là thành công của ngày mai." 🚀',
  '"Deep work is superpower. Bạn đang luyện tập nó ngay lúc này!" 🧠',
];

class ActiveSessionScreen extends StatefulWidget {
  const ActiveSessionScreen({super.key});
  @override
  State<ActiveSessionScreen> createState() => _ActiveSessionScreenState();
}

class _ActiveSessionScreenState extends State<ActiveSessionScreen> {
  late Duration _elapsed;
  late DateTime _startTime;
  late String _quote;
  final bool _isPrivateRoom = false; // would come from session data

  @override
  void initState() {
    super.initState();
    _startTime = DateTime.now().subtract(const Duration(hours: 1, minutes: 3));
    _elapsed = DateTime.now().difference(_startTime);
    _quote = _motivationalQuotes[Random().nextInt(_motivationalQuotes.length)];
    _tick();
  }

  void _tick() async {
    while (mounted) {
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) setState(() => _elapsed = DateTime.now().difference(_startTime));
    }
  }

  String get _elapsedStr {
    final h = _elapsed.inHours;
    final m = _elapsed.inMinutes % 60;
    final s = _elapsed.inSeconds % 60;
    return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final session = state.activeSession ?? mockSessions.firstWhere((s) => s.status == 'active', orElse: () => mockSessions[0]);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppHeader(
        title: 'Phiên đang hoạt động',
        rightAction: IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
      ),
      body: Column(children: [
        // Timer banner
        Container(
          color: AppColors.success,
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
          child: Column(children: [
            const Text('Thời gian làm việc', style: TextStyle(fontSize: 13, color: Colors.white70)),
            const SizedBox(height: 4),
            Text(_elapsedStr, style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w800, color: Colors.white, fontFeatures: [FontFeature.tabularFigures()])),
            Text(formatCurrency(((session.totalCost ?? 0) * _elapsed.inMinutes / 60).clamp(0, (session.totalCost ?? 0) + 50000)),
              style: const TextStyle(fontSize: 18, color: Colors.white70, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            // AI motivational quote
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(children: [
                const Text('🤖', style: TextStyle(fontSize: 14)),
                const SizedBox(width: 8),
                Expanded(child: Text(_quote,
                  style: const TextStyle(fontSize: 12, color: Colors.white, fontStyle: FontStyle.italic, height: 1.4))),
              ]),
            ),
          ]),
        ),
        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Location info
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
              child: Row(children: [
                Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.chair_alt, color: AppColors.primary, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(session.cluster?.displayName ?? '', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                  Text(session.location?.name ?? '', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                ])),
              ]),
            ),
            const SizedBox(height: 16),
            // Session stats
            Row(children: [
              _statCard('Đổi chỗ', '${session.switchCount} lần', Icons.swap_horiz, AppColors.warning),
              const SizedBox(width: 12),
              _statCard('Bắt đầu', '09:15', Icons.access_time, AppColors.primary),
            ]),
            const SizedBox(height: 20),
            // Amenities
            const Text('Gọi tiện ích', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 10),
            _buildAmenities(context),
            const SizedBox(height: 20),
            // Actions
            const Text('Hành động', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: _actionBtn(Icons.swap_horiz, 'Đổi chỗ', AppColors.warning, () => context.push('/seat-switch-reason'))),
              const SizedBox(width: 10),
              Expanded(child: _actionBtn(Icons.more_time, 'Gia hạn', AppColors.primary, () => context.push('/extend-session'))),
              const SizedBox(width: 10),
              Expanded(child: _actionBtn(Icons.help_outline, 'Hỗ trợ', AppColors.textSecondary, () => context.push('/contact-support'))),
            ]),
          ]),
        )),
        SafeArea(child: Padding(
          padding: const EdgeInsets.all(16),
          child: AppButton(label: 'Kết thúc phiên', variant: AppButtonVariant.danger,
            onPressed: () => context.push('/session-checkout'), fullWidth: true),
        )),
      ]),
    );
  }

  Widget _buildAmenities(BuildContext context) {
    final items = [
      (_AmenityItem(Icons.local_drink_outlined, 'Đồ uống', const Color(0xFF0891B2))),
      (_AmenityItem(Icons.fastfood_outlined, 'Đồ ăn', const Color(0xFFEA580C))),
      if (_isPrivateRoom) _AmenityItem(Icons.ac_unit_outlined, 'Điều hòa', const Color(0xFF0284C7)),
      if (_isPrivateRoom) _AmenityItem(Icons.music_note_outlined, 'Âm nhạc', const Color(0xFF7C3AED)),
      _AmenityItem(Icons.cleaning_services_outlined, 'Dọn dẹp', const Color(0xFF059669)),
      _AmenityItem(Icons.more_horiz, 'Khác', AppColors.textSecondary),
    ];
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
      child: Column(children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: items.map((item) => GestureDetector(
            onTap: () => _showAmenitySheet(context, item.label),
            child: Column(children: [
              Container(
                width: 48, height: 48,
                decoration: BoxDecoration(color: item.color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(14)),
                child: Icon(item.icon, size: 22, color: item.color),
              ),
              const SizedBox(height: 5),
              Text(item.label, style: const TextStyle(fontSize: 11, color: AppColors.text, fontWeight: FontWeight.w500)),
            ]),
          )).toList(),
        ),
      ]),
    );
  }

  void _showAmenitySheet(BuildContext context, String type) {
    final options = _amenityOptions[type] ?? ['Gọi nhân viên hỗ trợ'];
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2)))),
          const SizedBox(height: 16),
          Text('Gọi $type', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.text)),
          const SizedBox(height: 14),
          ...options.map((opt) => ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Container(
              width: 40, height: 40,
              decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.add_circle_outline, color: AppColors.primary, size: 20),
            ),
            title: Text(opt, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textTertiary),
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Đã gửi yêu cầu: $opt'), backgroundColor: AppColors.success,
                  behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
              );
            },
          )),
        ]),
      ),
    );
  }

  static const _amenityOptions = {
    'Đồ uống': ['Cà phê đen', 'Cà phê sữa', 'Trà xanh', 'Nước lọc', 'Nước ngọt'],
    'Đồ ăn': ['Bánh mì', 'Sandwich', 'Salad', 'Mì gói', 'Snack'],
    'Điều hòa': ['Tăng nhiệt độ', 'Giảm nhiệt độ', 'Tắt điều hòa', 'Chế độ gió'],
    'Âm nhạc': ['Bật nhạc Lo-fi', 'Bật nhạc Jazz', 'Tắt nhạc', 'Tăng âm lượng', 'Giảm âm lượng'],
    'Dọn dẹp': ['Lau bàn', 'Đổ rác', 'Bổ sung khăn giấy'],
    'Khác': ['Yêu cầu sạc dự phòng', 'Hỏi mật khẩu WiFi', 'Gọi nhân viên', 'Phản ánh sự cố'],
  };

  Widget _statCard(String label, String value, IconData icon, Color color) => Expanded(child: Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFFE2E8F0))),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, size: 18, color: color),
      const SizedBox(height: 8),
      Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: color)),
      Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
    ]),
  ));

  Widget _actionBtn(IconData icon, String label, Color color, VoidCallback onTap) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(14)),
      child: Column(children: [
        Icon(icon, size: 22, color: color),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 12, color: color, fontWeight: FontWeight.w600)),
      ]),
    ),
  );
}

class _AmenityItem {
  final IconData icon;
  final String label;
  final Color color;
  const _AmenityItem(this.icon, this.label, this.color);
}
