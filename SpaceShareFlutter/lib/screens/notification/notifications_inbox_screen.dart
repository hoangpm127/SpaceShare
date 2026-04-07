import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/models.dart';
import '../../store/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';
import '../../widgets/empty_state_widget.dart';

const _kFilters = [
  ('Tất cả', null),
  ('Phiên', 'session'),
  ('Ví', 'payment'),
  ('Khuyến mãi', 'promotion'),
  ('Sự kiện', 'event'),
  ('Khác', 'other'),
];

class NotificationsInboxScreen extends StatefulWidget {
  const NotificationsInboxScreen({super.key});
  @override
  State<NotificationsInboxScreen> createState() => _NotificationsInboxScreenState();
}

class _NotificationsInboxScreenState extends State<NotificationsInboxScreen> {
  String? _activeFilter; // null = Tất cả

  bool _matchesFilter(NotificationModel n) {
    if (_activeFilter == null) return true;
    if (_activeFilter == 'other') {
      return !['session', 'payment', 'promotion', 'event'].contains(n.type);
    }
    return n.type == _activeFilter;
  }

  void _onTap(BuildContext context, AppState state, NotificationModel notif) {
    state.markNotificationRead(notif.notificationId);
    if (notif.type == 'session') {
      context.push('/active-session');
    } else {
      context.push('/notification-detail', extra: notif);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(builder: (context, state, _) {
      final notifs = state.notifications.where(_matchesFilter).toList();
      final hasUnread = state.notifications.any((n) => !n.isRead);
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppHeader(
          title: 'Thông báo',
          showBack: false,
          rightAction: hasUnread
              ? TextButton(
                  onPressed: () => state.markAllNotificationsRead(),
                  child: const Text('Đọc tất cả', style: TextStyle(fontSize: 13, color: AppColors.primary)),
                )
              : null,
        ),
        body: Column(children: [
          // Filter chips
          SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: _kFilters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final (label, type) = _kFilters[i];
                final active = _activeFilter == type;
                return GestureDetector(
                  onTap: () => setState(() => _activeFilter = type),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: active ? AppColors.primary : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: active ? AppColors.primary : const Color(0xFFE2E8F0)),
                    ),
                    child: Text(label,
                      style: TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w600,
                        color: active ? Colors.white : AppColors.textSecondary,
                      )),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: notifs.isEmpty
                ? const EmptyStateWidget(icon: Icons.notifications_none_rounded, title: 'Không có thông báo', subtitle: 'Không tìm thấy thông báo nào ở mục này')
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    itemCount: notifs.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, i) => _NotifTile(
                      notif: notifs[i],
                      onTap: () => _onTap(context, state, notifs[i]),
                    ),
                  ),
          ),
        ]),
      );
    });
  }
}

class _NotifTile extends StatelessWidget {
  final NotificationModel notif;
  final VoidCallback onTap;
  const _NotifTile({required this.notif, required this.onTap});

  Color get _typeColor {
    switch (notif.type) {
      case 'booking': return AppColors.primary;
      case 'session': return AppColors.success;
      case 'wallet': return const Color(0xFFF59E0B);
      default: return AppColors.textSecondary;
    }
  }

  IconData get _typeIcon {
    switch (notif.type) {
      case 'booking': return Icons.event_available_outlined;
      case 'session': return Icons.work_outline_rounded;
      case 'wallet': return Icons.account_balance_wallet_outlined;
      default: return Icons.notifications_none_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final unread = notif.isRead == false;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: unread ? AppColors.primary.withValues(alpha: 0.05) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: unread ? AppColors.primary.withValues(alpha: 0.2) : const Color(0xFFE2E8F0)),
        ),
        child: Row(children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(color: _typeColor.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
            child: Icon(_typeIcon, size: 20, color: _typeColor),
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(notif.title, style: TextStyle(fontSize: 14, fontWeight: unread ? FontWeight.w700 : FontWeight.w500, color: AppColors.text)),
            const SizedBox(height: 2),
            Text(notif.body, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          ])),
          if (unread) Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle)),
        ]),
      ),
    );
  }
}
