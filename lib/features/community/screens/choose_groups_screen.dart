import 'package:petriks_flutter_app/config/bloc/shared_cubit_scope.dart';
import 'package:petriks_flutter_app/features/community/cubit/create_competition_cubit.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/shared/widget/AppImage/app_image.dart';
import 'package:petriks_flutter_app/shared/widget/CustomElevatedButton/custom_elevated_button.dart';
import 'package:petriks_flutter_app/shared/widget/GlobalAppBar/global_app_bar.dart';
import 'package:petriks_flutter_app/shared/widget/AppLoader/app_loader.dart';

@RoutePage()
class ChooseGroupsScreen extends StatelessWidget {
  const ChooseGroupsScreen({super.key, this.cubit});

  /// Shared CreateCompetitionCubit across the create-competition flow (GetX `Get.find`).
  final CreateCompetitionCubit? cubit;

  @override
  Widget build(BuildContext context) {

    return SharedCubitScope<CreateCompetitionCubit, int>(
      cubit: cubit,
      create: CreateCompetitionCubit.new,
      builder: (context, c, _) {
        return Scaffold(
      backgroundColor: const Color(0xFFF5F5FA),
      appBar: GlobalAppBar(title: ConstString.createCompetitions),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 4.h),
            child: CustomText(
              title: ConstString.chooseGroups,
              textColor: ConstColor.black,
              textSize: 24.sp,
              fontWeight: FontWeight.w700,
              maxLine: 1,
              fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: CustomText(
              title: ConstString.selectTwoGroups,
              textColor: ConstColor.grey,
              textSize: 16.sp,
              maxLine: 1,
            ),
          ),
          SizedBox(height: 16.h),
          Expanded(
            child: c.isLoading ? const AppScreenLoader() : ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemCount: c.groups.length,
                separatorBuilder: (_, _) => SizedBox(height: 10.h),
                itemBuilder: (_, i) {
                  final group = c.groups[i];
                  return GestureDetector(
                      onTap: () => c.toggleGroup(group),
                      child: Container(
                        padding: EdgeInsets.all(14.r),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14.r),
                          border: group.isSelected
                              ? Border.all(color: ConstColor.primaryColor, width: 1.5.w)
                              : Border.all(color: ConstColor.borderColor, width: 1.w),
                        ),
                        child: Row(
                          children: [
                            ClipOval(
                              child: AppImage(
                                path: group.image,
                                width: 48.w,
                                height: 48.h,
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
                                    textSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                    maxLine: 1,
                                    fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
                                  ),
                                  SizedBox(height: 3.h),
                                  Row(
                                    children: [
                                      Icon(Icons.people_outline, size: 16.sp, color: ConstColor.primaryColor),
                                      SizedBox(width: 4.w),
                                      CustomText(
                                        title: group.memberCount,
                                        textColor: ConstColor.primaryColor,
                                        textSize: 14.sp,
                                        maxLine: 1,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            // Checkbox
                            Container(
                              width: 24.w,
                              height: 24.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: group.isSelected
                                    ? ConstColor.primaryColor
                                    : Colors.transparent,
                                border: Border.all(
                                  color: group.isSelected
                                      ? ConstColor.primaryColor
                                      : ConstColor.borderColor,
                                  width: 1.5.w,
                                ),
                              ),
                              child: group.isSelected
                                  ? Icon(Icons.check_rounded, color: Colors.white, size: 14.sp)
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
      bottomNavigationBar: Builder(builder: (context) {
        final isValid = c.isStep1Valid;
        return Padding(
          padding: EdgeInsets.fromLTRB(
            16.w,
            0,
            16.w,
            4.h + MediaQuery.of(context).padding.bottom,
          ),
          child: CustomElevatedButton(
            onPressed: c.goToSelectActivity,
            height: 48,
            top: 0,
            buttonBorderRadius: 30,
            gradient: isValid
                ? const [ConstColor.primaryDeepColor, ConstColor.primaryColor]
                : [
                    ConstColor.primaryColor.withAlpha(100),
                    ConstColor.primaryColor.withAlpha(100)
                  ],
            child: CustomText(
              title: ConstString.continueText,
              textColor: Colors.white,
              textSize: 15.sp,
              fontWeight: FontWeight.w600,
              maxLine: 1,
            ),
          ),
        );
      }),
    );
      },
    );
  }
}
