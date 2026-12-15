import 'package:petriks_flutter_app/features/community/cubit/my_community_cubit.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/features/community/widgets/my_community_card.dart';
import 'package:petriks_flutter_app/shared/widget/AppLoader/app_loader.dart';

@RoutePage()
class MyCommunityScreen extends StatelessWidget {
  const MyCommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return CubitScope<MyCommunityCubit, int>(
      create: MyCommunityCubit.new,
      builder: (context, controller, _) {
        if (controller.isLoading) return const AppScreenLoader();
        return SingleChildScrollView(
      key: const PageStorageKey('my_community_scroll_key'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10.h,),
          _CreateCommunityButton(),
          SizedBox(height: 20.h),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: controller.myCommunities.length,
            separatorBuilder: (_, _) => SizedBox(height: 16.h),
            itemBuilder: (_, index) => MyCommunityCard(
              item: controller.myCommunities[index],
              onTap: () => appRouter.push(
                MyCommunityDetailRoute(community: controller.myCommunities[index]),
              ),
            ),
          ),

          SizedBox(height: 20.h),
        ],
      ),
    );
      },
    );
  }
}




class _CreateCommunityButton extends StatelessWidget {

  const _CreateCommunityButton();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: GestureDetector(
        onTap: (){
          appRouter.push(const CreateCommunityRoute());
        },
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 12.h),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(30.r),
            border: Border.all(color: ConstColor.primaryColor.withAlpha(40))
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.group,
                color: ConstColor.primaryColor,
                size: 22.sp,
              ),
              SizedBox(width: 8.w),
              CustomText(
                title: ConstString.createCommunity,
                textColor: ConstColor.primaryColor,
                textSize: 16.sp,
                fontWeight: FontWeight.w500,
                maxLine: 1,
              ),
            ],
          ),
        ),
      ),
    );
  }
}