import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/mock_data.dart';
import '../../models/models.dart';
import '../../store/app_state.dart';
import '../../theme/app_theme.dart';

// Marker colour: unified indigo (primary) for all states
const _kMarkerColor = Color(0xFF4F46E5);

// ─────────────────────────────────────────────────────────────────────────────
// _SeatPillMarker  –  animated pill showing available seats + radar effect
// ─────────────────────────────────────────────────────────────────────────────

class _SeatPillMarker extends StatefulWidget {
  final int availableSeats;
  final bool selected;
  final bool active;   // passes the current filter; false = dimmed
  final int radarTrigger;
  final VoidCallback onTap;

  const _SeatPillMarker({
    required Key key,
    required this.availableSeats,
    required this.selected,
    required this.active,
    required this.radarTrigger,
    required this.onTap,
  }) : super(key: key);

  @override
  State<_SeatPillMarker> createState() => _SeatPillMarkerState();
}

class _SeatPillMarkerState extends State<_SeatPillMarker>
    with SingleTickerProviderStateMixin {

  late AnimationController _ctrl;
  late Animation<double> _scale1, _fade1, _scale2, _fade2;
  int _lastTrigger = 0;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _build();
    _lastTrigger = widget.radarTrigger;
    if (widget.active && widget.radarTrigger > 0) _ctrl.forward(from: 0);
  }

  void _build() {
    final c1 = CurvedAnimation(parent: _ctrl,
        curve: const Interval(0.0, 0.75, curve: Curves.easeOut));
    final c2 = CurvedAnimation(parent: _ctrl,
        curve: const Interval(0.20, 1.0, curve: Curves.easeOut));
    _scale1 = Tween<double>(begin: 1.0, end: 3.0).animate(c1);
    _fade1  = Tween<double>(begin: 0.55, end: 0.0).animate(c1);
    _scale2 = Tween<double>(begin: 1.0, end: 3.0).animate(c2);
    _fade2  = Tween<double>(begin: 0.40, end: 0.0).animate(c2);
  }

  @override
  void didUpdateWidget(_SeatPillMarker old) {
    super.didUpdateWidget(old);
    if (widget.radarTrigger != _lastTrigger && widget.active) {
      _lastTrigger = widget.radarTrigger;
      _ctrl.forward(from: 0);
    }
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final seats = widget.availableSeats;
    final sel   = widget.selected;

    final circleBg  = sel ? Colors.white : const Color(0xFF4F46E5);
    final circleFg  = sel ? const Color(0xFF4F46E5) : Colors.white;
    final shadowClr = const Color(0xFF4F46E5).withValues(alpha: sel ? 0.55 : 0.30);
    const double size = 40;

    return AnimatedOpacity(
      opacity: widget.active ? 1.0 : 0.22,
      duration: const Duration(milliseconds: 300),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: SizedBox(
          width: size, height: size,
          child: Stack(alignment: Alignment.center, children: [

            // ── Radar wave 1 ──────────────────────────────
            AnimatedBuilder(animation: _ctrl, builder: (_, __) =>
              Opacity(
                opacity: _fade1.value,
                child: Transform.scale(
                  scale: _scale1.value,
                  child: Container(width: size, height: size,
                    decoration: BoxDecoration(
                      color: _kMarkerColor.withValues(alpha: 0.22),
                      shape: BoxShape.circle,
                    )),
                ),
              )),

            // ── Radar wave 2 ──────────────────────────────
            AnimatedBuilder(animation: _ctrl, builder: (_, __) =>
              Opacity(
                opacity: _fade2.value,
                child: Transform.scale(
                  scale: _scale2.value,
                  child: Container(width: size, height: size,
                    decoration: BoxDecoration(
                      color: _kMarkerColor.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    )),
                ),
              )),

            // ── Circle ────────────────────────────────────
            Container(
              width: size, height: size,
              decoration: BoxDecoration(
                color: circleBg,
                shape: BoxShape.circle,
                border: sel ? Border.all(color: const Color(0xFF4F46E5), width: 2.5) : null,
                boxShadow: [BoxShadow(
                  color: shadowClr,
                  blurRadius: sel ? 12 : 6,
                  offset: const Offset(0, 3),
                )],
              ),
              child: Center(
                child: Text(
                  '$seats',
                  style: TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w900,
                    color: circleFg, height: 1.0,
                    letterSpacing: -0.5),
                ),
              ),
            ),

          ]),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// MapSearchScreen
// ─────────────────────────────────────────────────────────────────────────────

class MapSearchScreen extends StatefulWidget {
  const MapSearchScreen({super.key});
  @override
  State<MapSearchScreen> createState() => _MapSearchScreenState();
}

class _MapSearchScreenState extends State<MapSearchScreen> {

  final _mapCtrl = MapController();

  int    _selectedLocIdx = -1;
  double _radiusKm = 5.0;   // slider on map (independent of filter distance)

  static const _kDefault = LatLng(21.028, 105.845);
  LatLng _center = _kDefault;

  // Filter state tracking
  int     _radarTrigger = 0;
  String  _lastFilterKey = '';
  Set<String>? _passedIds;   // null = no filter applied yet → all shown active
  FilterState _currentFilter = const FilterState(); // kept for per-marker seat calc

  @override
  void initState() {
    super.initState();
    _tryGps();
  }

  // ── GPS ──────────────────────────────────────────────────────────────────

  Future<void> _tryGps() async {
    try {
      final perm = await Geolocator.requestPermission();
      if (perm == LocationPermission.denied ||
          perm == LocationPermission.deniedForever) return;
      final pos = await Geolocator.getCurrentPosition(
          locationSettings:
              const LocationSettings(accuracy: LocationAccuracy.high));
      if (!mounted) return;
      setState(() {
        _center = LatLng(pos.latitude, pos.longitude);
        _mapCtrl.move(_center, 13.5);
      });
    } catch (_) {}
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  double _distKm(double lat1, double lng1, double lat2, double lng2) {
    const R = 6371.0;
    final dLat = (lat2 - lat1) * pi / 180;
    final dLng = (lng2 - lng1) * pi / 180;
    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(lat1 * pi / 180) * cos(lat2 * pi / 180) *
        sin(dLng / 2) * sin(dLng / 2);
    return R * 2 * atan2(sqrt(a), sqrt(1 - a));
  }

  // Check whether a location passes the given filter
  bool _locationPasses(LocationModel loc, FilterState f) {
    // distance
    final dist = _distKm(_center.latitude, _center.longitude, loc.lat, loc.lng);
    if (dist > f.distanceMax) return false;

    // available seats
    final clusters = mockClusters.where((c) => c.locationId == loc.locationId).toList();
    final total = clusters.fold(0, (s, c) => s + c.availableCount);
    if (total < f.capacityMin) return false;

    // amenities: all selected amenities must appear in at least one cluster's amenityTags
    for (final needed in f.amenities) {
      final found = clusters.any((c) => c.amenityTags.contains(needed));
      if (!found) return false;
    }
    return true;
  }

  // Detect filter change and trigger radar
  void _syncFilter(FilterState f) {
    // Include _center so position changes re-evaluate active markers
    final key =
        '${f.distanceMax}|${f.capacityMin}|${f.amenities.join(",")}|'
        '${_center.latitude.toStringAsFixed(4)}|${_center.longitude.toStringAsFixed(4)}';
    if (key == _lastFilterKey) return;
    _lastFilterKey = key;

    // No user-applied filter → show every marker at full opacity
    if (f.isDefault) {
      setState(() {
        _passedIds     = null;
        _currentFilter = f;
        _radarTrigger += 1;
      });
      return;
    }

    final passed = mockLocations
        .where((loc) => _locationPasses(loc, f))
        .map((loc) => loc.locationId)
        .toSet();
    setState(() {
      _passedIds     = passed;
      _currentFilter = f;
      _radarTrigger += 1;
    });
  }

  bool _isActive(String locationId) =>
      _passedIds == null || _passedIds!.contains(locationId);

  /// Counts available seats in clusters of [loc] that match the amenity filter.
  /// Returns total available seats when no filter is active.
  int _displaySeats(LocationModel loc) {
    final clusters = mockClusters
        .where((c) => c.locationId == loc.locationId)
        .toList();
    if (_currentFilter.isDefault || _currentFilter.amenities.isEmpty) {
      return clusters.fold(0, (s, c) => s + c.availableCount);
    }
    // Only count seats from clusters that satisfy every required amenity
    final matching = clusters.where((c) =>
        _currentFilter.amenities.every((a) => c.amenityTags.contains(a)));
    return matching.fold(0, (s, c) => s + c.availableCount);
  }

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    // React to filter changes pushed from the filter sheet
    final filters = context.watch<AppState>().filters;
    WidgetsBinding.instance.addPostFrameCallback((_) => _syncFilter(filters));

    final allInRadius = mockLocations
        .where((loc) =>
            _distKm(_center.latitude, _center.longitude, loc.lat, loc.lng) <= _radiusKm)
        .toList();

    // ── Circle layer ───────────────────────────────────────────────────────
    final circles = <CircleMarker>[
      // Search radius ring
      CircleMarker(
        point: _center,
        radius: _radiusKm * 1000,
        useRadiusInMeter: true,
        color: AppColors.primary.withValues(alpha: 0.05),
        borderColor: AppColors.primary.withValues(alpha: 0.25),
        borderStrokeWidth: 1.5,
      ),
      // Per-location ring (unified primary, no availability color)
      ...allInRadius.map((loc) {
        final active = _isActive(loc.locationId);
        return CircleMarker(
          point: LatLng(loc.lat, loc.lng),
          radius: 80,
          useRadiusInMeter: true,
          color: _kMarkerColor.withValues(alpha: active ? 0.07 : 0.03),
          borderColor: _kMarkerColor.withValues(alpha: active ? 0.20 : 0.08),
          borderStrokeWidth: 1.2,
        );
      }),
    ];

    // ── Marker layer ───────────────────────────────────────────────────────
    final markers = <Marker>[
      // User position dot
      Marker(
        point: _center,
        width: 22, height: 22,
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle, color: Colors.white,
            boxShadow: [BoxShadow(
                color: Colors.black.withValues(alpha: 0.20),
                blurRadius: 5, offset: const Offset(0, 1))],
          ),
          padding: const EdgeInsets.all(3),
          child: Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF4F46E5),
            ),
          ),
        ),
      ),

      // Location markers
      ...allInRadius.map((loc) {
        final totalAvail = mockClusters
            .where((c) => c.locationId == loc.locationId)
            .fold(0, (s, c) => s + c.availableCount);
        final matched   = _displaySeats(loc);
        final realIdx   = mockLocations.indexOf(loc);
        final sel       = _selectedLocIdx == realIdx;
        // active = passes filter; if matched seats == 0 → dim and fall back to total
        final active    = _isActive(loc.locationId) && matched > 0;
        final display   = active ? matched : totalAvail;

        return Marker(
          point: LatLng(loc.lat, loc.lng),
          width: 40, height: 40,
          child: _SeatPillMarker(
            key: ValueKey(loc.locationId),
            availableSeats: display,
            selected: sel,
            active: active,
            radarTrigger: _radarTrigger,
            onTap: () => setState(() {
              _selectedLocIdx = _selectedLocIdx == realIdx ? -1 : realIdx;
            }),
          ),
        );
      }),
    ];

    return Scaffold(
      body: Stack(children: [

        // ── Full-screen map ────────────────────────────────────────────────
        FlutterMap(
          mapController: _mapCtrl,
          options: MapOptions(
            initialCenter: _kDefault,
            initialZoom: 13.5,
            maxZoom: 18, minZoom: 9,
            onTap: (_, __) => setState(() => _selectedLocIdx = -1),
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

        // ── Top search bar ─────────────────────────────────────────────────
        Positioned(
          top: 0, left: 0, right: 0,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
              child: Row(children: [
                _iconBtn(Icons.arrow_back_ios_new, () => context.pop()),
                const SizedBox(width: 10),
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => context.push('/search'),
                    child: Container(
                      height: 44,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: [BoxShadow(
                            color: Colors.black.withValues(alpha: 0.12),
                            blurRadius: 8)],
                      ),
                      child: const Row(children: [
                        Icon(Icons.search, size: 17, color: Color(0xFF94A3B8)),
                        SizedBox(width: 8),
                        Text('Tìm chỗ ngồi...',
                            style: TextStyle(
                                color: Color(0xFF94A3B8), fontSize: 14)),
                      ]),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                _iconBtn(
                  Icons.tune,
                  () => context.push('/map-filter'),
                  color: AppColors.primary,
                  filled: _passedIds != null,
                ),
              ]),
            ),
          ),
        ),

        // ── Active-filter pill ────────────────────────────────────────────
        if (_passedIds != null)
          Positioned(
            top: 72, left: 0, right: 0,
            child: SafeArea(
              child: Center(
                child: GestureDetector(
                  onTap: () => setState(() {
                    _passedIds    = null;
                    _lastFilterKey = '';
                  }),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 7),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.35),
                        blurRadius: 10, offset: const Offset(0, 3))],
                    ),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.radar_rounded,
                          size: 14, color: Colors.white),
                      const SizedBox(width: 6),
                      Text(
                        '${_passedIds!.length} quán phù hợp · Xoá lọc',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w700),
                      ),
                    ]),
                  ),
                ),
              ),
            ),
          ),

        // ── Info badge ────────────────────────────────────────────────────
        Positioned(
          top: _passedIds != null ? 110 : 72,
          right: 16,
          child: SafeArea(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(
                    color: Colors.black.withValues(alpha: 0.10),
                    blurRadius: 8, offset: const Offset(0, 2))],
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Container(
                  width: 12, height: 12,
                  decoration: BoxDecoration(
                    color: const Color(0xFF4F46E5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(width: 6),
                const Text('Số chỗ trống',
                    style: TextStyle(fontSize: 10, color: Color(0xFF475569),
                        fontWeight: FontWeight.w600)),
              ]),
            ),
          ),
        ),

        // ── Zoom / locate controls ─────────────────────────────────────────
        Positioned(
          right: 16,
          bottom: _selectedLocIdx >= 0 ? 250 : 130,
          child: Column(children: [
            _iconBtn(Icons.add, () => _mapCtrl.move(
              _mapCtrl.camera.center,
              (_mapCtrl.camera.zoom + 1).clamp(9.0, 18.0),
            )),
            const SizedBox(height: 8),
            _iconBtn(Icons.remove, () => _mapCtrl.move(
              _mapCtrl.camera.center,
              (_mapCtrl.camera.zoom - 1).clamp(9.0, 18.0),
            )),
            const SizedBox(height: 8),
            _iconBtn(Icons.my_location,
                () => _mapCtrl.move(_center, 13.5),
                color: AppColors.primary),
          ]),
        ),

        // ── Bottom panel ───────────────────────────────────────────────────
        Positioned(
          bottom: 0, left: 0, right: 0,
          child: _selectedLocIdx >= 0
              ? _locationPanel(mockLocations[_selectedLocIdx])
              : _radiusSliderPanel(),
        ),
      ]),
    );
  }

  // ── Radius slider ─────────────────────────────────────────────────────────

  Widget _radiusSliderPanel() => SafeArea(
    child: Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(
            color: Colors.black.withValues(alpha: 0.10),
            blurRadius: 14, offset: const Offset(0, -2))],
      ),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Row(children: [
          const Icon(Icons.radar, size: 16, color: Color(0xFF4F46E5)),
          const SizedBox(width: 6),
          const Text('Bán kính hiển thị',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700,
                  color: Color(0xFF0F172A))),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
                color: const Color(0xFF4F46E5),
                borderRadius: BorderRadius.circular(10)),
            child: Text('${_radiusKm.toStringAsFixed(1)} km',
                style: const TextStyle(fontSize: 12, color: Colors.white,
                    fontWeight: FontWeight.w700)),
          ),
        ]),
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: const Color(0xFF4F46E5),
            inactiveTrackColor: const Color(0xFFE2E8F0),
            thumbColor: const Color(0xFF4F46E5),
            overlayColor: const Color(0xFF4F46E5).withValues(alpha: 0.1),
            trackHeight: 4,
          ),
          child: Slider(
            value: _radiusKm, min: 0.5, max: 15.0, divisions: 29,
            onChanged: (v) => setState(() => _radiusKm = v),
          ),
        ),
        const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('0.5 km', style: TextStyle(fontSize: 10, color: Color(0xFF94A3B8))),
          Text('15 km',  style: TextStyle(fontSize: 10, color: Color(0xFF94A3B8))),
        ]),
      ]),
    ),
  );

  // ── Location info card ────────────────────────────────────────────────────

  Widget _locationPanel(LocationModel loc) {
    final clusters = mockClusters
        .where((c) => c.locationId == loc.locationId).toList();
    final available = clusters.fold(0, (s, c) => s + c.availableCount);
    final minPrice  = clusters.isEmpty
        ? 10000.0
        : clusters.map((c) => c.pricePerHour).reduce(min);
    final fitScore  = 72 + (loc.rating * 5).round();

    return SafeArea(
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(
              color: Colors.black.withValues(alpha: 0.16),
              blurRadius: 20, offset: const Offset(0, -4))],
        ),
        child: Column(mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(loc.name,
                  style: const TextStyle(fontSize: 14,
                      fontWeight: FontWeight.w800, color: Color(0xFF0F172A)),
                  maxLines: 1, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 2),
              Text(loc.address,
                  style: const TextStyle(
                      fontSize: 11, color: Color(0xFF64748B)),
                  maxLines: 1, overflow: TextOverflow.ellipsis),
            ])),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () => setState(() => _selectedLocIdx = -1),
              child: const Icon(Icons.close,
                  size: 20, color: Color(0xFF94A3B8)),
            ),
          ]),
          const SizedBox(height: 10),
          Wrap(spacing: 6, runSpacing: 6, children: [
            _chip(Icons.chair_alt,
                '$available chỗ trống', const Color(0xFF10B981)),
            _chip(Icons.payments_outlined,
                '${formatCurrency(minPrice)}/h', const Color(0xFF4F46E5)),
            _chip(Icons.directions_walk,
                '${loc.etaMinutes} phút', const Color(0xFF64748B)),
            _chip(Icons.star, '${loc.rating}', const Color(0xFFF59E0B)),
            _chip(Icons.auto_awesome,
                'Fit $fitScore%', const Color(0xFF8B5CF6)),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: _panelBtn(
              'Chỉ đường', const Color(0xFFF1F5F9), const Color(0xFF4F46E5),
              () async {
                final uri = Uri.parse(
                  'https://www.google.com/maps/dir/?api=1'
                  '&destination=${loc.lat},${loc.lng}'
                  '&travelmode=d&dir_action=navigate',
                );
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                } else {
                  await launchUrl(
                    Uri.parse('https://maps.google.com/?q=${loc.lat},${loc.lng}'),
                    mode: LaunchMode.externalApplication,
                  );
                }
              },
            )),
            const SizedBox(width: 10),
            Expanded(flex: 2, child: _panelBtn(
              'Xem chi tiết', const Color(0xFF4F46E5), Colors.white,
              () => context.push(
                  '/location-detail?locationId=${loc.locationId}'),
            )),
          ]),
        ]),
      ),
    );
  }

  // ── Shared helpers ────────────────────────────────────────────────────────

  Widget _chip(IconData icon, String text, Color color) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 3),
          Text(text,
              style: TextStyle(
                  fontSize: 11, color: color,
                  fontWeight: FontWeight.w600)),
        ]),
      );

  Widget _iconBtn(IconData icon, VoidCallback? onTap,
          {Color? color, bool filled = false}) =>
      GestureDetector(
        onTap: onTap,
        child: Container(
          width: 44, height: 44,
          decoration: BoxDecoration(
            color: filled ? AppColors.primary : Colors.white,
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(
                color: Colors.black.withValues(alpha: 0.12), blurRadius: 8)],
          ),
          child: Icon(icon, size: 20,
              color: filled ? Colors.white : color ?? const Color(0xFF0F172A)),
        ),
      );

  Widget _panelBtn(
          String label, Color bg, Color fg, VoidCallback onPressed) =>
      ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bg, foregroundColor: fg,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)),
        ),
        child: Text(label,
            style: const TextStyle(
                fontSize: 13, fontWeight: FontWeight.w700)),
      );
}

// ─────────────────────────────────────────────────────────────────────────────
// Caret painter
// ─────────────────────────────────────────────────────────────────────────────