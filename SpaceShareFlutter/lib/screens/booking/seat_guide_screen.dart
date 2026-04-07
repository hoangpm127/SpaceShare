import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';

class SeatGuideScreen extends StatefulWidget {
  final String locationId;
  final String clusterId;

  const SeatGuideScreen({
    super.key,
    required this.locationId,
    required this.clusterId,
  });

  @override
  State<SeatGuideScreen> createState() => _SeatGuideScreenState();
}

class _SeatGuideScreenState extends State<SeatGuideScreen> {

  Future<void> _openGoogleMaps(double lat, double lng) async {
    final uri = Uri.parse(
      'https://www.google.com/maps/dir/?api=1'
      '&destination=$lat,$lng'
      '&travelmode=d&dir_action=navigate',
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      await launchUrl(
        Uri.parse('https://maps.google.com/?q=$lat,$lng'),
        mode: LaunchMode.externalApplication,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = mockLocations.where((l) => l.locationId == widget.locationId).firstOrNull;
    final cluster = mockClusters.where((c) => c.clusterId == widget.clusterId).firstOrNull;
    final locationName = loc?.name ?? 'Quán café';
    final clusterName  = cluster?.displayName ?? 'Khu vực';

    // Mock floor/zone mapping
    final zoneInfo = _zoneInfo(widget.clusterId);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: AppColors.text),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Hướng dẫn đến chỗ ngồi',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.text),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

          // ── Location header ───────────────────────────────────────────────
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 10, offset: const Offset(0, 2))],
            ),
            child: Row(children: [
              Container(
                width: 48, height: 48,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.local_cafe_outlined,
                    color: AppColors.primary, size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(locationName,
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w800,
                          color: AppColors.text),
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 3),
                  Text(loc?.address ?? '',
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.textSecondary),
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              )),
            ]),
          ),

          const SizedBox(height: 16),

          // ── Booking info row ─────────────────────────────────────────────
          Row(children: [
            Expanded(child: _infoCard(
              icon: Icons.chair_alt_outlined,
              label: 'Khu vực',
              value: clusterName,
              color: AppColors.primary,
            )),
            const SizedBox(width: 12),
            Expanded(child: _infoCard(
              icon: Icons.layers_outlined,
              label: 'Tầng',
              value: zoneInfo.floor,
              color: const Color(0xFF0EA5E9),
            )),
            const SizedBox(width: 12),
            Expanded(child: _infoCard(
              icon: Icons.confirmation_number_outlined,
              label: 'Mã booking',
              value: 'b-now',
              color: const Color(0xFF8B5CF6),
            )),
          ]),

          const SizedBox(height: 20),

          // ── Floor map illustration ────────────────────────────────────────
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 10, offset: const Offset(0, 2))],
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                const Icon(Icons.map_outlined, size: 16, color: AppColors.primary),
                const SizedBox(width: 6),
                Text('Sơ đồ – ${zoneInfo.floor}',
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w700,
                        color: AppColors.text)),
              ]),
              const SizedBox(height: 16),
              _FloorMapWidget(
                zoneName: clusterName,
                zoneKey: zoneInfo.mapKey,
              ),
            ]),
          ),

          const SizedBox(height: 20),

          // ── Step-by-step directions ───────────────────────────────────────
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 10, offset: const Offset(0, 2))],
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Row(children: [
                Icon(Icons.directions_walk, size: 16, color: AppColors.primary),
                SizedBox(width: 6),
                Text('Hướng dẫn đi bộ',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700,
                        color: AppColors.text)),
              ]),
              const SizedBox(height: 14),
              ...zoneInfo.steps.asMap().entries.map((e) =>
                _StepRow(number: e.key + 1, text: e.value)),
            ]),
          ),

          const SizedBox(height: 20),

          // ── Seat detail box ───────────────────────────────────────────────
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withValues(alpha: 0.08),
                  AppColors.primary.withValues(alpha: 0.03),
                ],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.20)),
            ),
            child: Row(children: [
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.event_seat_rounded,
                    color: Colors.white, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(clusterName,
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w800,
                          color: AppColors.text)),
                  const SizedBox(height: 4),
                  Text(
                    '${zoneInfo.floor} · ${zoneInfo.area}',
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.textSecondary),
                  ),
                ],
              )),
              if (cluster != null)
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Text(
                    '${cluster.availableCount}',
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.w900,
                        color: AppColors.primary),
                  ),
                  const Text('chỗ trống',
                      style: TextStyle(fontSize: 10,
                          color: AppColors.textSecondary)),
                ]),
            ]),
          ),

          const SizedBox(height: 28),

          // ── CTA buttons ───────────────────────────────────────────────────
          SizedBox(
            width: double.infinity, height: 56,
            child: ElevatedButton.icon(
              onPressed: () => context.push('/arrival-checkin'),
              icon: const Icon(Icons.qr_code_scanner, size: 22),
              label: const Text('Đã tới chỗ – Check-in',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF16A34A),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
              ),
            ),
          ),

          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity, height: 48,
            child: OutlinedButton.icon(
              onPressed: loc == null
                  ? null
                  : () => _openGoogleMaps(loc.lat, loc.lng),
              icon: const Icon(Icons.directions, size: 18),
              label: const Text('Mở chỉ đường trên Google Maps',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: BorderSide(
                    color: AppColors.primary.withValues(alpha: 0.5)),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ]),
      ),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) =>
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 6, offset: const Offset(0, 2))],
        ),
        child: Column(children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(height: 6),
          Text(label,
              style: const TextStyle(
                  fontSize: 10, color: AppColors.textSecondary)),
          const SizedBox(height: 3),
          Text(value,
              style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w700, color: color),
              textAlign: TextAlign.center,
              maxLines: 2, overflow: TextOverflow.ellipsis),
        ]),
      );

  _ZoneInfo _zoneInfo(String clusterId) {
    switch (clusterId) {
      case 'cl1':
        return _ZoneInfo(
          floor: 'Tầng 1',
          area: 'Khu cửa sổ',
          mapKey: 'window',
          steps: [
            'Vào cửa chính, đi thẳng qua quầy order.',
            'Rẽ phải, nhìn về phía cửa sổ lớn.',
            'Khu vực của bạn nằm dọc theo dãy cửa sổ bên trái.',
          ],
        );
      case 'cl2':
        return _ZoneInfo(
          floor: 'Tầng 1',
          area: 'Pod riêng tư',
          mapKey: 'pod',
          steps: [
            'Vào cửa chính, đi thẳng.',
            'Deep Work Pod nằm ở góc cuối bên phải.',
            'Vách kính cao – dễ nhận biết.',
          ],
        );
      case 'cl5':
        return _ZoneInfo(
          floor: 'Tầng 2',
          area: 'Phòng họp',
          mapKey: 'meeting',
          steps: [
            'Vào cửa chính, lên cầu thang bên trái.',
            'Lên tầng 2, rẽ trái ra cửa hành lang.',
            'Phòng họp Mini là cửa đầu tiên bên phải.',
          ],
        );
      case 'cl9':
      case 'cl10':
        return _ZoneInfo(
          floor: 'Tầng 1',
          area: 'Khu làm việc chính',
          mapKey: 'main',
          steps: [
            'Vào sảnh chính, check-in tại quầy lễ tân.',
            'Đi thẳng qua cổng từ, khu vực mở ở phía trước.',
            'Chỗ của bạn được đánh dấu trên màn hình kiosk.',
          ],
        );
      case 'cl11':
      case 'cl12':
        return _ZoneInfo(
          floor: 'Tầng 3',
          area: 'Open Space',
          mapKey: 'open',
          steps: [
            'Vào cổng chính Dreamplex, trình thẻ QR tại cổng.',
            'Đi thang máy lên tầng 3.',
            'Open Space nằm ngay khi bước ra khỏi thang máy.',
          ],
        );
      default:
        return _ZoneInfo(
          floor: 'Tầng 1',
          area: 'Khu vực chính',
          mapKey: 'default',
          steps: [
            'Vào cửa chính của quán.',
            'Hỏi nhân viên nếu cần hỗ trợ tìm chỗ.',
            'Chỗ ngồi của bạn đã được giữ theo booking.',
          ],
        );
    }
  }
}

