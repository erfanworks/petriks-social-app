import 'package:petriks_flutter_app/features/create_profile/cubit/create_profile_cubit.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/widget/GlobalAppBar/global_app_bar.dart';

import 'package:petriks_flutter_app/features/create_profile/widgets/step1_basic_info.dart';
import 'package:petriks_flutter_app/features/create_profile/widgets/step2_interests.dart';
import 'package:petriks_flutter_app/features/create_profile/widgets/step3_languages.dart';
import 'package:petriks_flutter_app/features/create_profile/widgets/step4_meet_pref.dart';
import 'package:petriks_flutter_app/features/create_profile/widgets/step5_step6.dart';
import 'package:petriks_flutter_app/features/create_profile/widgets/step7_step8.dart';

@RoutePage()
class CreateProfileScreen extends StatelessWidget {
  const CreateProfileScreen({super.key});

  static const _steps = [
    Step1BasicInfo(),
    Step2Interests(),
    Step3Languages(),
    Step4MeetPref(),
    Step5Vibe(),
    Step6Availability(),
    Step7Mood(),
    Step8Travel(),
  ];

  @override
  Widget build(BuildContext context) {

    return CubitScope<CreateProfileCubit, int>(
      create: CreateProfileCubit.new,
      builder: (context, controller, _) {
        return Scaffold(
      backgroundColor: const Color(0xFFF5F5FA),
      appBar: GlobalAppBar(onBack: () {
        if (controller.currentStep > 0) {
          controller.currentStep--; controller.notify();
        } else {
          appRouter.getBack();
        }
      },),
      body: SafeArea(
        child: Column(
          children: [
            _StepProgressBar(controller: controller),

            Expanded(
              child: _steps[controller.currentStep],
            ),
          ],
        ),
      ),
    );
      },
    );
  }
}

class _StepProgressBar extends StatelessWidget {
  const _StepProgressBar({required this.controller});
  final CreateProfileCubit controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
      child: Builder(builder: (context) {
        final step = controller.currentStep;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'STEP ${step + 1} OF ${CreateProfileCubit.totalSteps}',
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF6C5CE7),
                letterSpacing: 0.8,
              ),
            ),
            SizedBox(height: 8.h),
            Row(
              children: List.generate(
                CreateProfileCubit.totalSteps,
                    (i) => Expanded(
                  child: Container(
                    height: 4.h,
                    margin: EdgeInsets.only(
                        right: i < CreateProfileCubit.totalSteps - 1 ? 4.w : 0),
                    decoration: BoxDecoration(
                      color: i <= step
                          ? ConstColor.primaryColor
                          : const Color(0xFFE3E2F6),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
