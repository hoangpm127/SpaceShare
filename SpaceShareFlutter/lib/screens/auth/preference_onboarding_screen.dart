import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_chip.dart';

class PreferenceOnboardingScreen extends StatefulWidget {
  const PreferenceOnboardingScreen({super.key});
  @override
  State<PreferenceOnboardingScreen> createState() => _PreferenceOnboardingScreenState();
}

class _PreferenceOnboardingScreenState extends State<PreferenceOnboardingScreen> {
  final Set<String> _selectedVibes = {};
  final Set<String> _selectedGoals = {};
  final Set<String> _selectedAmenities = {};
  int _step = 0;

  Widget _buildStep({required String title, required String subtitle, required List<String> options, required Set<String> selected}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.text)),
        const SizedBox(height: 8),
        Text(subtitle, style: const TextStyle(fontSize: 15, color: AppColors.textSecondary)),
        const SizedBox(height: 24),
        Wrap(
          spacing: 8, runSpacing: 8,
          children: options.map((o) => AppChip(
            label: o,
            selected: selected.contains(o),
            onTap: () => setState(() {
              if (selected.contains(o)) selected.remove(o);
              else selected.add(o);
            }),
          )).toList(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0,
        leading: _step > 0 ? IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => setState(() => _step--)) : null),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Progress
              LinearProgressIndicator(value: (_step + 1) / 3, backgroundColor: const Color(0xFFE2E8F0),
                valueColor: const AlwaysStoppedAnimation(AppColors.primary)),
              const SizedBox(height: 8),
              Text('${_step + 1} / 3', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              const SizedBox(height: 24),
              Expanded(
                child: SingleChildScrollView(
                  child: [
                    _buildStep(title: 'Không khí bạn thích?', subtitle: 'Chọn những từ mô tả môi trường lý tưởng.', options: vibeOptions, selected: _selectedVibes),
                    _buildStep(title: 'Mục đích chính?', subtitle: 'Bạn thường làm gì khi ra ngoài làm việc?', options: goalOptions, selected: _selectedGoals),
                    _buildStep(title: 'Tiện ích cần thiết?', subtitle: 'Chọn những tiện ích quan trọng với bạn.', options: amenityOptions, selected: _selectedAmenities),
                  ][_step],
                ),
              ),
              const SizedBox(height: 16),
              AppButton(
                label: _step < 2 ? 'Tiếp theo' : 'Hoàn tất',
                onPressed: () {
                  if (_step < 2) setState(() => _step++);
                  else context.go('/home-location-setup');
                },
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
