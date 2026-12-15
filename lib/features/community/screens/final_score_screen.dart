import 'package:petriks_flutter_app/config/bloc/shared_cubit_scope.dart';
import 'package:petriks_flutter_app/features/community/cubit/view_competition_cubit.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';

import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/shared/widget/AppImage/app_image.dart';
import 'package:petriks_flutter_app/shared/widget/CustomElevatedButton/custom_elevated_button.dart';
import 'package:petriks_flutter_app/shared/widget/GlobalAppBar/global_app_bar.dart';
import 'package:petriks_flutter_app/features/community/widgets/logistics_card.dart';
import 'package:petriks_flutter_app/features/community/widgets/roster_card.dart';
import 'package:petriks_flutter_app/features/community/widgets/vs_banner.dart';

@RoutePage()
class FinalScoreScreen extends StatelessWidget {
  const FinalScoreScreen({super.key, this.cubit});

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
      appBar: GlobalAppBar(title: ConstString.viewCompetition),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: CustomText(
                title: ConstString.finalScore,
                textColor: ConstColor.black,
                textSize: 20.sp,
                fontWeight: FontWeight.w700,
                maxLine: 1,
                fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: VSBanner(showWinner: true),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: CustomText(
                title: ConstString.eventLogistics,
                textColor: ConstColor.black,
                textSize: 16.sp,
                fontWeight: FontWeight.w700,
                maxLine: 1,
              ),
            ),
            SizedBox(height: 10.h),
            LogisticsCard(),

            SizedBox(height: 16.h),
            _OwnerNoteCard(),
            SizedBox(height: 20.h),

            // ---- Teams Roster ----
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: CustomText(
                title: ConstString.teamsRoster,
                textColor: ConstColor.black,
                textSize: 16.sp,
                fontWeight: FontWeight.w700,
                maxLine: 1,
              ),
            ),
            SizedBox(height: 10.h),
            ...c.rosterGroups.map(
              (g) => RosterCard(
                group: g,
                memberLabel: g.memberCount.replaceAll(
                  'Registered',
                  'Participate',
                ),
              ),
            ),

            SizedBox(height: 100.h),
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
              onPressed: c.onEditResult,
              height: 48,
              top: 0,
              bottom: 8,
              elevation: 0,
              buttonBorderRadius: 30,
              isOutLined: true,
              outLineColour: ConstColor.grey,
              icon: Icon(
                Icons.edit_outlined,
                size: 16.sp,
                color: ConstColor.black,
              ),
              child: CustomText(
                title: ConstString.editResult,
                textColor: ConstColor.black,
                textSize: 14.sp,
                fontWeight: FontWeight.w500,
                maxLine: 1,
              ),
            ),
            CustomElevatedButton(
              onPressed: c.backToHome,
              height: 48,
              top: 0,

              buttonBorderRadius: 30,
              gradient: const [
                ConstColor.primaryDeepColor,
                ConstColor.primaryColor,
              ],
              child: CustomText(
                title: ConstString.backToHome,
                textColor: Colors.white,
                textSize: 15.sp,
                fontWeight: FontWeight.w600,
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

class _OwnerNoteCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: ConstColor.primaryColor.withAlpha(20),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipOval(
                child: AppImage(
                  path: 'assets/images/person1_img.jpg',
                  width: 40.w,
                  height: 40.h,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: 10.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    title: 'Community Owner Note',
                    textColor: ConstColor.primaryColor,
                    textSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    maxLine: 1,
                  ),
                  CustomText(
                    title: 'Marcus Chen',
                    textColor: ConstColor.black,
                    textSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    maxLine: 1,
                  ),
                ],
              ),
              const Spacer(),
              CustomText(
                title: '❞',
                textColor: ConstColor.grey.withAlpha(100),
                textSize: 34.sp,
                maxLine: 1,
              ),
            ],
          ),
          SizedBox(height: 12.h),
          CustomText(
            title:
                '"Incredible intensity from both sides today. Group A\'s defensive transition was the deciding factor in the second half. Big shoutout to everyone for keeping the energy high and respectful. See you at the next one!"',
            textColor: ConstColor.textColor,
            textSize: 12.sp,
            maxLine: 8,
            fontStyle: FontStyle.italic,
          ),
        ],
      ),
    );
  }
}
