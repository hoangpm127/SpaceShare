import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_header.dart';

class ReportIssueScreen extends StatefulWidget {
  const ReportIssueScreen({super.key});
  @override
  State<ReportIssueScreen> createState() => _ReportIssueScreenState();
}

class _ReportIssueScreenState extends State<ReportIssueScreen> {
  final _categories = ['Lỗi ứng dụng', 'Vấn đề thanh toán', 'Địa điểm không đúng', 'Hành vi không phù hợp', 'Khác'];
  String? _selectedCategory;
  final _descCtrl = TextEditingController();
  bool _submitted = false;

  @override
  void dispose() {
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_submitted) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: const AppHeader(title: 'Báo cáo sự cố'),
        body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Icon(Icons.check_circle_rounded, size: 64, color: AppColors.success),
          const SizedBox(height: 16),
          const Text('Cảm ơn bạn!', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.text)),
          const SizedBox(height: 8),
          const Text('Báo cáo của bạn đã được gửi.\nChúng tôi sẽ xem xét trong vòng 24h.', textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
          const SizedBox(height: 24),
          AppButton(label: 'Trở về', onPressed: () => context.pop()),
        ])),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Báo cáo sự cố'),
      body: Column(children: [
        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Danh mục', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, children: _categories.map((c) {
              final sel = _selectedCategory == c;
              return GestureDetector(
                onTap: () => setState(() => _selectedCategory = c),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: sel ? AppColors.primary : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: sel ? AppColors.primary : const Color(0xFFE2E8F0)),
                  ),
                  child: Text(c, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: sel ? Colors.white : AppColors.text)),
                ),
              );
            }).toList()),
            const SizedBox(height: 20),
            const Text('Mô tả chi tiết', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 10),
            TextField(
              controller: _descCtrl,
              maxLines: 6,
              decoration: InputDecoration(
                hintText: 'Mô tả vấn đề bạn gặp phải...',
                hintStyle: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                filled: true, fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.primary, width: 2)),
              ),
            ),
          ]),
        )),
        SafeArea(child: Padding(
          padding: const EdgeInsets.all(16),
          child: AppButton(
            label: 'Gửi báo cáo',
            fullWidth: true,
            onPressed: _selectedCategory != null && _descCtrl.text.isNotEmpty ? () => setState(() => _submitted = true) : null,
          ),
        )),
      ]),
    );
  }
}
