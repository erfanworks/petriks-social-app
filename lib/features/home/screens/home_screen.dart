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
      body: Column(
        children: [
          SizedBox(height: 12.h),

          _SearchBar(),

          SizedBox(height: 10.h),

          _TabRow(controller: controller),

          SizedBox(height: 4.h),

          Expanded(
            child: IndexedStack(
                index: controller.selectedTab,
                children: const [
                  ForYouScreen(),
                  VibeScreen(),
                  FeedScreen(),
                  CommunityScreen(),
                ],
              ),
          ),
        ],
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

  const _TabRow({required this.controller});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 5.h),
        child: Row(
          children: List.generate(controller.tabs.length, (index) {
            final isSelected = controller.selectedTab == index;
            return GestureDetector(
              onTap: () { controller.selectedTab = index; controller.notify(); },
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
