import 'package:petriks_flutter_app/config/bloc/shared_cubit_scope.dart';
import 'package:petriks_flutter_app/features/community/cubit/view_competition_cubit.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/shared/widget/CustomElevatedButton/custom_elevated_button.dart';
import 'package:petriks_flutter_app/shared/widget/GlobalAppBar/global_app_bar.dart';
import 'package:petriks_flutter_app/features/community/widgets/vs_banner.dart';

@RoutePage()
class AddMatchResultScreen extends StatelessWidget {
  const AddMatchResultScreen({super.key, this.cubit});

  /// Shared ViewCompetitionCubit (GetX `Get.find<ViewCompetitionController>`).
  final ViewCompetitionCubit? cubit;

  @override
  Widget build(BuildContext context) {

    return SharedCubitScope<ViewCompetitionCubit, int>(
      cubit: cubit,
      create: ViewCompetitionCubit.new,
      builder: (context, c, _) {
        return Scaffold(
      backgroundColor: const Color(0xFFF5F5FA),
      appBar: GlobalAppBar(title: ConstString.addMatchResult),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            VSBanner(showWinner: false),

            SizedBox(height: 24.h),

            CustomText(
              title: ConstString.selectWinner,
              textColor: ConstColor.black,
              textSize: 18.sp,
              fontWeight: FontWeight.w700,
              maxLine: 1,
              fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
            ),

            SizedBox(height: 12.h),

            Row(
                children: [
                  _WinnerCard(
                    label: 'Group A',
                    sublabel: 'Winner',
                    emoji: '🏆',
                    isSelected: c.selectedWinner == 0,
                    onTap: () => c.selectWinner(0),
                  ),
                  SizedBox(width: 10.w),
                  _WinnerCard(
                    label: 'Group B',
                    sublabel: 'Opponent',
                    isSelected: c.selectedWinner == 1,
                    onTap: () => c.selectWinner(1),
                  ),
                  SizedBox(width: 10.w),
                  _WinnerCard(
                    label: 'Draw',
                    sublabel: 'Equal Score',
                    isSelected: c.selectedWinner == 2,
                    onTap: () => c.selectWinner(2),
                  ),
                ],
              ),

            SizedBox(height: 20.h),

            // ---- Notes ----
            CustomText(
              title: ConstString.notes,
              textColor: ConstColor.black,
              textSize: 14.sp,
              fontWeight: FontWeight.w600,
              maxLine: 1,
            ),

            SizedBox(height: 8.h),

            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: ConstColor.borderColor,width: 1)
              ),
              child: TextField(
                maxLines: 8,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: ConstColor.textColor,
                  fontWeight: FontWeight.w400,
                ),
                decoration: InputDecoration(
                  hintText:
                  "e.g., A community for weekly football meetups, practice matches, and social hangouts in London.",
                  hintMaxLines: 3,
                  hintStyle: TextStyle(
                    color: ConstColor.textColor.withAlpha(150),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(vertical: 8.h),
                ),
              ),
            ),

            SizedBox(height: 38.h),


          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.fromLTRB(
          16.w,
          0,
          16.w,
          4.h + MediaQuery.of(context).padding.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomElevatedButton(
              onPressed: c.confirmResult,
              isLoading: c.isConfirmingResult,
              height: 48,
              top: 0,
              bottom: 6,
              buttonBorderRadius: 30,
              gradient: const [ConstColor.primaryDeepColor,ConstColor.primaryColor],
              child: CustomText(
                title: ConstString.confirmResult,
                textColor: Colors.white,
                textSize: 15.sp,
                fontWeight: FontWeight.w600,
                maxLine: 1,
              ),
            ),

            CustomElevatedButton(
              onPressed: () => appRouter.getBack(),
              height: 48,
              top: 0,
              elevation: 0,
              buttonBorderRadius: 30,
              isOutLined: true,
              outLineColour: ConstColor.grey,
              child: CustomText(
                title: ConstString.cancel,
                textColor: ConstColor.black,
                textSize: 14.sp,
                fontWeight: FontWeight.w500,
                maxLine: 1,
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
class _WinnerCard extends StatelessWidget {
  final String label;
  final String sublabel;
  final String? emoji;
  final bool isSelected;
  final VoidCallback onTap;

  const _WinnerCard({
    required this.label,
    required this.sublabel,
    this.emoji,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 8.w),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFEDE9FF) : Colors.white,
            borderRadius: BorderRadius.circular(14.r),
            border: isSelected ? Border.all(color: ConstColor.primaryColor, width: 1.5.w) : null,
          ),
          child: Column(
            children: [
              if (emoji != null) Text(emoji!, style: TextStyle(fontSize: 18.sp)),
              if (emoji != null) SizedBox(height: 4.h),
              CustomText(
                title: label,
                textColor: isSelected ? ConstColor.primaryColor : ConstColor.black,
                textSize: 14.sp,
                fontWeight: FontWeight.w700,
                textAlign: TextAlign.center,
                maxLine: 1,
                fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
              ),
              SizedBox(height: 2.h),
              CustomText(
                title: sublabel,
                textColor: ConstColor.grey,
                textSize: 10.sp,
                fontWeight: FontWeight.w500,
                textAlign: TextAlign.center,
                maxLine: 1,
              ),
            ],
          ),
        ),
      ),
    );
  }
}