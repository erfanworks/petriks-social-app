import 'dart:math' as math;

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';

/// GoodNiva brand loaders — one visual language for every loading state.
///
/// * [AppLoader]          "Orbit Connect": three people-dots orbit, gather
///                        and spread, linked by a soft network line.
///                        Used for screens, sections and overlays.
/// * [AppButtonLoader]    compact wave of three dots that fits inside any
///                        button (white on filled, brand on outlined).
/// * [AppScreenLoader]    centred [AppLoader] (+ optional caption) for a
///                        screen / section whose data is loading.
/// * [AppLoadingOverlay]  blocking, frosted overlay for actions that have no
///                        button of their own (dialog confirms, list taps…).
class AppLoaderColors {
  AppLoaderColors._();

  static const Color deep = ConstColor.primaryDeepColor; // 0xFF5341CD
  static const Color brand = ConstColor.primaryColor; // 0xFF6C5CE7
  static const Color soft = Color(0xFFA29BFE); // lavender accent
}

// ═══════════════════════════════════════════════════════════════════════════
// AppLoader — "Orbit Connect"
// ═══════════════════════════════════════════════════════════════════════════

class AppLoader extends StatefulWidget {
  const AppLoader({super.key, this.size = 48, this.colors});

  /// Logical size (already scaled by the caller if needed).
  final double size;

  /// Three dot colours; defaults to the brand palette.
  final List<Color>? colors;

  @override
  State<AppLoader> createState() => _AppLoaderState();
}

class _AppLoaderState extends State<AppLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: SizedBox.square(
        dimension: widget.size,
        child: CustomPaint(
          painter: _OrbitConnectPainter(
            _c,
            widget.colors ??
                const [
                  AppLoaderColors.deep,
                  AppLoaderColors.brand,
                  AppLoaderColors.soft,
                ],
          ),
        ),
      ),
    );
  }
}

class _OrbitConnectPainter extends CustomPainter {
  _OrbitConnectPainter(this.anim, this.colors) : super(repaint: anim);

  final Animation<double> anim;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final t = anim.value; // 0 → 1
    final s = size.shortestSide;
    final center = size.center(Offset.zero);

    // Rotation eases in/out each cycle → premium "breathing" motion.
    final rotation =
        Curves.easeInOutCubic.transform(t) * 2 * math.pi - math.pi / 2;

    // Orbit gathers to the centre and spreads again (people meeting up).
    final gather = 0.5 - 0.5 * math.cos(t * 4 * math.pi); // 0..1, twice/cycle
    final orbit = s * (0.30 - 0.10 * gather);

    // Soft halo.
    final halo = Paint()
      ..shader = RadialGradient(
        colors: [
          colors[1].withAlpha((40 + 30 * gather).round()),
          colors[1].withAlpha(0),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: s * 0.5));
    canvas.drawCircle(center, s * 0.5, halo);

    final points = List.generate(3, (i) {
      final a = rotation + i * 2 * math.pi / 3;
      return center + Offset(math.cos(a), math.sin(a)) * orbit;
    });

    // Network lines (the "connection").
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(1, s * 0.03)
      ..strokeCap = StrokeCap.round
      ..color = colors[1].withAlpha((70 + 80 * gather).round());
    final path = Path()..addPolygon(points, true);
    canvas.drawPath(path, line);

    // Dots (people), each pulsing slightly out of phase.
    for (var i = 0; i < 3; i++) {
      final pulse = 0.5 + 0.5 * math.sin(t * 2 * math.pi + i * 2 * math.pi / 3);
      final r = s * (0.085 + 0.03 * pulse);
      final p = points[i];
      canvas.drawCircle(
        p,
        r * 1.9,
        Paint()..color = colors[i].withAlpha((35 * pulse).round()),
      );
      canvas.drawCircle(p, r, Paint()..color = colors[i]);
    }
  }

  @override
  bool shouldRepaint(covariant _OrbitConnectPainter old) =>
      old.colors != colors;
}

