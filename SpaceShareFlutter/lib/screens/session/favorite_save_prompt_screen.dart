import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_chip.dart';

class FavoriteSavePromptScreen extends StatefulWidget {
  const FavoriteSavePromptScreen({super.key});
  @override
  State<FavoriteSavePromptScreen> createState() => _FavoriteSavePromptScreenState();
}

class _FavoriteSavePromptScreenState extends State<FavoriteSavePromptScreen> {
  final List<String> _purposes = ['Làm việc cá nhân', 'Làm việc nhóm', 'Học tập', 'Meeting', 'Thư giãn'];
  final Set<String> _selected = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          const Spacer(),
          Container(
            width: 72, height: 72,
            decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.12), shape: BoxShape.circle),
            child: const Icon(Icons.favorite_outline_rounded, size: 36, color: AppColors.primary),
          ),
          const SizedBox(height: 20),
          const Text('Lưu địa điểm này?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.text)),
          const SizedBox(height: 8),
          const Text('Bạn vừa hoàn thành phiên làm việc tại đây.\nMuốn thêm vào Yêu thích không?', textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.5)),
          const SizedBox(height: 28),
          const Align(alignment: Alignment.centerLeft, child: Text('Mục đích sử dụng', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text))),
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: _purposes.map((p) => AppChip(
            label: p,
            selected: _selected.contains(p),
            onTap: () => setState(() => _selected.contains(p) ? _selected.remove(p) : _selected.add(p)),
          )).toList()),
          const Spacer(),
          AppButton(label: 'Lưu vào Yêu thích', fullWidth: true, onPressed: () => context.go('/session-summary')),
          const SizedBox(height: 12),
          AppButton(label: 'Bỏ qua', variant: AppButtonVariant.ghost, fullWidth: true, onPressed: () => context.go('/session-summary')),
        ]),
      )),
    );
  }
}
