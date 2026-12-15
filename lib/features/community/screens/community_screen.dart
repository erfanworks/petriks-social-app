import 'package:petriks_flutter_app/features/community/screens/my_community_screen.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petriks_flutter_app/features/community/cubit/community_cubit.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:core_kit/core_kit.dart'
    hide Responsive, ResponsiveDouble, CkScreenUtilExtension;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:petriks_flutter_app/features/community/screens/my_community_screen.dart';
import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/shared/widget/CustomElevatedButton/custom_elevated_button.dart';
import 'package:petriks_flutter_app/features/community/widgets/community_card.dart';
import 'package:petriks_flutter_app/shared/widget/AppLoader/app_loader.dart';

@RoutePage()
class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return CubitScope<CommunityCubit, int>(
      create: CommunityCubit.new,
      builder: (context, controller, _) {
        return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10.h),
          Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                children: List.generate(controller.communityTabs.length, (i) {
                  final isSelected = controller.selectedCommunityTab == i;
                  return GestureDetector(
                    onTap: () { controller.selectedCommunityTab = i; controller.notify(); },
                    child: Container(
                      margin: EdgeInsets.only(right: 16.w),
                      padding: EdgeInsets.only(bottom: 2.h),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: isSelected
                                ? ConstColor.primaryColor
                                : Colors.transparent,
                            width: 2.h,
                          ),
                        ),
                      ),
                      child: CustomText(
                        title: controller.communityTabs[i],
                        textColor: isSelected
                            ? ConstColor.primaryColor
                            : ConstColor.grey,
                        textSize: 14.sp,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w500,
                        maxLine: 1,
                      ),
                    ),
                  );
                }),
              ),
            ),
          SizedBox(height: 10.h),

          Expanded(
            child: Builder(builder: (context) {
              if (controller.selectedCommunityTab == 0) {
                if (controller.isLoading) return const AppScreenLoader();
                return SingleChildScrollView(
                  key: const PageStorageKey('community_scroll_key'),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        itemCount: controller.communities.length,
                        separatorBuilder: (_, _) => SizedBox(height: 16.h),
                        itemBuilder: (_, index) => CommunityCard(
                          item: controller.communities[index],
                          onTap: () => controller.onViewCommunity(
                            controller.communities[index],
                          ),
                        ),
                      ),

                      SizedBox(height: 24.h),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: CustomText(
                          title: ConstString.appNews,
                          textColor: ConstColor.black,
                          textSize: 22.sp,
                          fontWeight: FontWeight.w700,
                          maxLine: 1,
                          fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
                        ),
                      ),

                      SizedBox(height: 12.h),

                      ...controller.appNews.map(
                        (news) => _AppNewsItem(item: news),
                      ),

                      SizedBox(height: 24.h),
                    ],
                  ),
                );
              } else {
                return controller.showUpgradeWall
                      ? _CommunityUpgradeWall(controller: controller)
                      : MyCommunityScreen();
              }
            }),
          ),
        ],
      ),
      bottomNavigationBar: controller.selectedCommunityTab == 0
            ? Padding(
                padding: EdgeInsets.fromLTRB(
                  16.w,
                  8.h,
                  16.w,
                  8.h + MediaQuery.of(context).padding.bottom,
                ),
                child: CustomElevatedButton(
                  onPressed: () => appRouter.push(SubscriptionRoute(onConfirm: () {})),
                  height: 52,
                  top: 0,
                  buttonBorderRadius: 30,
                  elevation: 0,
                  gradient: const [
                    ConstColor.primaryDeepColor,
                    ConstColor.primaryColor,
                  ],
                  child: CustomText(
                    title: ConstString.upgradeToPlusPrice,
                    textSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    textColor: Colors.white,
                    maxLine: 1,
                  ),
                ),
              )
            : const SizedBox.shrink(),
    );
      },
    );
  }
}

// community upgrade wall screen

class _CommunityUpgradeWall extends StatelessWidget {
  final CommunityCubit controller;

  const _CommunityUpgradeWall({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: SingleChildScrollView(
        key: const PageStorageKey('community_upgrade_wall_scroll_key'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 40.h),

            // Title
            CustomText(
              title: ConstString.createYourOwnCommunity,
              textSize: 22.sp,
              fontWeight: FontWeight.w700,
              textColor: ConstColor.black,
              maxLine: 2,
              textAlign: TextAlign.center,
              fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
            ),
            SizedBox(height: 16.h),

            // Subtitle
            CustomText(
              title: ConstString.createCommunitySubtitle,
              textSize: 16.sp,
              textColor: ConstColor.textColor,
              maxLine: 5,
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 48.h),

            // Info card
            Container(
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: ConstColor.white,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: ConstColor.borderColor),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(8),
                    blurRadius: 10.r,
                    offset: Offset(0, 2.h),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44.r,
                    height: 44.r,
                    decoration: BoxDecoration(
                      color: ConstColor.primaryColor.withAlpha(25),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.lock_rounded,
                      color: ConstColor.primaryColor,
                      size: 22.sp,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          title: ConstString.communityCreationAvailable,
                          textSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          textColor: ConstColor.primaryColor,
                          maxLine: 2,
                        ),
                        SizedBox(height: 4.h),
                        CustomText(
                          title: ConstString.communityCreationDesc,
                          textSize: 12.sp,
                          textColor: ConstColor.textColor,
                          maxLine: 3,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 24.h),

            // Upgrade button
            GestureDetector(
              onTap: controller.onUpgradeTap,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 14.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.r),
                  border: Border.all(color: ConstColor.primaryColor),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Icon(
                    //   Icons.workspace_premium_rounded,
                    //   color: ConstColor.primaryColor,
                    //   size: 18.sp,
                    // ),
                    SvgPicture.asset("assets/icons/Upgrade.svg"),
                    SizedBox(width: 8.w),
                    CustomText(
                      title: ConstString.upgradeToCreatePlans,
                      textSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      textColor: ConstColor.primaryColor,
                      maxLine: 1,
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}

// ---- App News Item ----
class _AppNewsItem extends StatelessWidget {
  final AppNewsItem item;

  const _AppNewsItem({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 10.h),
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40.w,
            height: 40.h,
            decoration: const BoxDecoration(
              color: Color(0xFFEDE9FF),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(item.emoji, style: TextStyle(fontSize: 18.sp)),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  title: item.title,
                  textColor: ConstColor.black,
                  textSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  maxLine: 1,
                ),
                SizedBox(height: 3.h),
                CustomText(
                  title: item.description,
                  textColor: ConstColor.grey,
                  textSize: 14.sp,
                  maxLine: 3,
                ),
                SizedBox(height: 4.h),
                CustomText(
                  title: item.timeAgo,
                  textColor: ConstColor.primaryDeepColor,
                  textSize: 11.sp,
                  fontWeight: FontWeight.w600,
                  maxLine: 1,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
