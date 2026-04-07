import 'package:flutter/material.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_header.dart';
import '../../widgets/empty_state_widget.dart';
import '../../widgets/rating_bar_widget.dart';

class MyReviewsScreen extends StatelessWidget {
  const MyReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reviews = mockReviews;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(title: 'Đánh giá của tôi'),
      body: reviews.isEmpty
          ? const EmptyStateWidget(icon: Icons.rate_review_outlined, title: 'Chưa có đánh giá', subtitle: 'Hãy đánh giá sau khi hoàn thành một phiên làm việc')
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: reviews.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final r = reviews[i];
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Expanded(child: Text(r.locationName, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text))),
                      StarRating(rating: r.avgScore),
                    ]),
                    const SizedBox(height: 8),
                    if (r.comment != null) Text(r.comment!, style: const TextStyle(fontSize: 13, color: AppColors.text, height: 1.5)),
                    const SizedBox(height: 8),
                    Text(r.createdAt.toString().substring(0, 10), style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                  ]),
                );
              },
            ),
    );
  }
}
