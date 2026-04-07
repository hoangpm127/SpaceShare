import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Data model
// ─────────────────────────────────────────────────────────────────────────────

class _Cafe {
  final String id;
  final String name;
  final double lat;
  final double lng;
  final int availableSeats;
  final double radiusMeters;
  final int priceLevel; // 1=budget 2=mid 3=premium
  final double distanceKm;

  const _Cafe({
    required this.id,
    required this.name,
    required this.lat,
    required this.lng,
    required this.availableSeats,
    required this.radiusMeters,
    required this.priceLevel,
    required this.distanceKm,
  });
}

// ─────────────────────────────────────────────────────────────────────────────
// Mock data  –  8 cafes around Hà Nội
// ─────────────────────────────────────────────────────────────────────────────

const List<_Cafe> _mockCafes = [
  _Cafe(id: 'c1', name: 'The Coffee House',       lat: 21.0078, lng: 105.8120, availableSeats: 14, radiusMeters: 220, priceLevel: 2, distanceKm: 0.5),
  _Cafe(id: 'c2', name: 'Cộng Cà Phê',            lat: 21.0245, lng: 105.8412, availableSeats: 6,  radiusMeters: 160, priceLevel: 2, distanceKm: 1.8),
  _Cafe(id: 'c3', name: 'Highlands Coffee',        lat: 21.0268, lng: 105.8336, availableSeats: 2,  radiusMeters: 280, priceLevel: 3, distanceKm: 2.1),
  _Cafe(id: 'c4', name: 'Trung Nguyên Legend',     lat: 21.0298, lng: 105.8518, availableSeats: 11, radiusMeters: 190, priceLevel: 1, distanceKm: 2.5),
  _Cafe(id: 'c5', name: 'Starbucks',               lat: 21.0221, lng: 105.8523, availableSeats: 5,  radiusMeters: 240, priceLevel: 3, distanceKm: 2.2),
  _Cafe(id: 'c6', name: 'Phúc Long Coffee',        lat: 20.9980, lng: 105.8380, availableSeats: 3,  radiusMeters: 130, priceLevel: 2, distanceKm: 3.4),
  _Cafe(id: 'c7', name: 'Book Coffee',             lat: 21.0208, lng: 105.8490, availableSeats: 16, radiusMeters: 110, priceLevel: 1, distanceKm: 1.9),
  _Cafe(id: 'c8', name: 'L\'Usage Cafe',           lat: 21.0178, lng: 105.8460, availableSeats: 8,  radiusMeters: 150, priceLevel: 3, distanceKm: 1.5),
];

// ─────────────────────────────────────────────────────────────────────────────
// Helpers
// ─────────────────────────────────────────────────────────────────────────────

Color _seatColor(int seats) {
  if (seats >= 10) return const Color(0xFF16A34A);
  if (seats >= 4)  return const Color(0xFFEA580C);
  return const Color(0xFFDC2626);
}

String _priceLabel(int level) {
  if (level == 1) return '₫';
  if (level == 2) return '₫₫';
  return '₫₫₫';
}

// ─────────────────────────────────────────────────────────────────────────────
// CafeSeatMarker  –  animated marker with radar pulse
// ─────────────────────────────────────────────────────────────────────────────

class CafeSeatMarker extends StatefulWidget {
  final _Cafe cafe;
  final bool active;     // whether this cafe passed the filter
  final int radarTrigger; // increment to re-trigger radar animation

  const CafeSeatMarker({
    required Key key,
    required this.cafe,
    required this.active,
    required this.radarTrigger,
  }) : super(key: key);

  @override
  State<CafeSeatMarker> createState() => _CafeSeatMarkerState();
}

