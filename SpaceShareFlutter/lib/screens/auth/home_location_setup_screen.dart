import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../store/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';

class HomeLocationSetupScreen extends StatefulWidget {
  const HomeLocationSetupScreen({super.key});
  @override
  State<HomeLocationSetupScreen> createState() => _HomeLocationSetupScreenState();
}

class _HomeLocationSetupScreenState extends State<HomeLocationSetupScreen> {
  final _searchCtrl = TextEditingController();
  String? _selected;
  bool _useGps = false;

  final suggestions = [
    'Hoàn Kiếm, Hà Nội', 'Đống Đa, Hà Nội', 'Hai Bà Trưng, Hà Nội',
    'Tây Hồ, Hà Nội', 'Cầu Giấy, Hà Nội', 'Nam Từ Liêm, Hà Nội',
  ];

  @override
  void dispose() { _searchCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => context.pop())),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Vị trí nhà/văn phòng', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.text)),
              const SizedBox(height: 8),
              const Text('Chúng tôi sẽ gợi ý chỗ ngồi gần bạn nhất.',
                style: TextStyle(fontSize: 15, color: AppColors.textSecondary)),
              const SizedBox(height: 24),
              // GPS option
              GestureDetector(
                onTap: () => setState(() => _useGps = !_useGps),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: _useGps ? AppColors.primary.withValues(alpha: 0.06) : Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: _useGps ? AppColors.primary : const Color(0xFFE2E8F0)),
                  ),
                  child: Row(children: [
                    const Icon(Icons.gps_fixed, color: AppColors.primary, size: 22),
                    const SizedBox(width: 12),
                    const Text('Dùng vị trí hiện tại', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                    const Spacer(),
                    if (_useGps) const Icon(Icons.check_circle, color: AppColors.primary, size: 22),
                  ]),
                ),
              ),
              const SizedBox(height: 16),
              const Text('hoặc', textAlign: TextAlign.center, style: TextStyle(color: AppColors.textSecondary)),
              const SizedBox(height: 16),
              TextField(
                controller: _searchCtrl,
                decoration: InputDecoration(
                  hintText: 'Tìm quận/khu vực...',
                  prefixIcon: const Icon(Icons.search, size: 20),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.primary, width: 2)),
                ),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView(
                  children: suggestions
                      .where((s) => _searchCtrl.text.isEmpty || s.toLowerCase().contains(_searchCtrl.text.toLowerCase()))
                      .map((s) => GestureDetector(
                          onTap: () => setState(() { _selected = s; _useGps = false; }),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                            margin: const EdgeInsets.only(bottom: 8),
                            decoration: BoxDecoration(
                              color: _selected == s ? AppColors.primary.withValues(alpha: 0.06) : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: _selected == s ? AppColors.primary : const Color(0xFFE2E8F0)),
                            ),
                            child: Row(children: [
                              const Icon(Icons.location_on_outlined, size: 18, color: AppColors.textSecondary),
                              const SizedBox(width: 10),
                              Text(s, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                              const Spacer(),
                              if (_selected == s) const Icon(Icons.check_circle, color: AppColors.primary, size: 18),
                            ]),
                          ),
                        ))
                      .toList(),
                ),
              ),
              AppButton(
                label: 'Hoàn tất thiết lập',
                onPressed: (_selected != null || _useGps) ? () {
                  context.read<AppState>().login();
                  context.go('/home');
                } : null,
                fullWidth: true,
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
