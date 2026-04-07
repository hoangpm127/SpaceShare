import 'package:flutter/material.dart';
import '../../models/models.dart';
import 'package:go_router/go_router.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_chip.dart';
import '../../widgets/rating_bar_widget.dart';

class SeatClusterDetailScreen extends StatefulWidget {
  final String clusterId;
  const SeatClusterDetailScreen({super.key, required this.clusterId});
  @override
  State<SeatClusterDetailScreen> createState() => _SeatClusterDetailScreenState();
}

class _SeatClusterDetailScreenState extends State<SeatClusterDetailScreen> {
  final _pageCtrl = PageController();
  final _scrollCtrl = ScrollController();
  final _bookingKey = GlobalKey();
  int _photoPage = 0;
  DateTime _date = DateTime.now().add(const Duration(days: 1));
  String _startTime = '';
  int _personCount = 1;

  static const _times = [
    '07:00', '08:00', '09:00', '10:00', '11:00', '12:00', '13:00',
    '14:00', '15:00', '16:00', '17:00', '18:00', '19:00', '20:00',
  ];

  static const List<List<Color>> _photoGradients = [
    [Color(0xFF4F46E5), Color(0xFF7C3AED)],
    [Color(0xFF0EA5E9), Color(0xFF0284C7)],
    [Color(0xFF10B981), Color(0xFF047857)],
    [Color(0xFF8B5CF6), Color(0xFF6D28D9)],
    [Color(0xFFF59E0B), Color(0xFFD97706)],
  ];
  static const List<String> _photoLabels = [
    'Tổng quan khu', 'Bàn làm việc', 'View & ánh sáng', 'Không gian chung', 'Lối vào',
  ];
  static const List<IconData> _photoIcons = [
    Icons.chair_alt, Icons.laptop_mac, Icons.wb_sunny, Icons.people_outline, Icons.meeting_room,
  ];

