import 'package:flutter/material.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_chip.dart';
import '../../widgets/app_header.dart';

class MyPreferencesScreen extends StatefulWidget {
  const MyPreferencesScreen({super.key});
  @override
  State<MyPreferencesScreen> createState() => _MyPreferencesScreenState();
}

class _MyPreferencesScreenState extends State<MyPreferencesScreen> {
  late Set<String> _vibes;
  late Set<String> _goals;
  late Set<String> _amenities;

  @override
  void initState() {
    super.initState();
    _vibes = mockUser.vibePreferences.toSet();
    _goals = mockUser.workGoals.toSet();
    _amenities = mockUser.amenityNeeds.toSet();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Sở thích của tôi'),
      body: Column(children: [
        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _section('Không khí ưa thích', vibeOptions, _vibes, (v) => setState(() => _vibes.contains(v) ? _vibes.remove(v) : _vibes.add(v))),
            _section('Mục tiêu làm việc', goalOptions, _goals, (v) => setState(() => _goals.contains(v) ? _goals.remove(v) : _goals.add(v))),
            _section('Tiện ích cần thiết', amenityOptions, _amenities, (v) => setState(() => _amenities.contains(v) ? _amenities.remove(v) : _amenities.add(v))),
          ]),
        )),
        SafeArea(child: Padding(
          padding: const EdgeInsets.all(16),
          child: AppButton(label: 'Lưu sở thích', fullWidth: true, onPressed: () => Navigator.pop(context)),
        )),
      ]),
    );
  }

  Widget _section(String title, List<String> options, Set<String> selected, void Function(String) onTap) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
      const SizedBox(height: 10),
      Wrap(spacing: 8, runSpacing: 8, children: options.map((o) => AppChip(label: o, selected: selected.contains(o), onTap: () => onTap(o))).toList()),
      const SizedBox(height: 20),
    ]);
  }
}
