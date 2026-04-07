import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';

class WalkInHubScreen extends StatefulWidget {
  const WalkInHubScreen({super.key});
  @override
  State<WalkInHubScreen> createState() => _WalkInHubScreenState();
}

class _WalkInHubScreenState extends State<WalkInHubScreen>
    with SingleTickerProviderStateMixin {

  late final AnimationController _scanCtrl;
  late final Animation<double> _scanAnim;
  final _codeCtrl = TextEditingController();
  bool _confirming = false;

  @override
  void initState() {
    super.initState();
    _scanCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
    _scanAnim = CurvedAnimation(parent: _scanCtrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _scanCtrl.dispose();
    _codeCtrl.dispose();
    super.dispose();
  }

  void _confirmCheckin() async {
    setState(() => _confirming = true);
    await Future.delayed(const Duration(milliseconds: 900));
    if (mounted) {
      setState(() => _confirming = false);
      context.go('/active-session');
    }
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          children: [
            // ── Status bar + Title ──
            Container(
              color: Colors.black,
              padding: EdgeInsets.fromLTRB(20, topPadding + 12, 20, 12),
              child: Row(children: [
                const Expanded(
                  child: Text('Walk-in',
                    textAlign: TextAlign.start,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                    )),
                ),
                IconButton(
                  icon: const Icon(Icons.map_outlined, color: Colors.white, size: 22),
                  onPressed: () => context.push('/map-search'),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ]),
            ),

            // ── Camera viewfinder area ──
            Expanded(
              child: Stack(alignment: Alignment.center, children: [

                // Dark overlay with square cutout
                const _ViewfinderOverlay(),

                // Animated scan line
                AnimatedBuilder(
                  animation: _scanAnim,
                  builder: (context, __) {
                    final viewH = MediaQuery.of(context).size.height * 0.45;
                    return Positioned(
                      top: (MediaQuery.of(context).size.height * 0.28 - 120) +
                           _scanAnim.value * 230,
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
                const SizedBox(
                  width: 240, height: 240,
                  child: CustomPaint(painter: _WalkInCornerPainter()),
                ),

                // Instruction hint
                Positioned(
                  bottom: 28,
                  child: Text('Hướng camera vào mã QR tại quán',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.75),
                      fontSize: 13,
                    )),
                ),
              ]),
            ),

            // ── Bottom panel ──
            Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(mainAxisSize: MainAxisSize.min, children: [

                // Drag handle
                Container(
                  width: 36, height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE2E8F0),
                    borderRadius: BorderRadius.circular(2))),
                const SizedBox(height: 18),

                // Divider with label
                Row(children: [
                  const Expanded(child: Divider(color: Color(0xFFE2E8F0))),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text('hoặc nhập mã thủ công',
                      style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  ),
                  const Expanded(child: Divider(color: Color(0xFFE2E8F0))),
                ]),
                const SizedBox(height: 14),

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
                  onSubmitted: (_) => _confirmCheckin(),
                ),
                const SizedBox(height: 14),

                SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _confirming ? null : _confirmCheckin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          disabledBackgroundColor: AppColors.primary.withValues(alpha: 0.6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                          elevation: 0,
                        ),
                        child: _confirming
                          ? const SizedBox(width: 22, height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5, color: Colors.white))
                          : const Text('Xác nhận Check-in',
                              style: TextStyle(
                                fontSize: 15, fontWeight: FontWeight.w700,
                                color: Colors.white)),
                      ),
                    ),
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Uppercase formatter ───────────────────────────────────────────────────────
class _UpperCaseFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue old, TextEditingValue val) =>
    val.copyWith(
      text: val.text.toUpperCase(),
      selection: val.selection,
      composing: val.composing);
}

// ── Viewfinder overlay ────────────────────────────────────────────────────────
class _ViewfinderOverlay extends StatelessWidget {
  const _ViewfinderOverlay();
  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size(MediaQuery.of(context).size.width,
               MediaQuery.of(context).size.height),
    painter: _OverlayPainter(),
  );
}

class _OverlayPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xCC000000);
    final cx = size.width / 2, cy = size.height * 0.42;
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

// ── Corner brackets ───────────────────────────────────────────────────────────
class _WalkInCornerPainter extends CustomPainter {
  const _WalkInCornerPainter();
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

