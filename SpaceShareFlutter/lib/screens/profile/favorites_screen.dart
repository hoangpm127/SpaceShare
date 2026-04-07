import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../store/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';
import '../../widgets/empty_state_widget.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(builder: (context, state, _) {
      final favs = state.favorites;
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: const AppHeader(title: 'Yêu thích'),
        body: favs.isEmpty
            ? const EmptyStateWidget(icon: Icons.favorite_outline_rounded, title: 'Chưa có yêu thích', subtitle: 'Lưu các địa điểm yêu thích để dễ đặt chỗ lần sau')
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: favs.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, i) {
                  final fav = favs[i];
                  return Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
                    child: Row(children: [
                      Container(
                        width: 48, height: 48,
                        decoration: BoxDecoration(color: const Color(0xFFFEE2E2), borderRadius: BorderRadius.circular(14)),
                        child: const Icon(Icons.favorite_rounded, color: Color(0xFFEF4444), size: 24),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(fav.location?.name ?? 'Địa điểm', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text)),
                        if (fav.purposeTags.isNotEmpty) Text(fav.purposeTags.join(', '), style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                      ])),
                      Row(children: [
                        IconButton(icon: const Icon(Icons.open_in_new_rounded, size: 18, color: AppColors.primary), onPressed: () => context.push('/location-detail', extra: fav.location)),
                        IconButton(icon: const Icon(Icons.delete_outline_rounded, size: 18, color: Color(0xFFEF4444)), onPressed: () => state.toggleFavorite(fav.locationId, fav.clusterId)),
                      ]),
                    ]),
                  );
                },
              ),
      );
    });
  }
}
