import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/seat_cluster_card.dart';

class SearchInputScreen extends StatefulWidget {
  const SearchInputScreen({super.key});
  @override
  State<SearchInputScreen> createState() => _SearchInputScreenState();
}

class _SearchInputScreenState extends State<SearchInputScreen> {
  final _searchCtrl = TextEditingController();
  final _recent = ['The Coffee House', 'Deep Work Pod', 'Toong Tây Hồ'];

  @override
  void dispose() { _searchCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final query = _searchCtrl.text.toLowerCase();
    final results = query.isEmpty ? [] : mockClusters.where((c) =>
      c.displayName.toLowerCase().contains(query) || (c.location?.name.toLowerCase().contains(query) ?? false)).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
              child: Row(children: [
                Expanded(child: TextField(
                  controller: _searchCtrl,
                  autofocus: true,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Tìm quán, khu vực...',
                    prefixIcon: const Icon(Icons.search, size: 20),
                    suffixIcon: _searchCtrl.text.isNotEmpty
                        ? IconButton(icon: const Icon(Icons.close, size: 18), onPressed: () { _searchCtrl.clear(); setState(() {}); })
                        : null,
                    filled: true, fillColor: Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.primary, width: 2)),
                  ),
                )),
                const SizedBox(width: 8),
                TextButton(onPressed: () => context.go('/search'), child: const Text('Huỷ')),
              ]),
            ),
            // View mode switcher
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(children: [
                _ModeBtn(icon: Icons.map_outlined, label: 'Bản đồ', onTap: () => context.push('/map-search')),
                const SizedBox(width: 8),
                _ModeBtn(icon: Icons.list, label: 'Danh sách', onTap: () => context.push('/list-search')),
                const SizedBox(width: 8),
                _ModeBtn(icon: Icons.auto_awesome, label: 'AI', onTap: () => context.push('/ai-suggestions')),
              ]),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: query.isEmpty
                  ? ListView(padding: const EdgeInsets.symmetric(horizontal: 16), children: [
                      const Text('Tìm kiếm gần đây', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text)),
                      const SizedBox(height: 12),
                      ..._recent.map((r) => ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.history, color: AppColors.textSecondary, size: 18),
                        title: Text(r, style: const TextStyle(fontSize: 14)),
                        onTap: () { _searchCtrl.text = r; setState(() {}); },
                      )),
                    ])
                  : results.isEmpty
                      ? const Center(child: Text('Không tìm thấy kết quả', style: TextStyle(color: AppColors.textSecondary)))
                      : ListView.builder(
                          itemCount: results.length,
                          itemBuilder: (c, i) => SeatClusterCard(
                            cluster: results[i],
                            onTap: () => context.push('/cluster-detail?clusterId=${results[i].clusterId}'),
                          ),
                        ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModeBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _ModeBtn({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFFE2E8F0))),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 16, color: AppColors.primary),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.text)),
      ]),
    ),
  );
}