class _CafeSeatMarkerState extends State<CafeSeatMarker>
    with SingleTickerProviderStateMixin {

  late AnimationController _ctrl;

  // Wave 1 – leads
  late Animation<double> _scale1;
  late Animation<double> _fade1;

  // Wave 2 – follows with delay
  late Animation<double> _scale2;
  late Animation<double> _fade2;

  int _lastTrigger = 0;

  @override
  void initState() {
    super.initState();

    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

    final curve1 = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.0, 0.75, curve: Curves.easeOut),
    );
    final curve2 = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.22, 1.0, curve: Curves.easeOut),
    );

    _scale1 = Tween<double>(begin: 1.0, end: 3.2).animate(curve1);
    _fade1  = Tween<double>(begin: 0.55, end: 0.0).animate(curve1);
    _scale2 = Tween<double>(begin: 1.0, end: 3.2).animate(curve2);
    _fade2  = Tween<double>(begin: 0.45, end: 0.0).animate(curve2);

    _lastTrigger = widget.radarTrigger;
    if (widget.active && widget.radarTrigger > 0) {
      _ctrl.forward(from: 0);
    }
  }

  @override
  void didUpdateWidget(CafeSeatMarker old) {
    super.didUpdateWidget(old);
    if (widget.radarTrigger != _lastTrigger && widget.active) {
      _lastTrigger = widget.radarTrigger;
      _ctrl.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color  = _seatColor(widget.cafe.availableSeats);
    final dimmed = !widget.active;

    return AnimatedOpacity(
      opacity:  dimmed ? 0.30 : 1.0,
      duration: const Duration(milliseconds: 350),
      child: SizedBox(
        width: 110,
        height: 110,
        child: Stack(
          alignment: Alignment.center,
          children: [

            // ── Radar wave 1 ──────────────────────────────────────────────
            AnimatedBuilder(
              animation: _ctrl,
              builder: (_, __) => Opacity(
                opacity: _fade1.value,
                child: Transform.scale(
                  scale: _scale1.value,
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: color.withValues(alpha: 0.28),
                    ),
                  ),
                ),
              ),
            ),

            // ── Radar wave 2 ──────────────────────────────────────────────
            AnimatedBuilder(
              animation: _ctrl,
              builder: (_, __) => Opacity(
                opacity: _fade2.value,
                child: Transform.scale(
                  scale: _scale2.value,
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: color.withValues(alpha: 0.18),
                    ),
                  ),
                ),
              ),
            ),

            // ── Main circle marker ────────────────────────────────────────
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2.5),
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: 0.45),
                    blurRadius: 10,
                    spreadRadius: 2,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${widget.cafe.availableSeats}',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      height: 1.0,
                    ),
                  ),
                  const Text(
                    'ghế',
                    style: TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// MapScreen
// ─────────────────────────────────────────────────────────────────────────────

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {

  // User location (starts as mock; tries real GPS in initState)
  LatLng _userLocation = const LatLng(21.015, 105.845);
  bool _gotRealGps = false;

  // Map controller
  final _mapCtrl = MapController();

  // Filter values
  double _filterRadius = 10.0;  // km
  int    _filterMinSeats = 1;
  int    _filterPrice = 0;       // 0 = all

  // null = no filter applied yet (show all active)
  Set<String>? _filteredIds;

  // Increment to re-trigger radar
  int _radarTrigger = 0;

  static const LatLng _defaultCenter = LatLng(21.015, 105.845);

  // ── LifeCycle ────────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _tryGetLocation();
  }

  Future<void> _tryGetLocation() async {
    try {
      final perm = await Geolocator.requestPermission();
      if (perm == LocationPermission.denied ||
          perm == LocationPermission.deniedForever) return;
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
      );
      if (!mounted) return;
      setState(() {
        _userLocation = LatLng(pos.latitude, pos.longitude);
        _gotRealGps = true;
      });
    } catch (_) {
      // Fall back to mock location – no action needed
    }
  }

  // ── Filter Logic ─────────────────────────────────────────────────────────────

  bool _isActive(_Cafe c) {
    if (_filteredIds == null) return true;
    return _filteredIds!.contains(c.id);
  }

  void _applyFilter() {
    final matched = _mockCafes.where((c) {
      if (c.distanceKm > _filterRadius) return false;
      if (c.availableSeats < _filterMinSeats) return false;
      if (_filterPrice != 0 && c.priceLevel != _filterPrice) return false;
      return true;
    }).map((c) => c.id).toSet();

    setState(() {
      _filteredIds   = matched;
      _radarTrigger += 1;
    });
  }

  void _resetFilter() {
    setState(() {
      _filterRadius   = 10.0;
      _filterMinSeats = 1;
      _filterPrice    = 0;
      _filteredIds    = null;
    });
  }

  // ── Filter Bottom Sheet ───────────────────────────────────────────────────────

  void _openFilterSheet() {
    double tmpRadius   = _filterRadius;
    int    tmpSeats    = _filterMinSeats;
    int    tmpPrice    = _filterPrice;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {

          // ── helper builders ──────────────────────────────────────────────
          Widget chipRow<T>(
            List<T> values,
            T selected,
            String Function(T) label,
            void Function(T) onSelect,
          ) =>
            Row(children: values.map((v) {
              final sel = v == selected;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () => setSheet(() => onSelect(v)),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 22, vertical: 10),
                    decoration: BoxDecoration(
                      color: sel
                          ? const Color(0xFF4F46E5)
                          : const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      label(v),
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: sel
                            ? Colors.white
                            : const Color(0xFF475569),
                      ),
                    ),
                  ),
                ),
              );
            }).toList());

          // ── sheet body ───────────────────────────────────────────────────
          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Handle
                Center(
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 12),
                    width: 40, height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE2E8F0),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),

                // Title
                const Text('Bộ lọc',
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w800)),
                const SizedBox(height: 20),

                // Radius
                Row(children: [
                  const Text('Bán kính',
                      style: TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 14)),
                  const Spacer(),
                  Text('${tmpRadius.round()} km',
                      style: const TextStyle(
                          color: Color(0xFF4F46E5),
                          fontWeight: FontWeight.w700,
                          fontSize: 14)),
                ]),
                SliderTheme(
                  data: SliderTheme.of(ctx).copyWith(
                    activeTrackColor: const Color(0xFF4F46E5),
                    thumbColor: const Color(0xFF4F46E5),
                    inactiveTrackColor: const Color(0xFFE2E8F0),
                    overlayColor:
                        const Color(0xFF4F46E5).withValues(alpha: 0.12),
                  ),
                  child: Slider(
                    value: tmpRadius,
                    min: 1, max: 10, divisions: 9,
                    onChanged: (v) => setSheet(() => tmpRadius = v),
                  ),
                ),
                const SizedBox(height: 8),

                // Min seats
                const Text('Số ghế trống tối thiểu',
                    style: TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 14)),
                const SizedBox(height: 10),
                chipRow<int>(
                  [1, 4, 10],
                  tmpSeats,
                  (v) => '≥ $v ghế',
                  (v) => tmpSeats = v,
                ),
                const SizedBox(height: 16),

                // Price
                const Text('Mức giá',
                    style: TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 14)),
                const SizedBox(height: 10),
                chipRow<int>(
                  [0, 1, 2, 3],
                  tmpPrice,
                  (v) => v == 0 ? 'Tất cả' : _priceLabel(v),
                  (v) => tmpPrice = v,
                ),
                const SizedBox(height: 28),

                // Action buttons
                Row(children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(ctx);
                        _resetFilter();
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        side: const BorderSide(color: Color(0xFFCBD5E1)),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                        foregroundColor: const Color(0xFF475569),
                      ),
                      child: const Text('Đặt lại',
                          style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _filterRadius   = tmpRadius;
                          _filterMinSeats = tmpSeats;
                          _filterPrice    = tmpPrice;
                        });
                        Navigator.pop(ctx);
                        _applyFilter();
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        backgroundColor: const Color(0xFF4F46E5),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                      child: const Text('Áp dụng',
                          style: TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 15)),
                    ),
                  ),
                ]),

              ],
            ),
          );
        },
      ),
    );
  }

  // ── Build ─────────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    // Circle layer: radius ring for each cafe
    final circles = _mockCafes.map((c) {
      final active = _isActive(c);
      final color  = _seatColor(c.availableSeats);
      return CircleMarker(
        point: LatLng(c.lat, c.lng),
        radius: c.radiusMeters,
        useRadiusInMeter: true,
        color: active
            ? color.withValues(alpha: 0.08)
            : const Color(0xFFCBD5E1).withValues(alpha: 0.07),
        borderColor: active
            ? color.withValues(alpha: 0.30)
            : const Color(0xFFCBD5E1).withValues(alpha: 0.15),
        borderStrokeWidth: 1.5,
      );
    }).toList();

    // Marker layer: animated seat markers
    final markers = [
      // User location dot
      Marker(
        point: _userLocation,
        width: 28,
        height: 28,
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withValues(alpha: 0.20),
                  blurRadius: 6,
                  offset: const Offset(0, 2))
            ],
          ),
          padding: const EdgeInsets.all(4),
          child: Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF4F46E5),
            ),
          ),
        ),
      ),

      // Cafe markers
      ..._mockCafes.map((c) => Marker(
        point: LatLng(c.lat, c.lng),
        width: 110,
        height: 110,
        child: CafeSeatMarker(
          key: ValueKey(c.id),
          cafe: c,
          active: _isActive(c),
          radarTrigger: _radarTrigger,
        ),
      )),
    ];

    final activeCount = _filteredIds?.length ?? _mockCafes.length;

    return Scaffold(
      body: Stack(
        children: [

          // ── Full-screen map ────────────────────────────────────────────────
          FlutterMap(
            mapController: _mapCtrl,
            options: MapOptions(
              initialCenter: _defaultCenter,
              initialZoom: 13.5,
              maxZoom: 18,
              minZoom: 10,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.spaceshare.app',
                maxZoom: 19,
              ),
              CircleLayer(circles: circles),
              MarkerLayer(markers: markers),
            ],
          ),

          // ── Top header bar ────────────────────────────────────────────────
          Positioned(
            top: 0, left: 0, right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Row(
                  children: [
                    // Back / menu button
                    Container(
                      width: 44, height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.10),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new,
                            size: 18, color: Color(0xFF1E293B)),
                        onPressed: () => Navigator.of(context).maybePop(),
                      ),
                    ),
                    const SizedBox(width: 10),

                    // Search / title box
                    Expanded(
                      child: Container(
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.10),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            const SizedBox(width: 14),
                            const Icon(Icons.search,
                                size: 19, color: Color(0xFF94A3B8)),
                            const SizedBox(width: 8),
                            Text(
                              'Tìm chỗ ngồi gần đây',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[450],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),

                    // Filter button
                    GestureDetector(
                      onTap: _openFilterSheet,
                      child: Container(
                        width: 44, height: 44,
                        decoration: BoxDecoration(
                          color: _filteredIds != null
                              ? const Color(0xFF4F46E5)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.10),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.tune_rounded,
                          size: 20,
                          color: _filteredIds != null
                              ? Colors.white
                              : const Color(0xFF475569),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Active filter pill ─────────────────────────────────────────────
          if (_filteredIds != null)
            Positioned(
              top: 100,
              left: 0,
              right: 0,
              child: SafeArea(
                child: Center(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                    decoration: BoxDecoration(
                      color: const Color(0xFF4F46E5),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                            color: const Color(0xFF4F46E5)
                                .withValues(alpha: 0.30),
                            blurRadius: 10,
                            offset: const Offset(0, 3))
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.radar_rounded,
                            size: 15, color: Colors.white),
                        const SizedBox(width: 6),
                        Text(
                          '$activeCount quán phù hợp',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: _resetFilter,
                          child: const Icon(Icons.close_rounded,
                              size: 15, color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

          // ── GPS status badge (shows only if using mock) ───────────────────
          if (!_gotRealGps)
            Positioned(
              right: 16,
              bottom: 98,
              child: GestureDetector(
                onTap: _tryGetLocation,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.10),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      )
                    ],
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.location_searching_rounded,
                        size: 14, color: Color(0xFF94A3B8)),
                    const SizedBox(width: 5),
                    const Text('Vị trí mẫu',
                        style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF94A3B8),
                            fontWeight: FontWeight.w600)),
                  ]),
                ),
              ),
            ),

          // ── Legend card ────────────────────────────────────────────────────
          Positioned(
            left: 16, right: 16, bottom: 28,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.10),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _legendItem(const Color(0xFF16A34A), '≥ 10', 'Nhiều chỗ'),
                  Container(width: 1, height: 28, color: const Color(0xFFE2E8F0)),
                  _legendItem(const Color(0xFFEA580C), '4 – 9', 'Sắp đầy'),
                  Container(width: 1, height: 28, color: const Color(0xFFE2E8F0)),
                  _legendItem(const Color(0xFFDC2626), '≤ 3', 'Gần hết'),
                ],
              ),
            ),
          ),

        ],
      ),
    );
  }

  Widget _legendItem(Color color, String count, String label) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 14,
        height: 14,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
                color: color.withValues(alpha: 0.35),
                blurRadius: 4,
                spreadRadius: 1)
          ],
        ),
      ),
      const SizedBox(width: 7),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(count,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: color,
                  height: 1.0)),
          Text(label,
              style: const TextStyle(
                  fontSize: 10,
                  color: Color(0xFF94A3B8),
                  height: 1.2)),
        ],
      ),
    ],
  );
}