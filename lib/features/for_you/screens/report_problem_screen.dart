import 'package:petriks_flutter_app/config/bloc/shared_cubit_scope.dart';
import 'package:petriks_flutter_app/features/for_you/cubit/plan_details_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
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
class ReportProblemScreen extends StatelessWidget {
  const ReportProblemScreen({super.key, this.cubit});

  /// Shared PlanDetailsCubit (GetX `Get.find<PlanDetailsController>`).
  final PlanDetailsCubit? cubit;

  @override
  Widget build(BuildContext context) {

    return SharedCubitScope<PlanDetailsCubit, int>(
      cubit: cubit,
      create: PlanDetailsCubit.new,
      builder: (context, controller, _) {
        return Scaffold(
      backgroundColor: const Color(0xFFF5F5FA),
      appBar: GlobalAppBar(title: ConstString.reportProblem),
      body: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      title: ConstString.whyReporting,
                      textColor: ConstColor.textColor,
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
                            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CustomText(
                                  title: reason.label,
                                  textColor: ConstColor.grey,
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
                                      ? Icon(Icons.check_rounded, color: Colors.white, size: 12.sp)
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

                    SizedBox(height: 20.h),

                    // ---- Urgency ----
                    CustomText(
                      title: ConstString.urgencyLevel,
                      textColor: ConstColor.black,
                      textSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      maxLine: 1,
                    ),
                    SizedBox(height: 10.h),
                    Container(
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Theme(
                          data: Theme.of(context).copyWith(
                            hoverColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            splashColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            canvasColor: Colors.white,
                          ),

                          child: DropdownButton<String>(
                            value: controller.selectedUrgency,
                            isExpanded: true,
                            underline: const SizedBox.shrink(),
                            items: controller.urgencyLevels
                                .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                                .toList(),
                            onChanged: (val) {
                              if (val != null) { controller.selectedUrgency = val; controller.notify(); }
                            },
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.fromLTRB(
                0.w,
                0,
               0.w,
                0.h + MediaQuery.of(context).padding.bottom,
              ),
              child: CustomElevatedButton(
                onPressed: controller.submitReport,
                isLoading: controller.isSubmittingReport,
                height: 48,
                top: 0,
                buttonBorderRadius: 30,
                gradient: const [ConstColor.primaryDeepColor,ConstColor.primaryColor],
                child: CustomText(
                  title: ConstString.submitReport,
                  textColor: Colors.white,
                  textSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  maxLine: 1,
                ),
              ),
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
      },
    );
  }
}