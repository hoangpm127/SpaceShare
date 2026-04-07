import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../store/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';

class ProfileDashboardScreen extends StatelessWidget {
  const ProfileDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(builder: (context, state, _) {
      final user = state.user;
      final menuItems = [
        (Icons.place_outlined, 'Nơi đã ngồi', '/places-you-sat'),
        (Icons.favorite_outline_rounded, 'Yêu thích', '/favorites'),
        (Icons.tune_rounded, 'Sở thích của tôi', '/my-preferences'),
        (Icons.local_fire_department_outlined, 'Chuỗi thói quen', '/habit-streak'),
        (Icons.rate_review_outlined, 'Đánh giá của tôi', '/my-reviews'),
        (Icons.account_balance_wallet_outlined, 'Ví Space Share', '/wallet-entry'),
        (Icons.person_outline_rounded, 'Thông tin tài khoản', '/account-info'),
        (Icons.bookmark_outline_rounded, 'Địa điểm đã lưu', '/saved-locations'),
        (Icons.privacy_tip_outlined, 'Quyền riêng tư & AI', '/privacy-ai'),
        (Icons.settings_outlined, 'Cài đặt ứng dụng', '/app-settings'),
      ];

      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppHeader(
          title: 'Hồ Sơ',
          showBack: false,
          centerTitle: true,
          rightAction: IconButton(icon: const Icon(Icons.logout_rounded), onPressed: () {
            context.read<AppState>().logout();
            context.go('/splash');
          }),
        ),
        body: SingleChildScrollView(child: Column(children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(color: Colors.white),
            child: Column(children: [
              CircleAvatar(radius: 36, backgroundColor: AppColors.primary.withValues(alpha: 0.18), child: Text(user?.displayName.substring(0, 1) ?? 'U', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.primary))),
              const SizedBox(height: 10),
              Text(user?.displayName ?? '', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.text)),
              const SizedBox(height: 6),
              _buildBadge(),
              const SizedBox(height: 16),
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                _statItem('42', 'Phiên'),
                _statItem('87h', 'Giờ'),
                _statItem('8', 'Yêu thích'),
              ]),
            ]),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.white,
            child: Column(children: menuItems.map((item) => ListTile(
              leading: Icon(item.$1, size: 22, color: AppColors.primary),
              title: Text(item.$2, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.text)),
              trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
              onTap: () => context.push(item.$3),
            )).toList()),
          ),
          const SizedBox(height: 24),
        ])),
      );
    });
  }

  Widget _statItem(String value, String label) {
    return Column(children: [
      Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.text)),
      Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
    ]);
  }

  // Streak = 34 days (mock). Rules: <7 → nhộng, 7-29 → ong thợ, 30+ → ong chúa
  static const int _mockStreak = 34;

  Widget _buildBadge() {
    final (emoji, title, sub, grad) = _mockStreak >= 30
        ? ('👑', 'Ong Chúa', 'Streak 30+ ngày', [const Color(0xFFFF6B00), const Color(0xFFFFB800)])
        : _mockStreak >= 7
            ? ('🐝', 'Ong Thợ', 'Streak $_mockStreak ngày', [const Color(0xFFF59E0B), const Color(0xFFFFD700)])
            : ('🐛', 'Nhộng', 'Streak $_mockStreak ngày', [const Color(0xFF84CC16), const Color(0xFF22C55E)]);
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: grad),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: grad.last.withValues(alpha: 0.35), blurRadius: 8, offset: const Offset(0, 3))],
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Text(emoji, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 6),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white)),
            Text(sub, style: const TextStyle(fontSize: 10, color: Colors.white70)),
          ]),
        ]),
      ),
    );
  }
}
