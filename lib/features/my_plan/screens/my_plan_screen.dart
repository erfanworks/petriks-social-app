import 'package:petriks_flutter_app/features/my_plan/cubit/my_plan_cubit.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/shared/widget/GlobalAppBar/global_app_bar.dart';
import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/features/my_plan/widgets/plan_card.dart';
import 'package:petriks_flutter_app/shared/widget/AppLoader/app_loader.dart';

@RoutePage()
class MyPlanScreen extends StatelessWidget {
  const MyPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return CubitScope<MyPlanCubit, int>(
      create: MyPlanCubit.new,
      builder: (context, c, _) {
        return Scaffold(
      backgroundColor: ConstColor.backgroundColor,
      appBar: GlobalAppBar(title: ConstString.myPlan, showBack: false),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: Container(
              height: 44.h,
              decoration: BoxDecoration(
                color: ConstColor.boxColor,
                borderRadius: BorderRadius.circular(30.r),
              ),
              child: Row(
                children: [
                  _TabButton(
                    label: ConstString.created,
                    selected: c.selectedTab == 0,
                    onTap: () => c.switchTab(0),
                  ),
                  _TabButton(
                    label: ConstString.joined,
                    selected: c.selectedTab == 1,
                    onTap: () => c.switchTab(1),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: c.isLoading
                ? const AppScreenLoader()
                : ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              itemCount: c.selectedTab == 0
                  ? c.createdPlans.length
                  : c.joinedPlans.length,
              itemBuilder: (_, i) {
                final plan = c.selectedTab == 0
                    ? c.createdPlans[i]
                    : c.joinedPlans[i];
                return PlanCard(
                  plan: plan,
                  isJoined: c.selectedTab == 1,
                  onTap: () => c.selectedTab == 0
                      ? c.goToCreatedDetails(plan)
                      : c.goToJoinedDetails(plan),
                );
              },
            ),
          ),
        ],
      ),
    );
      },
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: EdgeInsets.all(3.r),
          decoration: BoxDecoration(
            color: selected ? ConstColor.primaryColor : ConstColor.black.withAlpha(20),
            borderRadius: BorderRadius.circular(28.r),
          ),
          child: Center(
            child: CustomText(
              title: label,
              textSize: 14.sp,
              fontWeight: FontWeight.w600,
              textColor: selected ? Colors.white : ConstColor.grey,
              maxLine: 1,
            ),
          ),
        ),
      ),
    );
  }
}