// ═══════════════════════════════════════════════════════════════════════════
// AppButtonLoader — wave of dots for inside buttons
// ═══════════════════════════════════════════════════════════════════════════

class AppButtonLoader extends StatefulWidget {
  const AppButtonLoader({super.key, this.color = Colors.white, this.dotSize});

  final Color color;

  /// Diameter of one dot; defaults to 8.r.
  final double? dotSize;

  @override
  State<AppButtonLoader> createState() => _AppButtonLoaderState();
}

class _AppButtonLoaderState extends State<AppButtonLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1000),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.dotSize ?? 8.r;
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _c,
        builder: (_, _) => Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            // Each dot rises & brightens in sequence (smooth sine wave).
            final phase = (_c.value - i * 0.16) * 2 * math.pi;
            final v = 0.5 + 0.5 * math.sin(phase);
            return Container(
              margin: EdgeInsets.symmetric(horizontal: d * 0.35),
              transform: Matrix4.translationValues(0, -d * 0.55 * v, 0),
              width: d * (0.8 + 0.2 * v),
              height: d * (0.8 + 0.2 * v),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: widget.color.withAlpha((110 + 145 * v).round()),
              ),
            );
          }),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// AppScreenLoader — centred loader for a loading screen / section
// ═══════════════════════════════════════════════════════════════════════════

class AppScreenLoader extends StatelessWidget {
  const AppScreenLoader({super.key, this.message, this.size});

  /// Optional caption under the loader, e.g. "Finding plans near you…".
  final String? message;
  final double? size;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
        builder: (_, v, child) => Opacity(
          opacity: v,
          child: Transform.scale(scale: 0.92 + 0.08 * v, child: child),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppLoader(size: size ?? 56.r),
            if (message != null) ...[
              SizedBox(height: 14.h),
              CustomText(
                title: message!,
                textSize: 13.sp,
                fontWeight: FontWeight.w500,
                textColor: ConstColor.iconColor,
                textAlign: TextAlign.center,
                maxLine: 2,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// AppLoadingOverlay — blocking overlay for button-less actions
// ═══════════════════════════════════════════════════════════════════════════

class AppLoadingOverlay {
  AppLoadingOverlay._();

  static OverlayEntry? _entry;
  static int _depth = 0;

  static bool get isShowing => _entry != null;

  /// Shows the overlay while [task] runs, then hides it (even on error).
  static Future<T> run<T>(Future<T> Function() task, {String? message}) async {
    show(message: message);
    try {
      return await task();
    } finally {
      hide();
    }
  }

  static void show({String? message}) {
    _depth++;
    if (_entry != null) return;
    final overlay = appRouter.navigatorKey.currentState?.overlay;
    if (overlay == null) return;
    _entry = OverlayEntry(builder: (_) => _OverlayCard(message: message));
    overlay.insert(_entry!);
  }

  static void hide() {
    if (_depth > 0) _depth--;
    if (_depth > 0) return;
    _entry?.remove();
    _entry = null;
  }
}

class _OverlayCard extends StatelessWidget {
  const _OverlayCard({this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        builder: (_, v, child) => Opacity(opacity: v, child: child),
        child: Stack(
          children: [
            // Block every touch underneath.
            const Positioned.fill(
              child: ModalBarrier(dismissible: false, color: Color(0x4D0F0B2E)),
            ),
            Center(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 22.h),
                constraints: BoxConstraints(minWidth: 120.w, maxWidth: 240.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22.r),
                  boxShadow: [
                    BoxShadow(
                      color: ConstColor.primaryColor.withAlpha(45),
                      blurRadius: 30.r,
                      offset: Offset(0, 10.h),
                    ),
                  ],
                ),
                child: Material(
                  type: MaterialType.transparency,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppLoader(size: 52.r),
                      if (message != null) ...[
                        SizedBox(height: 12.h),
                        CustomText(
                          title: message!,
                          textSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          textColor: ConstColor.textColor,
                          textAlign: TextAlign.center,
                          maxLine: 2,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
