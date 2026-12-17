import 'package:petriks_flutter_app/features/home/cubit/home_cubit.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:core_kit/core_kit.dart'
    hide Responsive, ResponsiveDouble, CkScreenUtilExtension;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/shared/widget/GlobalAppBar/global_app_bar.dart';
import 'package:petriks_flutter_app/features/community/screens/community_screen.dart';
import 'package:petriks_flutter_app/features/feed/screens/feed_screen.dart';
import 'package:petriks_flutter_app/features/for_you/screens/for_you_screen.dart';
import 'package:petriks_flutter_app/features/vibe/screens/vibe_screen.dart';
import 'package:petriks_flutter_app/features/home/widgets/filter_sheet.dart';
import 'package:flutter/services.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/shared/widget/AppLoader/app_loader.dart';

@RoutePage()
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return CubitScope<HomeCubit, int>(
      create: () => HomeCubit().register(),
      builder: (context, controller, _) {
        return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: _HomeScrollShell(
        controller: controller,
        appBar: GlobalAppBar(
        showBack: false,
        leadingWidget: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              "assets/images/app_logo.png",
              width: 22.w,
              height: 29.h,
            ),
            SizedBox(width: 6.w),
            CustomText(
              title: ConstString.appName,
              textColor: ConstColor.black,
              textSize: 18.sp,
              fontWeight: FontWeight.w700,
              maxLine: 1,
            ),
          ],
        ),
        actions: [
          InkWell(
            onTap: () {
              appRouter.push(const NotificationRoute());
            },
            child: SvgPicture.asset(
              'assets/icons/notification_icon.svg',
              width: 22.w,
              height: 22.h,
            ),
          ),
          SizedBox(width: 12.w),
          InkWell(
            onTap: () {
              appRouter.push(const SettingsRoute());
            },
            child: SvgPicture.asset(
              'assets/icons/settings_icon.svg',
              width: 22.w,
              height: 22.h,
            ),
          ),
        ],
      ),
      ),
    );
      },
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 44.h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(32.r),
              ),
              child: TextField(
                style: TextStyle(
                  color: ConstColor.black,
                  fontSize: 13.sp,
                  fontFamily: 'Poppins',
                  decorationThickness: 0,
                ),
                cursorColor: ConstColor.primaryColor,
                decoration: InputDecoration(
                  hintText: ConstString.searchHint,
                  hintStyle: TextStyle(
                    color: ConstColor.silverGray20,
                    fontSize: 13.sp,
                    fontFamily: 'Poppins',
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: ConstColor.grey,
                    size: 20.sp,
                  ),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 12.h),
                ),
              ),
            ),
          ),
          SizedBox(width: 10.w),
          Container(
            width: 44.w,
            height: 44.h,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: InkWell(
              onTap: () => showFilterSheet(),
              child: Icon(Icons.tune, color: ConstColor.black, size: 20.sp),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabRow extends StatelessWidget {
  final HomeCubit controller;
  final ValueChanged<int> onTap;

  const _TabRow({required this.controller, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 5.h),
        child: Row(
          children: List.generate(controller.tabs.length, (index) {
            final isSelected = controller.selectedTab == index;
            return GestureDetector(
              onTap: () => onTap(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: EdgeInsets.only(right: 8.w),
                padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 7.h),
                decoration: BoxDecoration(
                  color: isSelected ? ConstColor.primaryColor : Colors.white,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: CustomText(
                  title: controller.tabs[index],
                  textColor: isSelected ? Colors.white : ConstColor.textColor,
                  textSize: 14.sp,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  maxLine: 1,
                  fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
                ),
              ),
            );
          }),
        ),
      );
  }
}


// ═══════════════════════════════════════════════════════════════════════════
// Quick-return home shell
//   • App bar + search collapse while scrolling down, return on scroll up.
//   • The For You / Vibe / Feed / Community bar is always pinned.
//   • Pull-to-refresh with the brand loader, tap active tab → scroll to top.
// ═══════════════════════════════════════════════════════════════════════════

class _HomeScrollShell extends StatefulWidget {
  const _HomeScrollShell({required this.controller, required this.appBar});

  final HomeCubit controller;
  final GlobalAppBar appBar;

  @override
  State<_HomeScrollShell> createState() => _HomeScrollShellState();
}

class _HomeScrollShellState extends State<_HomeScrollShell>
    with SingleTickerProviderStateMixin {
  static const _tabs = <Widget>[
    ForYouScreen(),
    VibeScreen(),
    FeedScreen(),
    CommunityScreen(),
  ];

  late final AnimationController _header = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 260),
    value: 1,
  );
  late final Animation<double> _headerCurve = CurvedAnimation(
    parent: _header,
    curve: Curves.easeOutCubic,
    reverseCurve: Curves.easeInCubic,
  );
  final List<ScrollController> _scroll =
      List.generate(_tabs.length, (_) => ScrollController());
  double _dragAcc = 0;

  @override
  void initState() {
    super.initState();
    widget.controller.scrollToTop = _scrollToTop;
  }

  @override
  void dispose() {
    if (widget.controller.scrollToTop == _scrollToTop) {
      widget.controller.scrollToTop = null;
    }
    for (final c in _scroll) {
      c.dispose();
    }
    _header.dispose();
    super.dispose();
  }

  void _showHeader() {
    if (_header.status != AnimationStatus.forward && _header.value < 1) {
      _header.forward();
    }
  }

  void _hideHeader() {
    if (_header.status != AnimationStatus.reverse && _header.value > 0) {
      _header.reverse();
    }
  }

  void _scrollToTop() {
    _showHeader();
    final c = _scroll[widget.controller.selectedTab];
    if (c.hasClients) {
      c.animateTo(0,
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeOutCubic);
    }
  }

  void _onTabTap(int index) {
    if (index == widget.controller.selectedTab) {
      _scrollToTop();
      return;
    }
    _showHeader();
    _dragAcc = 0;
    widget.controller.selectTab(index);
  }

  bool _onScroll(ScrollNotification n) {
    if (n.depth != 0 || n.metrics.axis != Axis.vertical) return false;
    if (n is! ScrollUpdateNotification || n.scrollDelta == null) return false;
    final m = n.metrics;
    if (m.pixels <= m.minScrollExtent) {
      _dragAcc = 0;
      _showHeader();
      return false;
    }
    // Ignore the bounce at the bottom edge.
    if (m.pixels >= m.maxScrollExtent) return false;
    final d = n.scrollDelta!;
    if ((d > 0) != (_dragAcc > 0)) _dragAcc = 0;
    _dragAcc += d;
    if (_dragAcc > 24 && m.pixels > 40) {
      _hideHeader();
    } else if (_dragAcc < -16) {
      _showHeader();
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Column(
        children: [
          // Status bar area keeps the app bar colour.
          Container(height: topInset, color: widget.appBar.backgroundColor),

          // Collapsible header: app bar + search.
          ClipRect(
            child: AnimatedBuilder(
              animation: _headerCurve,
              builder: (_, child) => Align(
                alignment: Alignment.bottomCenter,
                heightFactor: _headerCurve.value,
                child: Opacity(opacity: _headerCurve.value, child: child),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  MediaQuery.removePadding(
                    context: context,
                    removeTop: true,
                    child: SizedBox(
                      height: widget.appBar.preferredSize.height,
                      child: widget.appBar,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  const _SearchBar(),
                  SizedBox(height: 10.h),
                ],
              ),
            ),
          ),

          // Pinned main tabs (soft shadow once the header is hidden).
          AnimatedBuilder(
            animation: _headerCurve,
            builder: (_, child) => Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FB),
                boxShadow: [
                  BoxShadow(
                    color: ConstColor.black
                        .withAlpha((14 * (1 - _headerCurve.value)).round()),
                    blurRadius: 12.r,
                    offset: Offset(0, 4.h),
                  ),
                ],
              ),
              child: child,
            ),
            child: Column(
              children: [
                _TabRow(controller: widget.controller, onTap: _onTabTap),
                SizedBox(height: 4.h),
              ],
            ),
          ),

          Expanded(
            child: NotificationListener<ScrollNotification>(
              onNotification: _onScroll,
              child: IndexedStack(
                index: widget.controller.selectedTab,
                children: List.generate(
                  _tabs.length,
                  (i) => PrimaryScrollController(
                    controller: _scroll[i],
                    child: _BrandRefresh(
                      // TODO(API): refresh the data of this tab.
                      onRefresh: DemoApi.load,
                      child: _tabs[i],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Pull-to-refresh that shows the brand [AppLoader] instead of a spinner.
class _BrandRefresh extends StatefulWidget {
  const _BrandRefresh({required this.onRefresh, required this.child});

  final Future<void> Function() onRefresh;
  final Widget child;

  @override
  State<_BrandRefresh> createState() => _BrandRefreshState();
}

class _BrandRefreshState extends State<_BrandRefresh> {
  RefreshIndicatorStatus? _status;

  @override
  Widget build(BuildContext context) {
    final active = _status == RefreshIndicatorStatus.armed ||
        _status == RefreshIndicatorStatus.snap ||
        _status == RefreshIndicatorStatus.refresh;
    final pulling = _status == RefreshIndicatorStatus.drag;
    return Stack(
      children: [
        RefreshIndicator.noSpinner(
          onRefresh: widget.onRefresh,
          onStatusChange: (s) {
            if (mounted && s != _status) setState(() => _status = s);
          },
          child: widget.child,
        ),
        Positioned(
          top: 8.h,
          left: 0,
          right: 0,
          child: IgnorePointer(
            child: Center(
              child: AnimatedOpacity(
                opacity: active ? 1 : (pulling ? 0.45 : 0),
                duration: const Duration(milliseconds: 200),
                child: AnimatedScale(
                  scale: active ? 1 : 0.7,
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutBack,
                  child: Container(
                    padding: EdgeInsets.all(6.r),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: ConstColor.primaryColor.withAlpha(40),
                          blurRadius: 14.r,
                          offset: Offset(0, 4.h),
                        ),
                      ],
                    ),
                    child: AppLoader(size: 30.r),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