// ── Data class ────────────────────────────────────────────────────────────────

class _ZoneInfo {
  final String floor;
  final String area;
  final String mapKey;
  final List<String> steps;
  const _ZoneInfo({
    required this.floor,
    required this.area,
    required this.mapKey,
    required this.steps,
  });
}

// ── Step row widget ───────────────────────────────────────────────────────────

class _StepRow extends StatelessWidget {
  final int number;
  final String text;
  const _StepRow({required this.number, required this.text});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 26, height: 26,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text('$number',
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w800,
                      color: Colors.white)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(text,
                  style: const TextStyle(
                      fontSize: 13, color: AppColors.text, height: 1.45)),
            ),
          ),
        ]),
      );
}

// ── Floor map widget ──────────────────────────────────────────────────────────

class _FloorMapWidget extends StatelessWidget {
  final String zoneName;
  final String zoneKey;
  const _FloorMapWidget({required this.zoneName, required this.zoneKey});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: CustomPaint(
          painter: _FloorPainter(zoneKey: zoneKey),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.90),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '📍 $zoneName',
                  style: const TextStyle(
                      fontSize: 11, color: Colors.white,
                      fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FloorPainter extends CustomPainter {
  final String zoneKey;
  const _FloorPainter({required this.zoneKey});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bgPaint = Paint()..color = const Color(0xFFF8FAFC);
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), bgPaint);

