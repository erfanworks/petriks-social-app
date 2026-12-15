import 'package:petriks_flutter_app/features/settings/cubit/current_mood_cubit.dart';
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

@RoutePage()
class CurrentMoodScreen extends StatelessWidget {
  const CurrentMoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CubitScope<CurrentMoodCubit, int>(
      create: CurrentMoodCubit.new,
      builder: (context, c, _) {
        return Scaffold(
      backgroundColor: ConstColor.backgroundColor,
      appBar: GlobalAppBar(title: ConstString.currentMood, showBack: true),
      body: ListView.separated(
        padding: EdgeInsets.all(16.r),
        itemCount: c.items.length,
        separatorBuilder: (_, _) => SizedBox(height: 12.h),
        itemBuilder: (_, i) {
          return Builder(builder: (context) {
            final item = c.items[i];
            final isSelected = c.selectedIndex == i;
            return GestureDetector(
              onTap: () => c.select(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
                decoration: BoxDecoration(
                  color: ConstColor.white,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(
                    color: isSelected
                        ? ConstColor.primaryColor
                        : ConstColor.borderColor,
                    width: isSelected ? 1.8 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44.r,
                      height: 44.r,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? ConstColor.primaryColor.withAlpha(20)
                            : ConstColor.boxColor,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          item.emoji,
                          style: TextStyle(fontSize: 20.sp),
                        ),
                      ),
                    ),
                    SizedBox(width: 14.w),
                    Expanded(
                      child: CustomText(
                        title: item.title,
                        textSize: 15.sp,
                        fontWeight: FontWeight.w600,
                        textColor: ConstColor.black,
                        maxLine: 1,
                      ),
                    ),
                    if (isSelected)
                      Container(
                        width: 26.r,
                        height: 26.r,
                        decoration: const BoxDecoration(
                          color: ConstColor.primaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 14.sp,
                        ),
                      ),
                  ],
                ),
              ),
            );
          });
        },
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.fromLTRB(
          16.w,
          0,
          16.w,
          16.h + MediaQuery.of(context).padding.bottom,
        ),
        child: CustomElevatedButton(
          onPressed: c.onSave,
          isLoading: c.isSaving,
          height: 52,
          top: 0,
          buttonBorderRadius: 30,
          gradient: const [
            ConstColor.primaryDeepColor,
            ConstColor.primaryColor,
          ],
          child: CustomText(
            title: ConstString.save,
            textSize: 16.sp,
            fontWeight: FontWeight.w600,
            textColor: Colors.white,
            maxLine: 1,
          ),
        ),
      ),
    );
      },
    );
  }
}
