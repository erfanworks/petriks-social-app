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
import 'package:petriks_flutter_app/shared/widget/CustomTextFormField/custom_text_form_field.dart';
import 'package:petriks_flutter_app/shared/widget/GlobalAppBar/global_app_bar.dart';

@RoutePage()
class SupportHelpScreen extends StatelessWidget {
  const SupportHelpScreen({super.key, this.cubit});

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
      appBar: GlobalAppBar(title: ConstString.supportHelp),
      body: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextFormField(
              fromTitle: ConstString.subject,
              textController: controller.supportSubjectController,
              validator: (_) => null,
            ),
            SizedBox(height: 8.h),
          CustomText(
            title: ConstString.description,
            textColor: ConstColor.black,
            textSize: 15.sp,
            fontWeight: FontWeight.w600,
          ),

          SizedBox(height: 8.h),

          Container(
            width: double.infinity,
            height: 180.h,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: ConstColor.borderColor,
                width: 1,
              ),
            ),
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            child: TextField(
              // controller: controller,
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              style: TextStyle(
                fontSize: 14.sp,
                color: ConstColor.textColor,
                fontWeight: FontWeight.w400,
              ),
              decoration: InputDecoration(
                hintText: "Type your description here...",
                hintStyle: TextStyle(
                  color: ConstColor.textColor.withAlpha(150),
                  fontSize: 14.sp,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
            const Spacer(),
            Padding(
              padding: EdgeInsets.fromLTRB(
                0.w,
                0,
                0.w,
                0.h + MediaQuery.of(context).padding.bottom,
              ),
              child: CustomElevatedButton(
                onPressed: controller.submitSupport,
                isLoading: controller.isSubmittingSupport,
                height: 50,
                top: 0,
                buttonBorderRadius: 30,
                gradient: const [ConstColor.primaryDeepColor,ConstColor.primaryColor],
                child: CustomText(
                  title: ConstString.submit,
                  textColor: Colors.white,
                  textSize: 16.sp,
                  fontWeight: FontWeight.w500,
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