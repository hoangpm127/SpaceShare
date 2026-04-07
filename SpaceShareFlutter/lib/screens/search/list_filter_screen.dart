import 'package:flutter/material.dart';
import '../../models/models.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../data/mock_data.dart';
import '../../store/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_chip.dart';
import '../../widgets/app_header.dart';

class ListFilterScreen extends StatefulWidget {
  const ListFilterScreen({super.key});
  @override
  State<ListFilterScreen> createState() => _ListFilterScreenState();
}

class _ListFilterScreenState extends State<ListFilterScreen> {
  double _priceMax = 100000;
  String? _vibe;
  final Set<String> _amenities = {};
  int _capacity = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppHeader(
        title: 'Bộ lọc danh sách',
        rightAction: TextButton(onPressed: () {
          setState(() { _priceMax = 100000; _vibe = null; _amenities.clear(); _capacity = 1; });
        }, child: const Text('Đặt lại')),
      ),
      body: Column(children: [
        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _sectionTitle('Số người tối thiểu'),
            const SizedBox(height: 8),
            Row(children: [1, 2, 4, 6, 10].map((n) => GestureDetector(
              onTap: () => setState(() => _capacity = n),
              child: Container(
                margin: const EdgeInsets.only(right: 8),
                width: 44, height: 44,
                decoration: BoxDecoration(
                  color: _capacity == n ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _capacity == n ? AppColors.primary : const Color(0xFFE2E8F0)),
                ),
                child: Center(child: Text('$n', style: TextStyle(fontWeight: FontWeight.w600,
                  color: _capacity == n ? Colors.white : AppColors.text))),
              ),
            )).toList()),
            const SizedBox(height: 24),
            _sectionTitle('Giá tối đa / giờ'),
            const SizedBox(height: 4),
            Row(children: [
              const Text('0₫', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              Expanded(child: Slider(value: _priceMax, min: 0, max: 200000, divisions: 20,
                activeColor: AppColors.primary, onChanged: (v) => setState(() => _priceMax = v))),
              Text(formatCurrency(_priceMax), style: const TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.w600)),
            ]),
            const SizedBox(height: 20),
            _sectionTitle('Không khí'),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, children: vibeOptions.map((v) => AppChip(
              label: v, selected: _vibe == v, onTap: () => setState(() => _vibe = _vibe == v ? null : v),
            )).toList()),
            const SizedBox(height: 20),
            _sectionTitle('Tiện ích'),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, children: amenityOptions.map((a) => AppChip(
              label: a, selected: _amenities.contains(a),
              onTap: () => setState(() { if (_amenities.contains(a)) _amenities.remove(a); else _amenities.add(a); }),
            )).toList()),
          ]),
        )),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: AppButton(
            label: 'Áp dụng',
            onPressed: () {
              context.read<AppState>().updateFilters(FilterState(priceMax: _priceMax, vibe: _vibe, amenities: _amenities.toList(), capacityMin: _capacity));
              context.pop();
            },
            fullWidth: true,
          ),
        ),
      ]),
    );
  }

  Widget _sectionTitle(String t) => Text(t, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text));
}
