import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_header.dart';

class WalkInQrScreen extends StatefulWidget {
  final String clusterId;
  const WalkInQrScreen({super.key, required this.clusterId});
  @override
  State<WalkInQrScreen> createState() => _WalkInQrScreenState();
}

class _WalkInQrScreenState extends State<WalkInQrScreen>
    with SingleTickerProviderStateMixin {

  late final AnimationController _scanCtrl;
  late final Animation<double> _scanAnim;
  final _codeCtrl = TextEditingController();
  bool _confirming = false;

  @override
  void initState() {
    super.initState();
    _scanCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))
      ..repeat(reverse: true);
    _scanAnim = CurvedAnimation(parent: _scanCtrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _scanCtrl.dispose();
    _codeCtrl.dispose();
    super.dispose();
  }

  void _confirmCheckin(BuildContext context) async {
    setState(() => _confirming = true);
    await Future.delayed(const Duration(milliseconds: 900));
    if (mounted) {
      setState(() => _confirming = false);
      // Simulated success — navigate to active session
      context.go('/active-session');
    }
  }

  @override
  Widget build(BuildContext context) {
    final cluster = mockClusters.firstWhere(
      (c) => c.clusterId == widget.clusterId,
      orElse: () => mockClusters[0],
    );

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
          onPressed: () => context.pop(),
        ),
        title: const Text('Check-in', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 18)),
        centerTitle: true,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      body: Column(
        children: [
          // ── Location info ──
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
            child: Column(children: [
              Text(cluster.displayName,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
                textAlign: TextAlign.center),
              const SizedBox(height: 2),
              Text(cluster.location?.name ?? '',
                style: TextStyle(fontSize: 13, color: Colors.white.withValues(alpha: 0.6)),
                textAlign: TextAlign.center),
            ]),
          ),

          // ── Camera viewfinder ──
          Expanded(
            child: Stack(alignment: Alignment.center, children: [
              // Dark overlay with center cutout
              _ViewfinderOverlay(),

              // Animated scan line
              AnimatedBuilder(
                animation: _scanAnim,
                builder: (_, __) {
                  return Positioned(
                    top: MediaQuery.of(context).size.height * 0.12 +
                         _scanAnim.value * 220,
                    child: Container(
                      width: 240,
                      height: 2,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [
                          AppColors.primary.withValues(alpha: 0.0),
                          AppColors.primary,
                          AppColors.primary.withValues(alpha: 0.0),
                        ]),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  );
                },
              ),

              // Corner brackets
              SizedBox(
                width: 240, height: 240,
                child: CustomPaint(painter: _CornerPainter()),
              ),

              // Hint text
              Positioned(
                bottom: 24,
                child: Text('Hướng camera vào mã QR tại quán',
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 13)),
              ),
            ]),
          ),

          // ── Bottom panel: manual code entry ──
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              // Drag handle
              Container(width: 36, height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFE2E8F0),
                  borderRadius: BorderRadius.circular(2))),
              const SizedBox(height: 20),

              Row(children: [
                Container(width: 1, height: 0),
                const Expanded(child: Divider(color: Color(0xFFE2E8F0))),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text('hoặc nhập mã thủ công',
                    style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                ),
                const Expanded(child: Divider(color: Color(0xFFE2E8F0))),
              ]),
              const SizedBox(height: 16),

              // Code input
              TextField(
                controller: _codeCtrl,
                textCapitalization: TextCapitalization.characters,
                style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.w700,
                  letterSpacing: 4, color: AppColors.text),
                textAlign: TextAlign.center,
                maxLength: 8,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
                  _UpperCaseFormatter(),
                ],
                decoration: InputDecoration(
                  counterText: '',
                  hintText: 'ABC-12345',
                  hintStyle: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w400,
                    letterSpacing: 4, color: Color(0xFFCBD5E1)),
                  prefixIcon: const Icon(Icons.keyboard_alt_outlined,
                    color: AppColors.textSecondary, size: 20),
                  filled: true,
                  fillColor: const Color(0xFFF8FAFC),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: AppColors.primary, width: 2),
                  ),
                ),
                onSubmitted: (_) => _confirmCheckin(context),
              ),
              const SizedBox(height: 16),

              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: AppButton(
                    label: 'Xác nhận Check-in',
                    fullWidth: true,
                    loading: _confirming,
                    onPressed: () => _confirmCheckin(context),
                  ),
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

// ── Uppercase formatter ──────────────────────────────────────────────────────
class _UpperCaseFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue old, TextEditingValue val) =>
    val.copyWith(text: val.text.toUpperCase(),
      selection: val.selection, composing: val.composing);
}

// ── Viewfinder dark overlay with circular cutout ─────────────────────────────
class _ViewfinderOverlay extends StatelessWidget {
  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size(MediaQuery.of(context).size.width, MediaQuery.of(context).size.height),
    painter: _OverlayPainter(),
  );
}

class _OverlayPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xCC000000);
    final cx = size.width / 2, cy = size.height / 2;
    const r = 120.0;
    final full = Path()..addRect(Rect.fromLTWH(0, 0, size.width, size.height));
    final hole = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(cx, cy), width: r * 2, height: r * 2),
        const Radius.circular(16)));
    canvas.drawPath(
      Path.combine(PathOperation.difference, full, hole), paint);
  }
  @override bool shouldRepaint(_) => false;
}

// ── Corner brackets painter ───────────────────────────────────────────────────
class _CornerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 3.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    const arm = 28.0, r = 8.0;
    final corners = [
      Offset(0, 0), Offset(size.width, 0),
      Offset(0, size.height), Offset(size.width, size.height),
    ];
    final dirs = [
      [Offset(arm, 0), Offset(0, arm)],
      [Offset(-arm, 0), Offset(0, arm)],
      [Offset(arm, 0), Offset(0, -arm)],
      [Offset(-arm, 0), Offset(0, -arm)],
    ];
    final offsets = [
      Offset(r, r), Offset(-r, r),
      Offset(r, -r), Offset(-r, -r),
    ];
    for (int i = 0; i < 4; i++) {
      final o = corners[i] + offsets[i];
      canvas.drawLine(o, o + dirs[i][0], paint);
      canvas.drawLine(o, o + dirs[i][1], paint);
    }
  }
  @override bool shouldRepaint(_) => false;
}
