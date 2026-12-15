import 'package:petriks_flutter_app/config/bloc/shared_cubit_scope.dart';
import 'package:petriks_flutter_app/features/community/cubit/community_detail_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/shared/widget/AppImage/app_image.dart';
import 'package:petriks_flutter_app/shared/widget/CustomElevatedButton/custom_elevated_button.dart';
import 'package:petriks_flutter_app/shared/widget/GlobalAppBar/global_app_bar.dart';

@RoutePage()
class JoinGroupScreen extends StatelessWidget {
  const JoinGroupScreen({super.key, this.cubit});

  /// Shared CommunityDetailCubit (GetX `Get.find<CommunityDetailController>`).
  final CommunityDetailCubit? cubit;

  @override
  Widget build(BuildContext context) {

    return SharedCubitScope<CommunityDetailCubit, int>(
      cubit: cubit,
      create: CommunityDetailCubit.new,
      builder: (context, c, _) {
        return Scaffold(
      backgroundColor: const Color(0xFFF5F5FA),
      appBar: GlobalAppBar(title: ConstString.joinAGroup),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 4.h),
            child: CustomText(
              title: ConstString.selectGroups,
              textColor: ConstColor.black,
              textSize: 20.sp,
              fontWeight: FontWeight.w700,
              maxLine: 1,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: CustomText(
              title: ConstString.chooseGroupParticipate,
              textColor: ConstColor.textColor,
              textSize: 12.sp,
              fontWeight: FontWeight.w400,
              maxLine: 1,
            ),
          ),
          SizedBox(height: 16.h),
          Expanded(
            child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemCount: c.joinableGroups.length,
                separatorBuilder: (_, _) => SizedBox(height: 10.h),
                itemBuilder: (_, i) {
                  final group = c.joinableGroups[i];
                  return GestureDetector(
                      onTap: () => c.selectGroup(group),
                      child: Container(
                        padding: EdgeInsets.all(14.r),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                        child: Row(
                          children: [
                            ClipOval(
                              child: AppImage(
                                path: group.image,
                                width: 46.w,
                                height: 46.h,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    title: group.name,
                                    textColor: ConstColor.black,
                                    textSize: 14.sp,
                                    fontWeight: FontWeight.w700,
                                    maxLine: 1,
                                    fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
                                  ),
                                  SizedBox(height: 2.h),
                                  CustomText(
                                    title: group.activeMembers,
                                    textColor: ConstColor.grey,
                                    fontWeight: FontWeight.w500,
                                    textSize: 10.sp,
                                    maxLine: 1,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 22.w,
                              height: 22.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: group.isSelected
                                      ? ConstColor.primaryColor
                                      : ConstColor.grey,
                                  width: 2.w,
                                ),
                              ),
                              child: group.isSelected
                                  ? Center(
                                child: Container(
                                  width: 12.w,
                                  height: 12.h,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: ConstColor.primaryColor,
                                  ),
                                ),
                              )
                                  : null,
                            ),
                          ],
                        ),
                      ),
                    );
                },
              ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.fromLTRB(
          16.w,
          0,
          16.w,
          5.h + MediaQuery.of(context).padding.bottom,
        ),
        child: CustomElevatedButton(
          onPressed: () => c.confirmJoinGroup(context),
          isLoading: c.isJoiningGroup,
          height: 48,
          top: 0,
          buttonBorderRadius: 30,
          gradient: [ConstColor.primaryDeepColor,ConstColor.primaryColor],
          child: CustomText(
            title: ConstString.confirm,
            textColor: Colors.white,
            textSize: 15.sp,
            fontWeight: FontWeight.w600,
            maxLine: 1,
          ),
        ),
      ),
    );
      },
    );
  }
}