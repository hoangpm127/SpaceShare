import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../store/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_chip.dart';
import '../../data/mock_data.dart';

class MapFilterSheet extends StatefulWidget {
  const MapFilterSheet({super.key});
  @override
  State<MapFilterSheet> createState() => _MapFilterSheetState();
}

class _MapFilterSheetState extends State<MapFilterSheet> {
  double _distanceMax = 5.0;
  bool _amenityTabDetailed = false;
  final Set<String> _amenities = {};

  static const _basicAmenities = [
    'Wifi mạnh', 'Ổ điện', 'Yên tĩnh', 'Điều hoà', 'Ánh sáng tốt'
  ];
  @override
  void initState() {
    super.initState();
    // Restore current filter state on open
    final f = context.read<AppState>().filters;
    _distanceMax = f.distanceMax;
    _amenities.addAll(f.amenities);
  }

  @override
  Widget build(BuildContext context) {
    final shownAmenities =
        _amenityTabDetailed ? amenityOptions : _basicAmenities;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
            icon: const Icon(Icons.close), onPressed: () => context.pop()),
        title: const Text('Bộ lọc',
            style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColors.text)),
        actions: [
          TextButton(
            onPressed: () => setState(() {
              _distanceMax = 5.0;
              _amenities.clear();
              _amenityTabDetailed = false;
            }),
            child: const Text('Đặt lại'),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

          // ── Khoảng cách ──────────────────────────────────────────────────
          const Text('Khoảng cách',
              style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text)),
          const SizedBox(height: 8),
          Row(children: [
            const Text('0.5 km',
                style: TextStyle(
                    fontSize: 12, color: AppColors.textSecondary)),
            Expanded(
              child: SliderTheme(
                data: SliderThemeData(
                  activeTrackColor: AppColors.primary,
                  inactiveTrackColor: const Color(0xFFE2E8F0),
                  thumbColor: AppColors.primary,
                  overlayColor: AppColors.primary.withValues(alpha: 0.1),
                  trackHeight: 4,
                ),
                child: Slider(
                  value: _distanceMax,
                  min: 0.5, max: 15.0, divisions: 29,
                  onChanged: (v) => setState(() => _distanceMax = v),
                ),
              ),
            ),
            SizedBox(
              width: 60,
              child: Text('${_distanceMax.toStringAsFixed(1)} km',
                  textAlign: TextAlign.end,
                  style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600)),
            ),
          ]),
          const SizedBox(height: 24),

          // ── Tiện ích ─────────────────────────────────────────────────────
          Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
            const Text('Tiện Ích',
                style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text)),
            const Spacer(),
            _profileBtn('Chọn theo hồ sơ', Icons.person_outline),
            const SizedBox(width: 8),
            _profileBtn('AI gợi ý', Icons.auto_awesome_outlined),
          ]),
          const SizedBox(height: 12),

          // Tổng Quan / Chi Tiết toggle
          Container(
            height: 36,
            decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(10)),
            child: Row(children: [
              Expanded(
                  child: _tabBtn('Tổng Quan', !_amenityTabDetailed,
                      () => setState(() => _amenityTabDetailed = false))),
              Expanded(
                  child: _tabBtn('Chi Tiết', _amenityTabDetailed,
                      () => setState(() => _amenityTabDetailed = true))),
            ]),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: shownAmenities.map((a) => AppChip(
              label: a,
              selected: _amenities.contains(a),
              onTap: () => setState(() {
                if (_amenities.contains(a)) {
                  _amenities.remove(a);
                } else {
                  _amenities.add(a);
                }
              }),
            )).toList(),
          ),
          const SizedBox(height: 32),

          // ── CTA ──────────────────────────────────────────────────────────
          AppButton(
            label: 'Áp dụng bộ lọc',
            onPressed: () {
              context.read<AppState>().updateFilters(FilterState(
                distanceMax: _distanceMax,
                amenities:   _amenities.toList(),
              ));
              context.pop();
            },
            fullWidth: true,
          ),
        ]),
      ),
    );
  }

  Widget _profileBtn(String label, IconData icon) => GestureDetector(
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.4)),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, size: 13, color: AppColors.primary),
            const SizedBox(width: 4),
            Text(label,
                style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600)),
          ]),
        ),
      );

  Widget _tabBtn(
          String label, bool active, VoidCallback onTap) =>
      GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          margin: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            boxShadow: active
                ? [BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 4)]
                : [],
          ),
          alignment: Alignment.center,
          child: Text(label,
              style: TextStyle(
                fontSize: 13,
                fontWeight:
                    active ? FontWeight.w700 : FontWeight.w500,
                color: active
                    ? AppColors.primary
                    : AppColors.textSecondary,
              )),
        ),
      );
}