import 'package:petriks_flutter_app/config/bloc/shared_cubit_scope.dart';
import 'package:petriks_flutter_app/features/community/cubit/create_competition_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:core_kit/core_kit.dart'
    hide Responsive, ResponsiveDouble, CkScreenUtilExtension;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/shared/widget/CustomElevatedButton/custom_elevated_button.dart';
import 'package:petriks_flutter_app/shared/widget/GlobalAppBar/global_app_bar.dart';

@RoutePage()
class SelectActivityScreen extends StatelessWidget {
  const SelectActivityScreen({super.key, this.cubit});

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
      appBar: GlobalAppBar(title: ConstString.createCompetition),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 4.h),
            child: CustomText(
              title: ConstString.selectActivity,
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
              title: ConstString.selectActivitySubtitle,
              textColor: ConstColor.grey,
              textSize: 16.sp,
              maxLine: 1,
            ),
          ),
          SizedBox(height: 20.h),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14.w,
                mainAxisSpacing: 14.h,
                childAspectRatio: 1.2,
              ),
              itemCount: c.activities.length,
              itemBuilder: (_, i) {
                return Builder(builder: (context) {
                  final isSelected = c.selectedActivity == i;
                  return GestureDetector(
                    onTap: () => c.selectActivity(i),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.r),
                        border: isSelected
                            ? Border.all(color: ConstColor.primaryColor, width: 1.5.w)
                            : null,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children:[
                          Container(
                            width: 60.w,
                            height: 60.h,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? ConstColor.primaryColor.withAlpha(20)
                                  : ConstColor.boxColor,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                c.activities[i].icon,
                                width: 28.w,
                                height: 28.h,
                                colorFilter: ColorFilter.mode(
                                  isSelected ? ConstColor.primaryColor : ConstColor.textColor,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10.h),
                          CustomText(
                            title: c.activities[i].name,
                            textColor: isSelected ? ConstColor.primaryColor : ConstColor.black,
                            textSize: 15.sp,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                            textAlign: TextAlign.center,
                            maxLine: 1,
                          ),
                        ],
                      ),
                    ),
                  );
                });
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: Builder(builder: (context) {
        final isValid = c.isStep2Valid;
        return Padding(
          padding: EdgeInsets.fromLTRB(
            16.w,
            0,
            16.w,
            4.h + MediaQuery.of(context).padding.bottom,
          ),
          child: CustomElevatedButton(
            onPressed: c.goToMatchDetails,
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