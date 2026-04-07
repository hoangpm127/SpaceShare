import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class PromotionsScreen extends StatefulWidget {
  const PromotionsScreen({super.key});
  @override
  State<PromotionsScreen> createState() => _PromotionsScreenState();
}

class _PromotionsScreenState extends State<PromotionsScreen> with SingleTickerProviderStateMixin {
  late TabController _tab;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: NestedScrollView(
        headerSliverBuilder: (_, __) => [
          SliverAppBar(
            backgroundColor: AppColors.surface,
            floating: true,
            snap: true,
            title: const Text('Khuyến Mãi', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.text)),
            actions: [
              IconButton(icon: const Icon(Icons.search, color: AppColors.text), onPressed: () {}),
            ],
            bottom: TabBar(
              controller: _tab,
              labelColor: AppColors.primary,
              unselectedLabelColor: AppColors.textSecondary,
              indicatorColor: AppColors.primary,
              indicatorWeight: 3,
              tabs: const [
                Tab(text: 'Tất cả'),
                Tab(text: 'Đang chạy'),
                Tab(text: 'Sắp hết hạn'),
              ],
            ),
          ),
        ],
        body: TabBarView(
          controller: _tab,
          children: [
            _buildList(_allPromos),
            _buildList(_allPromos.where((p) => p['active'] == true).toList()),
            _buildList(_allPromos.where((p) => p['expiring'] == true).toList()),
          ],
        ),
      ),
    );
  }

  Widget _buildList(List<Map<String, dynamic>> items) {
    if (items.isEmpty) {
      return Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.local_offer_outlined, size: 56, color: AppColors.textTertiary),
          const SizedBox(height: 12),
          const Text('Không có khuyến mãi', style: TextStyle(fontSize: 15, color: AppColors.textSecondary)),
        ]),
      );
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildBanner(),
        const SizedBox(height: 20),
        ...items.map((p) => _buildPromoCard(p)),
      ],
    );
  }

  Widget _buildBanner() => Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      gradient: const LinearGradient(
        colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    child: Row(children: [
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
          child: const Text('🔥 Hot deal', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
        ),
        const SizedBox(height: 8),
        const Text('Giảm 30%\ncho tháng đầu tiên', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800, height: 1.3)),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: AppColors.primary,
            minimumSize: Size.zero,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 0,
          ),
          child: const Text('Dùng ngay', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
        ),
      ])),
      const Icon(Icons.card_giftcard, size: 72, color: Colors.white24),
    ]),
  );

  Widget _buildPromoCard(Map<String, dynamic> p) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: AppColors.border),
    ),
    child: InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        _showPromoDetail(p);
      },
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(children: [
          Container(
            width: 56, height: 56,
            decoration: BoxDecoration(
              color: (p['color'] as Color).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(p['icon'] as IconData, color: p['color'] as Color, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: Text(p['title'] as String, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: AppColors.text))),
              if (p['expiring'] == true)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: AppColors.errorLight, borderRadius: BorderRadius.circular(8)),
                  child: const Text('Sắp hết', style: TextStyle(color: AppColors.error, fontSize: 11, fontWeight: FontWeight.w600)),
                ),
            ]),
            const SizedBox(height: 4),
            Text(p['desc'] as String, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
            const SizedBox(height: 8),
            Row(children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.primary, width: 1.5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(p['code'] as String, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700, fontSize: 13, letterSpacing: 1)),
              ),
              const SizedBox(width: 8),
              Text('HSD: ${p['expire']}', style: const TextStyle(fontSize: 12, color: AppColors.textTertiary)),
            ]),
          ])),
        ]),
      ),
    ),
  );

  void _showPromoDetail(Map<String, dynamic> p) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 20),
          Container(
            width: 72, height: 72,
            decoration: BoxDecoration(color: (p['color'] as Color).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(20)),
            child: Icon(p['icon'] as IconData, color: p['color'] as Color, size: 40),
          ),
          const SizedBox(height: 16),
          Text(p['title'] as String, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.text)),
          const SizedBox(height: 8),
          Text(p['desc'] as String, textAlign: TextAlign.center, style: const TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.5)),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(12)),
            child: Column(children: [
              const Text('Mã khuyến mãi', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              const SizedBox(height: 4),
              Text(p['code'] as String, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.primary, letterSpacing: 3)),
            ]),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
              child: const Text('Sao chép mã', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: Colors.white)),
            ),
          ),
          const SizedBox(height: 8),
        ]),
      ),
    );
  }

  static const _allPromos = [
    {'title': 'Giảm 20% booking đầu tiên', 'desc': 'Áp dụng cho tất cả loại chỗ ngồi', 'code': 'FIRST20', 'expire': '31/03/2026', 'icon': Icons.star_outline, 'color': Color(0xFF4F46E5), 'active': true, 'expiring': false},
    {'title': 'Giờ vàng 9-11h', 'desc': 'Tiết kiệm 15% khi đặt chỗ buổi sáng', 'code': 'MORNING15', 'expire': '15/03/2026', 'icon': Icons.wb_sunny_outlined, 'color': Color(0xFFF59E0B), 'active': true, 'expiring': true},
    {'title': 'Thành viên VIP', 'desc': 'Ưu đãi riêng dành cho thành viên Gold', 'code': 'VIP30', 'expire': '30/04/2026', 'icon': Icons.diamond_outlined, 'color': Color(0xFF10B981), 'active': true, 'expiring': false},
    {'title': 'Mời bạn bè', 'desc': 'Nhận 50K khi giới thiệu thành công', 'code': 'REFER50K', 'expire': '01/06/2026', 'icon': Icons.people_outline, 'color': Color(0xFFEC4899), 'active': true, 'expiring': false},
    {'title': 'Gói tháng tiết kiệm', 'desc': 'Mua gói 30 ngày, tiết kiệm 25%', 'code': 'MONTH25', 'expire': '28/02/2026', 'icon': Icons.calendar_month_outlined, 'color': Color(0xFF6366F1), 'active': false, 'expiring': false},
  ];
}
