import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});
  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> with SingleTickerProviderStateMixin {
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
            title: const Text('Sự Kiện', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.text)),
            actions: [
              IconButton(icon: const Icon(Icons.tune, color: AppColors.text), onPressed: () {}),
            ],
            bottom: TabBar(
              controller: _tab,
              labelColor: AppColors.primary,
              unselectedLabelColor: AppColors.textSecondary,
              indicatorColor: AppColors.primary,
              indicatorWeight: 3,
              tabs: const [
                Tab(text: 'Sắp diễn ra'),
                Tab(text: 'Đang diễn ra'),
                Tab(text: 'Của tôi'),
              ],
            ),
          ),
        ],
        body: TabBarView(
          controller: _tab,
          children: [
            _buildEventList(_upcoming),
            _buildEventList(_ongoing),
            _buildMyEvents(),
          ],
        ),
      ),
    );
  }

  Widget _buildEventList(List<Map<String, dynamic>> events) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: events.map((e) => _buildEventCard(e)).toList(),
    );
  }

  Widget _buildEventCard(Map<String, dynamic> e) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => _showEventDetail(e),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Cover
          Container(
            height: 140,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              gradient: LinearGradient(
                colors: [e['color1'] as Color, e['color2'] as Color],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Stack(children: [
              Center(child: Icon(e['icon'] as IconData, size: 64, color: Colors.white.withValues(alpha: 0.3))),
              Positioned(top: 12, left: 12, child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.35), borderRadius: BorderRadius.circular(20)),
                child: Text(e['tag'] as String, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
              )),
              if (e['free'] == true)
                Positioned(top: 12, right: 12, child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(color: AppColors.success, borderRadius: BorderRadius.circular(20)),
                  child: const Text('FREE', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
                )),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(e['title'] as String, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.text)),
              const SizedBox(height: 8),
              Row(children: [
                const Icon(Icons.calendar_today_outlined, size: 14, color: AppColors.textSecondary),
                const SizedBox(width: 5),
                Text(e['date'] as String, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                const SizedBox(width: 14),
                const Icon(Icons.access_time, size: 14, color: AppColors.textSecondary),
                const SizedBox(width: 5),
                Text(e['time'] as String, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
              ]),
              const SizedBox(height: 6),
              Row(children: [
                const Icon(Icons.location_on_outlined, size: 14, color: AppColors.textSecondary),
                const SizedBox(width: 5),
                Text(e['location'] as String, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
              ]),
              const SizedBox(height: 12),
              Row(children: [
                // Avatars
                SizedBox(
                  width: 60,
                  height: 24,
                  child: Stack(children: List.generate(3, (i) => Positioned(
                    left: i * 16.0,
                    child: Container(
                      width: 24, height: 24,
                      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2), color: Colors.primaries[i * 3]),
                    ),
                  ))),
                ),
                const SizedBox(width: 4),
                Text('+${e['attendees']} tham gia', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                const Spacer(),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    minimumSize: Size.zero,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    elevation: 0,
                  ),
                  child: const Text('Đăng ký', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
                ),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _buildMyEvents() => Center(
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      Container(
        width: 80, height: 80,
        decoration: BoxDecoration(color: AppColors.primaryLight, shape: BoxShape.circle),
        child: const Icon(Icons.event_note_outlined, size: 40, color: AppColors.primary),
      ),
      const SizedBox(height: 16),
      const Text('Chưa đăng ký sự kiện nào', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.text)),
      const SizedBox(height: 8),
      const Text('Khám phá các sự kiện thú vị\nvà đăng ký tham gia ngay!', textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.5)),
      const SizedBox(height: 20),
      ElevatedButton(
        onPressed: () => _tab.animateTo(0),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 0,
        ),
        child: const Text('Khám phá sự kiện', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
      ),
    ]),
  );

  void _showEventDetail(Map<String, dynamic> e) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.75,
        minChildSize: 0.5,
        maxChildSize: 0.92,
        builder: (_, scroll) => ListView(controller: scroll, children: [
          Container(
            height: 180,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              gradient: LinearGradient(
                colors: [e['color1'] as Color, e['color2'] as Color],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              ),
            ),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(2))),
              const SizedBox(height: 16),
              Icon(e['icon'] as IconData, size: 60, color: Colors.white),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(e['title'] as String, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.text)),
              const SizedBox(height: 16),
              _infoRow(Icons.calendar_today_outlined, e['date'] as String),
              const SizedBox(height: 8),
              _infoRow(Icons.access_time, '${e['time']}'),
              const SizedBox(height: 8),
              _infoRow(Icons.location_on_outlined, e['location'] as String),
              const SizedBox(height: 8),
              _infoRow(Icons.people_outline, '${e['attendees']} người đăng ký'),
              const SizedBox(height: 20),
              const Text('Mô tả', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.text)),
              const SizedBox(height: 8),
              Text(e['desc'] as String, style: const TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.6)),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    elevation: 0,
                  ),
                  child: const Text('Đăng ký tham gia', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                ),
              ),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) => Row(children: [
    Icon(icon, size: 16, color: AppColors.textSecondary),
    const SizedBox(width: 8),
    Text(text, style: const TextStyle(fontSize: 14, color: AppColors.textSecondary)),
  ]);

  static const _upcoming = [
    {
      'title': 'Workshop: Làm việc hiệu quả với Notion',
      'date': 'Thứ 7, 14/03/2026', 'time': '9:00 - 11:30',
      'location': 'SpaceShare Q1 – Phòng A3',
      'tag': 'Workshop', 'attendees': 24, 'free': true,
      'color1': Color(0xFF4F46E5), 'color2': Color(0xFF7C3AED),
      'icon': Icons.workspace_premium_outlined,
      'desc': 'Cùng nhau khám phá cách tổ chức công việc, ghi chú và quản lý dự án với Notion. Phù hợp cả người mới bắt đầu và người đã có kinh nghiệm.'
    },
    {
      'title': 'Networking: Gặp gỡ Freelancers Sài Gòn',
      'date': 'Chủ nhật, 15/03/2026', 'time': '14:00 - 17:00',
      'location': 'SpaceShare Q3 – Khu Lounge',
      'tag': 'Networking', 'attendees': 58, 'free': false,
      'color1': Color(0xFFF59E0B), 'color2': Color(0xFFEF4444),
      'icon': Icons.people_outline,
      'desc': 'Buổi gặp gỡ định kỳ dành cho freelancers, remote workers và entrepreneurs tại Sài Gòn. Mở rộng mạng lưới quan hệ, chia sẻ kinh nghiệm và tìm kiếm cơ hội hợp tác.'
    },
    {
      'title': 'Talk: Xây dựng sản phẩm từ 0 đến 1',
      'date': 'Thứ 4, 18/03/2026', 'time': '19:00 - 21:00',
      'location': 'Online + SpaceShare Q7',
      'tag': 'Startup Talk', 'attendees': 113, 'free': true,
      'color1': Color(0xFF10B981), 'color2': Color(0xFF0891B2),
      'icon': Icons.rocket_launch_outlined,
      'desc': 'Diễn giả là các founders có kinh nghiệm thực chiến, chia sẻ về hành trình từ ý tưởng đến sản phẩm MVP và những bài học đắt giá trên con đường khởi nghiệp.'
    },
  ];

  static const _ongoing = [
    {
      'title': 'Tháng thách thức: 30 ngày coding',
      'date': '01/03 - 31/03/2026', 'time': 'Cả ngày',
      'location': 'Tất cả chi nhánh SpaceShare',
      'tag': 'Challenge', 'attendees': 342, 'free': true,
      'color1': Color(0xFF6366F1), 'color2': Color(0xFFEC4899),
      'icon': Icons.code_outlined,
      'desc': 'Thử thách viết code mỗi ngày trong 30 ngày. Check-in tại bất kỳ chi nhánh SpaceShare nào để ghi nhận streak và nhận phần thưởng đặc biệt.'
    },
  ];
}
