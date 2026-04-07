import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_header.dart';

class DetailedReviewScreen extends StatefulWidget {
  const DetailedReviewScreen({super.key});
  @override
  State<DetailedReviewScreen> createState() => _DetailedReviewScreenState();
}

class _DetailedReviewScreenState extends State<DetailedReviewScreen> {
  final _commentController = TextEditingController();
  final Map<String, double> _scores = {'Không gian': 4.0, 'Dịch vụ': 4.0, 'Vị trí': 4.0, 'Giá cả': 4.0};
  final List<String> _mediaLabels = [];
  int _mediaCount = 0;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _addMedia(String type) {
    setState(() {
      _mediaCount++;
      _mediaLabels.add(type == 'photo' ? 'Ảnh $_mediaCount' : 'Video $_mediaCount');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Đánh giá chi tiết'),
      body: Column(children: [
        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Điểm chi tiết', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 12),
            ..._scores.keys.map((k) => _buildSlider(k)),
            const SizedBox(height: 20),
            const Text('Nhận xét', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 10),
            TextField(
              controller: _commentController,
              maxLines: 5,
              maxLength: 500,
              decoration: InputDecoration(
                hintText: 'Chia sẻ trải nghiệm của bạn ở đây...',
                hintStyle: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.primary, width: 2)),
              ),
            ),
            const SizedBox(height: 20),
            // Media upload section
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              const Text('Ảnh / Video', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
              Text('${_mediaLabels.length}/9', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
            ]),
            const SizedBox(height: 6),
            const Text('Thêm ảnh/video để đánh giá thuyết phục hơn', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
            const SizedBox(height: 12),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  // Add button
                  if (_mediaLabels.length < 9)
                    GestureDetector(
                      onTap: () => _showMediaPicker(context),
                      child: Container(
                        width: 100, height: 100,
                        margin: const EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.primary.withValues(alpha: 0.4), width: 1.5, style: BorderStyle.solid),
                        ),
                        child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                          Icon(Icons.add_a_photo_outlined, size: 28, color: AppColors.primary),
                          SizedBox(height: 6),
                          Text('Thêm', style: TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.w600)),
                        ]),
                      ),
                    ),
                  // Media thumbnails
                  ..._mediaLabels.asMap().entries.map((e) => Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 100, height: 100,
                        margin: const EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceVariant,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                          Icon(
                            e.value.startsWith('Video') ? Icons.videocam_outlined : Icons.image_outlined,
                            size: 32, color: AppColors.textSecondary,
                          ),
                          const SizedBox(height: 4),
                          Text(e.value, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                        ]),
                      ),
                      Positioned(
                        top: -6, right: 4,
                        child: GestureDetector(
                          onTap: () => setState(() => _mediaLabels.removeAt(e.key)),
                          child: Container(
                            width: 22, height: 22,
                            decoration: BoxDecoration(color: AppColors.error, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
                            child: const Icon(Icons.close, size: 12, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  )),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ]),
        )),
        SafeArea(child: Padding(
          padding: const EdgeInsets.all(16),
          child: AppButton(
            label: 'Lưu đánh giá',
            fullWidth: true,
            onPressed: () => context.pop(),
          ),
        )),
      ]),
    );
  }

  void _showMediaPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 16),
          const Text('Thêm ảnh / video', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          Row(children: [
            Expanded(child: _mediaOption(context, Icons.photo_library_outlined, 'Thư viện ảnh', 'photo')),
            const SizedBox(width: 12),
            Expanded(child: _mediaOption(context, Icons.camera_alt_outlined, 'Chụp ảnh', 'photo')),
            const SizedBox(width: 12),
            Expanded(child: _mediaOption(context, Icons.videocam_outlined, 'Quay video', 'video')),
          ]),
        ]),
      ),
    );
  }

  Widget _mediaOption(BuildContext context, IconData icon, String label, String type) =>
    GestureDetector(
      onTap: () { Navigator.pop(context); _addMedia(type); },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(color: AppColors.surfaceVariant, borderRadius: BorderRadius.circular(14)),
        child: Column(children: [
          Icon(icon, size: 28, color: AppColors.primary),
          const SizedBox(height: 6),
          Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, color: AppColors.text, fontWeight: FontWeight.w500)),
        ]),
      ),
    );

  Widget _buildSlider(String key) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text(key, style: const TextStyle(fontSize: 13, color: AppColors.text, fontWeight: FontWeight.w500)),
          const Spacer(),
          Text(_scores[key]!.toStringAsFixed(1), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.primary)),
        ]),
        SliderTheme(
          data: SliderThemeData(trackHeight: 4, thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8), overlayShape: const RoundSliderOverlayShape(overlayRadius: 16)),
          child: Slider(
            value: _scores[key]!,
            min: 1.0, max: 5.0, divisions: 8,
            activeColor: AppColors.primary,
            inactiveColor: const Color(0xFFE2E8F0),
            onChanged: (v) => setState(() => _scores[key] = v),
          ),
        ),
      ]),
    );
  }
}