    final wallPaint = Paint()
      ..color = const Color(0xFFCBD5E1)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final roomPaint = Paint()
      ..color = const Color(0xFFE2E8F0)
      ..style = PaintingStyle.fill;

    final highlightPaint = Paint()
      ..color = const Color(0xFF4F46E5).withOpacity(0.20)
      ..style = PaintingStyle.fill;

    final highlightBorder = Paint()
      ..color = const Color(0xFF4F46E5)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Draw entrance
    _drawLabel(canvas, '🚪 Lối vào', Offset(w * 0.08, h * 0.88), 10);

    // Draw walls outline
    canvas.drawRect(
      Rect.fromLTWH(w * 0.05, h * 0.08, w * 0.90, h * 0.75),
      wallPaint,
    );

    // Draw counter area
    canvas.drawRect(
      Rect.fromLTWH(w * 0.05, h * 0.08, w * 0.25, h * 0.20),
      roomPaint,
    );
    _drawLabel(canvas, 'Quầy', Offset(w * 0.10, h * 0.16), 9);

    // Draw zone based on key
    Rect highlightRect;
    String zoneLabel;
    switch (zoneKey) {
      case 'window':
        highlightRect = Rect.fromLTWH(w * 0.55, h * 0.08, w * 0.40, h * 0.55);
        zoneLabel = 'Cửa sổ';
      case 'pod':
        highlightRect = Rect.fromLTWH(w * 0.60, h * 0.55, w * 0.35, h * 0.28);
        zoneLabel = 'Pod';
      case 'meeting':
        highlightRect = Rect.fromLTWH(w * 0.55, h * 0.08, w * 0.40, h * 0.30);
        zoneLabel = 'Phòng họp';
      case 'open':
        highlightRect = Rect.fromLTWH(w * 0.30, h * 0.10, w * 0.65, h * 0.65);
        zoneLabel = 'Open Space';
      default:
        highlightRect = Rect.fromLTWH(w * 0.30, h * 0.28, w * 0.60, h * 0.45);
        zoneLabel = 'Khu vực chính';
    }

    // Draw some generic seats
    final seatPaint = Paint()
      ..color = const Color(0xFFCBD5E1)
      ..style = PaintingStyle.fill;
    for (int row = 0; row < 3; row++) {
      for (int col = 0; col < 5; col++) {
        final rx = w * 0.30 + col * w * 0.12;
        final ry = h * 0.28 + row * h * 0.17;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTWH(rx, ry, w * 0.09, h * 0.11),
              const Radius.circular(3)),
          seatPaint,
        );
      }
    }

    // Highlight selected zone
    canvas.drawRect(highlightRect, highlightPaint);
    canvas.drawRect(highlightRect, highlightBorder);

    // Pin icon area
    final pinX = highlightRect.center.dx;
    final pinY = highlightRect.top + 14;
    _drawPin(canvas, Offset(pinX, pinY));
    _drawLabel(canvas, zoneLabel, Offset(pinX + 12, pinY - 4), 10,
        color: const Color(0xFF4F46E5), bold: true);
  }

  void _drawPin(Canvas canvas, Offset center) {
    final paint = Paint()..color = const Color(0xFF4F46E5);
    canvas.drawCircle(center, 5, paint);
    final whitePaint = Paint()..color = Colors.white;
    canvas.drawCircle(center, 2.5, whitePaint);
  }

  void _drawLabel(Canvas canvas, String text, Offset pos, double fontSize,
      {Color color = const Color(0xFF475569), bool bold = false}) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
            fontSize: fontSize,
            color: color,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w400),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, pos);
  }

  @override
  bool shouldRepaint(_FloorPainter old) => old.zoneKey != zoneKey;
}