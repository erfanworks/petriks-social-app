import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:auto_route/auto_route.dart';
import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:core_kit/core_kit.dart'
    hide Responsive, ResponsiveDouble, CkScreenUtilExtension;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/shared/widget/AppImage/app_image.dart';
import 'package:petriks_flutter_app/shared/widget/CustomElevatedButton/custom_elevated_button.dart';
import 'package:petriks_flutter_app/features/onboarding/cubit/onboarding_cubit.dart';

@RoutePage()
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CubitScope<OnboardingCubit, int>(
      create: OnboardingCubit.new,
      builder: (context, controller, _) {
        return Scaffold(
          backgroundColor: ConstColor.primaryColor,
          body: Column(
            children: [
              Expanded(flex: 6, child: _MapSection(controller: controller)),
              Expanded(flex: 5, child: _BottomCard(controller: controller)),
            ],
          ),
        );
      },
    );
  }
}

// ════════════════════════════════════════════════
// _MapSection — now animated (Stateful)
// ════════════════════════════════════════════════
class _MapSection extends StatefulWidget {
  const _MapSection({required this.controller});

  final OnboardingCubit controller;

  @override
  State<_MapSection> createState() => _MapSectionState();
}

class _MapSectionState extends State<_MapSection>
    with TickerProviderStateMixin {
  late final AnimationController _floatCtrl;
  late final AnimationController _entryCtrl;

  @override
  void initState() {
    super.initState();

    // Continuous gentle float loop (used by avatars/cards)
    _floatCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    // One-time entrance animation (title + fade/slide-in)
    _entryCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
  }

  @override
  void dispose() {
    _floatCtrl.dispose();
    _entryCtrl.dispose();
    super.dispose();
  }

  /// Builds a looping vertical float offset, phase-shifted per widget
  /// so avatars don't all move in perfect unison (feels more organic).
  Animation<double> _floatOffset({double amplitude = 6, double phase = 0}) {
    return Tween<double>(begin: -amplitude, end: amplitude).animate(
      CurvedAnimation(
        parent: _floatCtrl,
        curve: Interval(
          (phase).clamp(0.0, 0.8),
          (phase + 0.2).clamp(0.2, 1.0),
          curve: Curves.easeInOut,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // ── Floating / fading title ──
          Positioned(
            top: 50.h,
            left: 0,
            right: 0,
            child: Center(
              child: AnimatedBuilder(
                animation: _entryCtrl,
                builder: (context, child) {
                  final t = Curves.easeOutCubic.transform(_entryCtrl.value);
                  return Opacity(
                    opacity: t,
                    child: Transform.translate(
                      offset: Offset(0, (1 - t) * -16),
                      child: child,
                    ),
                  );
                },
                child: AnimatedBuilder(
                  animation: _floatCtrl,
                  builder: (context, child) => Transform.translate(
                    offset: Offset(0, _floatOffset(amplitude: 3).value),
                    child: child,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomText(
                        title: ConstString.welcomeTo,
                        textSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        textColor: Colors.white.withAlpha(200),
                        maxLine: 1,
                      ),
                      CustomText(
                        title: ConstString.appName,
                        textSize: 32.sp,
                        fontWeight: FontWeight.w800,
                        textColor: Colors.white,
                        maxLine: 1,
                        fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
                      ),
                      SizedBox(height: 2.h),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CustomText(
                            title: ConstString.yourCommunityStartsHere,
                            textSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            textColor: Colors.white,
                            maxLine: 1,
                          ),
                          SizedBox(width: 6.w),
                          Text('👋', style: TextStyle(fontSize: 14.sp)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ── Pulsing dashed circles ──
          Positioned(
            top: 160.h,
            left: 0,
            right: 0,
            child: Center(
              child: AnimatedBuilder(
                animation: _floatCtrl,
                builder: (context, child) {
                  final scale = 1.0 + (_floatCtrl.value * 0.015);
                  return Transform.scale(scale: scale, child: child);
                },
                child: _DashedCircle(
                  radius: 130.r,
                  color: Colors.white.withAlpha(150),
                ),
              ),
            ),
          ),

          Positioned(
            top: 205.h,
            left: 0,
            right: 0,
            child: Center(
              child: AnimatedBuilder(
                animation: _floatCtrl,
                builder: (context, child) {
                  final scale = 1.0 - (_floatCtrl.value * 0.015);
                  return Transform.scale(scale: scale, child: child);
                },
                child: _DashedCircle(
                  radius: 85.r,
                  color: Colors.white.withAlpha(150),
                ),
              ),
            ),
          ),

          // ── Center chat bubble — soft pulse ──
          Positioned(
            top: 255.h,
            left: 0,
            right: 0,
            child: Center(
              child: AnimatedBuilder(
                animation: _floatCtrl,
                builder: (context, child) {
                  final scale = 1.0 + (_floatCtrl.value * 0.04);
                  return Transform.scale(scale: scale, child: child);
                },
                child: Container(
                  width: 80.r,
                  height: 80.r,
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(10),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withAlpha(60),
                      width: 1.5,
                    ),
                  ),
                  child: Center(
                    child: Container(
                      width: 60.r,
                      height: 60.r,
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(40),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          width: 28.w,
                          height: 28.h,
                          "assets/icons/onboarding_chat_icon.svg",
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ── Floating profile avatars (each with its own phase) ──
          Positioned(
            top: 228.h,
            right: 36.w,
            child: AnimatedBuilder(
              animation: _floatCtrl,
              builder: (context, child) => Transform.translate(
                offset: Offset(0, _floatOffset(amplitude: 7, phase: 0.0).value),
                child: child,
              ),
              child: const _AvatarBubble(
                imagePath: 'assets/images/splash_5.jpg',
                size: 56,
              ),
            ),
          ),

          Positioned(
            top: 250.h,
            left: 72.w,
            child: AnimatedBuilder(
              animation: _floatCtrl,
              builder: (context, child) => Transform.translate(
                offset: Offset(0, _floatOffset(amplitude: 6, phase: 0.3).value),
                child: child,
              ),
              child: const _AvatarBubble(
                imagePath: 'assets/images/splash_4.jpg',
                size: 52,
              ),
            ),
          ),

          Positioned(
            bottom: 25.h,
            left: 0,
            right: 0,
            child: Center(
              child: AnimatedBuilder(
                animation: _floatCtrl,
                builder: (context, child) => Transform.translate(
                  offset: Offset(0, _floatOffset(amplitude: 5, phase: 0.6).value),
                  child: child,
                ),
                child: const _AvatarBubble(
                  imagePath: 'assets/images/splash_6.jpg',
                  size: 50,
                ),
              ),
            ),
          ),

          // ── Floating glass cards (subtle motion + entrance) ──
          Positioned(
            top: 155.h,
            left: 16.w,
            child: _EntranceFade(
              controller: _entryCtrl,
              delay: 0.1,
              offset: const Offset(-12, 0),
              child: AnimatedBuilder(
                animation: _floatCtrl,
                builder: (context, child) => Transform.translate(
                  offset: Offset(0, _floatOffset(amplitude: 4, phase: 0.1).value),
                  child: child,
                ),
                child: const _GroupCard(),
              ),
            ),
          ),

          Positioned(
            top: 168.h,
            right: 16.w,
            child: _EntranceFade(
              controller: _entryCtrl,
              delay: 0.2,
              offset: const Offset(12, 0),
              child: AnimatedBuilder(
                animation: _floatCtrl,
                builder: (context, child) => Transform.translate(
                  offset: Offset(0, _floatOffset(amplitude: 4, phase: 0.4).value),
                  child: child,
                ),
                child: _LocationCard(label: ConstString.buildYourCommunity),
              ),
            ),
          ),

          Positioned(
            bottom: 50.h,
            left: 12.w,
            child: _EntranceFade(
              controller: _entryCtrl,
              delay: 0.3,
              offset: const Offset(-12, 0),
              child: AnimatedBuilder(
                animation: _floatCtrl,
                builder: (context, child) => Transform.translate(
                  offset: Offset(0, _floatOffset(amplitude: 5, phase: 0.2).value),
                  child: child,
                ),
                child: const _CompetitionCard(),
              ),
            ),
          ),

          Positioned(
            bottom: 10.h,
            right: 16.w,
            child: _EntranceFade(
              controller: _entryCtrl,
              delay: 0.4,
              offset: const Offset(12, 0),
              child: AnimatedBuilder(
                animation: _floatCtrl,
                builder: (context, child) => Transform.translate(
                  offset: Offset(0, _floatOffset(amplitude: 5, phase: 0.5).value),
                  child: child,
                ),
                child: const _OneTOOneCard(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Small reusable fade + slide-in wrapper for entrance animation.
/// `delay` (0–1) shifts when this widget starts animating within
/// the parent's entrance timeline, creating a staggered effect.
class _EntranceFade extends StatelessWidget {
  final AnimationController controller;
  final double delay;
  final Offset offset;
  final Widget child;

  const _EntranceFade({
    required this.controller,
    required this.delay,
    required this.offset,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final curved = CurvedAnimation(
      parent: controller,
      curve: Interval(delay.clamp(0.0, 0.6), 1.0, curve: Curves.easeOutCubic),
    );
    return AnimatedBuilder(
      animation: curved,
      builder: (context, c) {
        final t = curved.value;
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(offset.dx * (1 - t), offset.dy * (1 - t)),
            child: c,
          ),
        );
      },
      child: child,
    );
  }
}

class _DashedCircle extends StatelessWidget {
  final double radius;
  final Color color;

  const _DashedCircle({required this.radius, required this.color});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(radius * 2, radius * 2),
      painter: _DashedCirclePainter(color: color),
    );
  }
}

class _DashedCirclePainter extends CustomPainter {
  final Color color;

  const _DashedCirclePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    const dashCount = 28;
    const dashAngle = 0.08;
    const gapAngle = (3.14159 * 2 / dashCount) - dashAngle;
    double angle = 0;
    for (int i = 0; i < dashCount; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        angle,
        dashAngle,
        false,
        paint,
      );
      angle += dashAngle + gapAngle;
    }
  }

  @override
  bool shouldRepaint(_DashedCirclePainter old) => false;
}

class _AvatarBubble extends StatelessWidget {
  final String imagePath;
  final double size;

  const _AvatarBubble({required this.imagePath, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.r,
      height: size.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withAlpha(180), width: 2.5),
      ),
      child: ClipOval(
        child: AppImage(
          path: imagePath,
          fit: BoxFit.cover,
          width: size.r,
          height: size.r,
        ),
      ),
    );
  }
}

class _SmallAvatar extends StatelessWidget {
  final String path;
  final double left;

  const _SmallAvatar({required this.path, required this.left});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      child: Container(
        width: 28.r,
        height: 28.r,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 1.5),
        ),
        child: ClipOval(
          child: AppImage(
            path: path,
            fit: BoxFit.cover,
            width: 28.r,
            height: 28.r,
          ),
        ),
      ),
    );
  }
}

class _LocationCard extends StatelessWidget {
  final String label;
  final IconData icon;

  const _LocationCard({required this.label, this.icon = Icons.groups});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(10),
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: Colors.white.withAlpha(80), width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.white, size: 24.sp),
              SizedBox(width: 4.w),
              CustomText(
                title: label,
                textSize: 11.sp,
                fontWeight: FontWeight.w600,
                textColor: Colors.white,
                maxLine: 1,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomCard extends StatelessWidget {
  const _BottomCard({required this.controller});

  final OnboardingCubit controller;

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32.r),
          topRight: Radius.circular(32.r),
        ),
      ),
      padding: EdgeInsets.fromLTRB(28.w, 24.h, 28.w, 24.h),
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/app_logo.png",
              width: 60.r,
              height: 60.r,
            ),
            SizedBox(height: 12.h),
            CustomText(
              title: ConstString.onboardingHeadline,
              textSize: 30.sp,
              fontWeight: FontWeight.w700,
              textColor: ConstColor.black,
              textAlign: TextAlign.center,
              maxLine: 3,
              fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
            ),
            SizedBox(height: 12.h),
            CustomText(
              title: ConstString.onboardingSubHeadline,
              textSize: 16.sp,
              fontWeight: FontWeight.w400,
              textColor: ConstColor.textColor,
              textAlign: TextAlign.center,
              maxLine: 2,
            ),
            SizedBox(height: 24.h),
            CustomElevatedButton(
              bottom: MediaQuery.of(context).padding.bottom + 16.h,
              gradient: const [
                ConstColor.primaryDeepColor,
                ConstColor.primaryColor,
              ],
              top: 0,
              onPressed: controller.onGetStarted,
              buttonBorderRadius: 30,
              child: CustomText(
                title: ConstString.getStarted,
                textSize: 16.sp,
                fontWeight: FontWeight.w600,
                textColor: Colors.white,
              ),
            ),
            SizedBox(height: bottomPadding),
          ],
        ),
      ),
    );
  }
}

