import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';

class SavedLocationsScreen extends StatefulWidget {
  const SavedLocationsScreen({super.key});
  @override
  State<SavedLocationsScreen> createState() => _SavedLocationsScreenState();
}

class _SavedLocationsScreenState extends State<SavedLocationsScreen> {
  final List<Map<String, String>> _locations = [
    {'name': 'Nhà', 'address': '123 Đường Lê Lợi, Q.1, TP.HCM', 'icon': 'home'},
    {'name': 'Văn phòng', 'address': '45 Đường Nguyễn Huệ, Q.1, TP.HCM', 'icon': 'work'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppHeader(
        title: 'Địa điểm đã lưu',
        rightAction: IconButton(icon: const Icon(Icons.add_rounded, color: AppColors.primary), onPressed: () => _showAddDialog(context)),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _locations.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          final loc = _locations[i];
          final isHome = loc['icon'] == 'home';
          return Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
            child: Row(children: [
              Container(
                width: 40, height: 40,
                decoration: BoxDecoration(color: (isHome ? AppColors.primary : AppColors.success).withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
                child: Icon(isHome ? Icons.home_outlined : Icons.work_outline_rounded, color: isHome ? AppColors.primary : AppColors.success, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(loc['name']!, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text)),
                Text(loc['address']!, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              ])),
              IconButton(
                icon: const Icon(Icons.delete_outline_rounded, size: 18, color: Color(0xFFEF4444)),
                onPressed: () => setState(() => _locations.removeAt(i)),
              ),
            ]),
          );
        },
      ),
    );
  }

  void _showAddDialog(BuildContext context) {
    showDialog(context: context, builder: (_) => AlertDialog(
      title: const Text('Thêm địa điểm'),
      content: const Text('Tính năng sẽ sớm ra mắt.'),
      actions: [TextButton(onPressed: () => context.pop(), child: const Text('OK'))],
    ));
  }
}
