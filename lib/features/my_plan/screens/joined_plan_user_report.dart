import 'package:petriks_flutter_app/config/bloc/shared_cubit_scope.dart';
import 'package:petriks_flutter_app/features/my_plan/cubit/joined_plan_details_cubit.dart';
import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/shared/widget/CustomElevatedButton/custom_elevated_button.dart';
import 'package:petriks_flutter_app/shared/widget/GlobalAppBar/global_app_bar.dart';
import 'package:petriks_flutter_app/shared/widget/OtherReasonField/other_reason_field.dart';

@RoutePage()
class JoinedPlanUserReportScreen extends StatelessWidget {
  const JoinedPlanUserReportScreen({super.key, this.cubit});

  /// Shared JoinedPlanDetailsCubit (GetX `Get.find<JoinedPlanDetailsController>`).
  final JoinedPlanDetailsCubit? cubit;

  @override
  Widget build(BuildContext context) {
    return SharedCubitScope<JoinedPlanDetailsCubit, int>(
      cubit: cubit,
      create: JoinedPlanDetailsCubit.new,
      builder: (context, controller, _) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5FA),
      appBar: GlobalAppBar(title: ConstString.couldTAttend),
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                title: ConstString.whyCouldntAttend,
                textColor: ConstColor.black,
                textSize: 16.sp,
                fontWeight: FontWeight.w600,
                maxLine: 1,
              ),
              SizedBox(height: 12.h),

              ...controller.reportReasons.map(
                (reason) => GestureDetector(
                    onTap: () => controller.selectReason(reason),
                    child: Container(
                      margin: EdgeInsets.only(bottom: 8.h),
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 14.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            title: reason.label,
                            textColor: ConstColor.black,
                            textSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            maxLine: 1,
                          ),
                          Container(
                            width: 20.w,
                            height: 20.h,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: reason.isSelected
                                    ? ConstColor.primaryColor
                                    : ConstColor.grey,
                                width: 1.5.w,
                              ),
                              color: reason.isSelected
                                  ? ConstColor.primaryColor
                                  : Colors.transparent,
                              ),
                            child: reason.isSelected
                                ? Icon(
                                    Icons.check_rounded,
                                    color: Colors.white,
                                    size: 12.sp,
                                  )
                                : null,
                          ),
                        ],
                      ),
                    ),
                  ),
              ),
              controller.isOtherSelected
                  ? OtherReasonField(controller: controller.otherReasonController)
                  : const SizedBox.shrink(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.fromLTRB(
          16.w,
          0,
          16.w,
          5.h + MediaQuery.of(context).padding.bottom,
        ),
        child: CustomElevatedButton(
          onPressed: controller.submitReport,
          isLoading: controller.isSubmittingReport,
          height: 50,
          top: 0,
          buttonBorderRadius: 30,
          gradient: const [
            ConstColor.primaryDeepColor,
            ConstColor.primaryColor,
          ],
          child: CustomText(
            title: ConstString.submitReport,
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
