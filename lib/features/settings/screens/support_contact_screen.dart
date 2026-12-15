import 'package:petriks_flutter_app/features/settings/cubit/support_contact_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:petriks_flutter_app/shared/widget/CustomElevatedButton/custom_elevated_button.dart';
import 'package:petriks_flutter_app/shared/widget/GlobalAppBar/global_app_bar.dart';
import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';

@RoutePage()
class SupportContactScreen extends StatelessWidget {
  const SupportContactScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return CubitScope<SupportContactCubit, int>(
      create: SupportContactCubit.new,
      builder: (context, c, _) {
        return Scaffold(
      backgroundColor: ConstColor.backgroundColor,
      appBar: GlobalAppBar(
        title: ConstString.supportContactHelp,
        actions: [
          GestureDetector(
            onTap: () => appRouter.push(const SupportHistoryRoute()),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.history_rounded, size: 18.sp, color: ConstColor.primaryColor),
                  SizedBox(width: 4.w),
                  CustomText(
                    title: 'My Reports',
                    textSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    textColor: ConstColor.primaryColor,
                    maxLine: 1,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              title: ConstString.subject,
              textSize: 15.sp,
              fontWeight: FontWeight.w600,
              textColor: ConstColor.black,
              maxLine: 1,
            ),
            SizedBox(height: 8.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                color: const Color(0xFFEDEDF2),
                borderRadius: BorderRadius.circular(30.r),
                border: Border.all(color: ConstColor.borderColor)
              ),
              child: TextField(
                controller: c.subjectController,
                style: TextStyle(fontSize: 14.sp, color: ConstColor.black),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(vertical: 14.h),
                  hintText: ConstString.subjectHint,
                  hintStyle: TextStyle(fontSize: 14.sp, color: ConstColor.grey),
                ),
              ),
            ),
            SizedBox(height: 20.h),

            CustomText(
              title: ConstString.description,
              textSize: 15.sp,
              fontWeight: FontWeight.w600,
              textColor: ConstColor.black,
              maxLine: 1,
            ),
            SizedBox(height: 8.h),
            Container(
              width: double.infinity,
              height: 220.h,
              padding: EdgeInsets.all(14.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: TextField(
                controller: c.descriptionController,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                style: TextStyle(fontSize: 14.sp, color: ConstColor.black),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  isDense: true,
                  hintText: ConstString.descriptionHint,
                  hintStyle: TextStyle(fontSize: 14.sp, color: ConstColor.grey),
                ),
              ),
            ),

            const Spacer(),

            Padding(
              padding: EdgeInsets.only(bottom: 16.h + MediaQuery.of(context).padding.bottom),
              child: CustomElevatedButton(
                  onPressed: c.onSubmit,
                  isLoading: c.isSubmitting,
                  height: 48,
                  top: 0,
                  buttonBorderRadius: 30,
                  gradient: c.isFormValid
                      ? const [ConstColor.primaryDeepColor, ConstColor.primaryColor]
                      : [Colors.grey.shade400, Colors.grey.shade400],
                  child: CustomText(
                          title: ConstString.submit,
                          textColor: Colors.white,
                          textSize: 15.sp,
                          fontWeight: FontWeight.w600,
                          maxLine: 1,
                        ),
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
