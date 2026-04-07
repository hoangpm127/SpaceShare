import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';

class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});
  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  final _faqs = const [
    ('Làm sao để đặt chỗ?', 'Vào mục Tìm Chỗ, chọn địa điểm phù hợp và nhấn Đặt chỗ. Bạn có thể lọc theo thời gian, tiện ích và giá cả.'),
    ('Ví Space Share là gì?', 'Ví điện tử tích hợp trong ứng dụng để thanh toán nhanh. Bạn có thể nạp tiền qua thẻ ngân hàng hoặc ví điện tử.'),
    ('Tôi có thể đổi chỗ trong phiên không?', 'Có, vào màn hình Phiên đang chạy và nhấn Đổi chỗ. Bạn có thể đổi chỗ tối đa 3 lần mỗi phiên.'),
    ('Làm sao để gia hạn phiên?', 'Trong màn hình Phiên đang chạy, nhấn Gia hạn và chọn số giờ muốn thêm.'),
    ('Chính sách hoàn tiền như thế nào?', 'Hoàn tiền 100% nếu huỷ trước 30 phút. Hoàn 50% nếu huỷ trong vòng 30 phút trước giờ bắt đầu.'),
    ('AI gợi ý hoạt động thế nào?', 'AI phân tích thói quen làm việc và sở thích để đề xuất địa điểm phù hợp nhất cho bạn.'),
  ];
  final Set<int> _expanded = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Trung tâm hỗ trợ'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Padding(padding: EdgeInsets.only(bottom: 12), child: Text('Câu hỏi thường gặp', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text))),
          ..._faqs.asMap().entries.map((e) {
            final expanded = _expanded.contains(e.key);
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFFE2E8F0))),
              child: Column(children: [
                ListTile(
                  title: Text(e.value.$1, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text)),
                  trailing: Icon(expanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded, color: AppColors.textSecondary),
                  onTap: () => setState(() => expanded ? _expanded.remove(e.key) : _expanded.add(e.key)),
                ),
                if (expanded) Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  child: Text(e.value.$2, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.5)),
                ),
              ]),
            );
          }),
        ],
      ),
    );
  }
}