  @override
  void dispose() {
    _pageCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _scrollToBooking() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = _bookingKey.currentContext;
      if (ctx != null) {
        Scrollable.ensureVisible(ctx,
            duration: const Duration(milliseconds: 450),
            curve: Curves.easeInOut,
            alignment: 0.1);
      }
    });
  }

  String _abbrevName(String n) => n.replaceAll('Tầng ', 'T').replaceAll('tầng ', 'T');

  String _sessionsLabel(SeatClusterModel c) {
    final n = 800 + (c.clusterId.hashCode.abs() % 1400);
    return n >= 1000 ? '${(n / 1000).toStringAsFixed(1)}k' : '$n';
  }

  (String, Color, IconData)? _slotStatus() {
    if (_startTime.isEmpty) return null;
    final hour = int.parse(_startTime.split(':')[0]);
    if (hour >= 18) return ('Khung giờ quán có sự kiện', const Color(0xFF8B5CF6), Icons.event);
    if ((hour >= 7 && hour < 9) || (hour >= 12 && hour < 14)) {
      return ('Khung giờ đông đúc', const Color(0xFFEF4444), Icons.people);
    }
    if (hour >= 14) return ('Khung giờ đông vừa', const Color(0xFFF59E0B), Icons.people_outline);
    return ('Còn nhiều chỗ', const Color(0xFF10B981), Icons.check_circle_outline);
  }

  bool get _canBook => _startTime.isNotEmpty;

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context, initialDate: _date,
      firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (d != null) setState(() => _date = d);
  }

  @override
  Widget build(BuildContext context) {
    final cluster = mockClusters.firstWhere(
        (c) => c.clusterId == widget.clusterId, orElse: () => mockClusters[0]);
    final loc = cluster.location ?? mockLocations[0];
    final reviews = mockReviews.where((r) => r.clusterId == widget.clusterId).toList();
    final status = _slotStatus();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(controller: _scrollCtrl, slivers: [

        // ── Swipeable photo gallery ──
        SliverAppBar(
          expandedHeight: 260,
          pinned: true,
          backgroundColor: AppColors.primary,
          flexibleSpace: FlexibleSpaceBar(
            background: Stack(children: [
              PageView.builder(
                controller: _pageCtrl,
                itemCount: 5,
                onPageChanged: (i) => setState(() => _photoPage = i),
                itemBuilder: (_, i) => Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [_photoGradients[i][0], _photoGradients[i][1]],
                      begin: Alignment.topCenter, end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const SizedBox(height: 40),
                    Icon(_photoIcons[i], size: 72, color: Colors.white.withValues(alpha: 0.85)),
                    const SizedBox(height: 10),
                    Text(_photoLabels[i],
                      style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500)),
                  ]),
                ),
              ),
              // Dot indicator
              Positioned(
                bottom: 14, left: 0, right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: _photoPage == i ? 20 : 6, height: 6,
                    decoration: BoxDecoration(
                      color: _photoPage == i
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.40),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  )),
                ),
              ),
              // Count badge
              Positioned(
                bottom: 10, right: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text('${_photoPage + 1}/5',
                    style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
                ),
              ),
            ]),
          ),
          leading: GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              margin: const EdgeInsets.all(8),
              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
              child: const Icon(Icons.arrow_back_ios_new, size: 18, color: AppColors.text),
            ),
          ),
          actions: [
            Container(
              margin: const EdgeInsets.all(8),
              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
              child: IconButton(
                icon: const Icon(Icons.share_outlined, size: 18, color: AppColors.text),
                onPressed: () {},
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
              ),
            ),
          ],
        ),

        // ── Main content ──
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            // ── Title (center, abbreviated) ──
            Center(child: Text(
              _abbrevName(cluster.displayName),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.text),
            )),
            const SizedBox(height: 4),
            Center(child: GestureDetector(
              onTap: () => context.push('/location-detail?locationId=${loc.locationId}'),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.storefront_outlined, size: 14, color: AppColors.primary),
                const SizedBox(width: 4),
                Text(loc.name, style: const TextStyle(fontSize: 13, color: AppColors.primary, fontWeight: FontWeight.w500)),
              ]),
            )),
            const SizedBox(height: 12),

            // ── Stats: rating · reviews · sessions ──
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              _statPill(Icons.star_rounded, '${loc.rating}', const Color(0xFFF59E0B)),
              const SizedBox(width: 8),
              _statPill(Icons.chat_bubble_outline, '${loc.reviewCount} đánh giá', AppColors.primary),
              const SizedBox(width: 8),
              _statPill(Icons.event_seat, '${_sessionsLabel(cluster)} lượt ngồi', const Color(0xFF10B981)),
            ]),
            const SizedBox(height: 20),

            // ── Availability ──
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Row(children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Chỗ trống', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  Text('${cluster.availableCount}/${cluster.capacityTotal}',
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.text)),
                ]),
                const SizedBox(width: 20),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Mức độ trống', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  const SizedBox(height: 6),
                  RatingBarWidget(
                    value: cluster.availableCount.toDouble(),
                    maxValue: cluster.capacityTotal.toDouble(), height: 8),
                ])),
              ]),
            ),
            const SizedBox(height: 20),

            // ── Amenities ──
            const Text('Tiện ích', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8,
              children: cluster.amenityTags.map((t) => AppChip(label: t)).toList()),
            const SizedBox(height: 20),

            // ── Opening hours ──
            const Text('Giờ mở cửa', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 4),
            Text(loc.openHours, style: const TextStyle(fontSize: 14, color: AppColors.textSecondary)),
            const SizedBox(height: 24),

            // ── Inline booking form ──
            Container(
              key: _bookingKey,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  const Icon(Icons.calendar_today, size: 16, color: AppColors.primary),
                  const SizedBox(width: 8),
                  const Text('Đặt chỗ',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
                  const Spacer(),
                  Text('${formatCurrency(cluster.pricePerHour)}/giờ',
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.primary)),
                ]),
                const Divider(height: 24, color: Color(0xFFF1F5F9)),

                // Hint text when form is not yet filled
                if (_startTime.isEmpty) ...[  
                  const Text('Bạn muốn tới quán khi nào?',
                    style: TextStyle(fontSize: 13, color: Color(0xFF8B7DD8), fontStyle: FontStyle.italic)),
                  const SizedBox(height: 14),
                ],

                // Ngày
                _bookLabel('Ngày'),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: _pickDate,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.background, borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Row(children: [
                      const Icon(Icons.date_range, size: 16, color: AppColors.primary),
                      const SizedBox(width: 8),
                      Text('${_date.day}/${_date.month}/${_date.year}',
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.text)),
                      const Spacer(),
                      const Icon(Icons.keyboard_arrow_down, size: 18, color: AppColors.textSecondary),
                    ]),
                  ),
                ),
                const SizedBox(height: 16),

                // Giờ bắt đầu
                _bookLabel('Giờ bắt đầu'),
                const SizedBox(height: 8),
                _timeChips(
                  selected: _startTime,
                  onSelect: (t) => setState(() => _startTime = t),
                ),
                const SizedBox(height: 16),

                // Số người
                _bookLabel('Số người'),
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Row(children: [
                    IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: _personCount > 1 ? () => setState(() => _personCount--) : null,
                      color: _personCount > 1 ? AppColors.primary : const Color(0xFFCBD5E1),
                    ),
                    Expanded(
                      child: Center(child: Text(
                        '$_personCount người',
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.text),
                      )),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: _personCount < 10 ? () => setState(() => _personCount++) : null,
                      color: _personCount < 10 ? AppColors.primary : const Color(0xFFCBD5E1),
                    ),
                  ]),
                ),

                // Slot status
                if (status != null) ...[
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: status.$2.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: status.$2.withValues(alpha: 0.25)),
                    ),
                    child: Row(children: [
                      Icon(status.$3, size: 15, color: status.$2),
                      const SizedBox(width: 6),
                      Text(status.$1,
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: status.$2)),
                      if (_canBook) ...[
                        const Spacer(),
                        Text('$_personCount người · ${formatCurrency(cluster.pricePerHour * _personCount)}',
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
                      ],
                    ]),
                  ),
                ],
              ]),
            ),

            // ── Reviews ──
            if (reviews.isNotEmpty) ...[
              const SizedBox(height: 24),
              const Text('Đánh giá gần đây',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
              const SizedBox(height: 12),
              ...reviews.take(3).map((r) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white, borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                        child: Text((r.userName ?? 'U').substring(0, 1),
                          style: const TextStyle(color: AppColors.primary))),
                      const SizedBox(width: 8),
                      Text(r.userName ?? 'Ẩn danh',
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                      const Spacer(),
                      StarRating(rating: r.avgScore),
                    ]),
                    if (r.comment.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(r.comment, style: const TextStyle(fontSize: 13, height: 1.4)),
                    ],
                  ]),
                ),
              )),
            ],
          ]),
        )),
        const SliverPadding(padding: EdgeInsets.only(bottom: 100)),
      ]),

      // ── Bottom bar ──
      bottomNavigationBar: SafeArea(child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(children: [
          AppButton(
            label: 'Check-in', variant: AppButtonVariant.outline,
            leftIcon: Icons.qr_code_scanner,
            onPressed: () => context.push('/walk-in-qr?clusterId=${cluster.clusterId}'),
          ),
          const SizedBox(width: 10),
          Expanded(child: AppButton(
            label: _canBook ? 'Xác nhận đặt chỗ' : (cluster.status == 'available' ? 'Đặt chỗ' : 'Danh sách chờ'),
            onPressed: cluster.status != 'busy'
                ? () {
                    if (_canBook) {
                      context.push('/booking-review');
                    } else {
                      _scrollToBooking();
                    }
                  }
                : null,
          )),
        ]),
      )),
    );
  }

  Widget _statPill(IconData icon, String label, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(20)),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 13, color: color),
      const SizedBox(width: 4),
      Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: color)),
    ]),
  );

  Widget _bookLabel(String t) => Text(t,
    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text));

  Widget _timeChips({
    required String selected,
    String disabledBefore = '',
    bool allDisabled = false,
    required void Function(String) onSelect,
  }) =>
    SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _times.length,
        itemBuilder: (_, i) {
          final t = _times[i];
          final sel = t == selected;
          final disabled = allDisabled ||
              (disabledBefore.isNotEmpty &&
               _times.indexOf(t) <= _times.indexOf(disabledBefore));
          return GestureDetector(
            onTap: disabled ? null : () => onSelect(t),
            child: Opacity(
              opacity: disabled ? 0.32 : 1.0,
              child: Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: sel ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: sel ? AppColors.primary : const Color(0xFFE2E8F0)),
                ),
                alignment: Alignment.center,
                child: Text(t, style: TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w600,
                  color: sel ? Colors.white : AppColors.text)),
              ),
            ),
          );
        },
      ),
    );
}