class _GroupCard extends StatelessWidget {
  const _GroupCard();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(10),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.white.withAlpha(80), width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.groups_rounded, color: Colors.white, size: 24.sp),
                  SizedBox(width: 4.w),
                  CustomText(
                    title: ConstString.group,
                    textSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    textColor: Colors.white,
                    maxLine: 1,
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              SizedBox(
                height: 30.r,
                width: 92.w,
                child: Stack(
                  children: [
                    _SmallAvatar(path: 'assets/images/splash_1.jpg', left: 0),
                    _SmallAvatar(path: 'assets/images/splash_2.jpg', left: 20),
                    _SmallAvatar(path: 'assets/images/splash_3.jpg', left: 40),
                    Positioned(
                      left: 60,
                      child: Container(
                        width: 30.r,
                        height: 30.r,
                        decoration: BoxDecoration(
                          color: ConstColor.primaryDeepColor,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 1.5),
                        ),
                        child: Center(
                          child: CustomText(
                            title: '+5',
                            textSize: 9.sp,
                            fontWeight: FontWeight.w700,
                            textColor: Colors.white,
                            maxLine: 1,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CompetitionCard extends StatelessWidget {
  const _CompetitionCard();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(10),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.white.withAlpha(80), width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.emoji_events_rounded,
                    color: Colors.white,
                    size: 24.sp,
                  ),
                  SizedBox(width: 4.w),
                  CustomText(
                    title: ConstString.competition,
                    textSize: 13.sp,
                    fontWeight: FontWeight.w700,
                    textColor: Colors.white,
                    maxLine: 1,
                  ),
                ],
              ),
              SizedBox(height: 4.h),
              CustomText(
                title: 'Enter challenges &\nclimb leaderboards',
                textSize: 11.sp,
                fontWeight: FontWeight.w400,
                textColor: Colors.white.withAlpha(200),
                maxLine: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OneTOOneCard extends StatelessWidget {
  const _OneTOOneCard();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(10),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.white.withAlpha(80), width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                decoration: BoxDecoration(
                  color: ConstColor.white.withAlpha(40),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: CustomText(
                  title: ConstString.oneToOne,
                  textSize: 9.sp,
                  fontWeight: FontWeight.w700,
                  textColor: ConstColor.white,
                  maxLine: 1,
                ),
              ),
              SizedBox(height: 6.h),
              CustomText(
                title: 'Create or join \nmeaningful meetups.',
                textSize: 11.sp,
                fontWeight: FontWeight.w400,
                textColor: Colors.white.withAlpha(200),
                maxLine: 2,
              ),
              SizedBox(height: 8.h),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 52.w,
                    height: 28.r,
                    child: Stack(
                      children: [
                        _SmallAvatar(
                          path: 'assets/images/splash_7.jpg',
                          left: 0,
                        ),
                        _SmallAvatar(
                          path: 'assets/images/splash_8.jpg',
                          left: 20,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 6.w),
                  Icon(
                    Icons.swap_horiz_rounded,
                    color: Colors.white.withAlpha(180),
                    size: 20.sp,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}