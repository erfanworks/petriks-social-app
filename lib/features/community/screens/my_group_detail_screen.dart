import 'package:petriks_flutter_app/features/community/cubit/my_group_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/shared/widget/GlobalAppBar/global_app_bar.dart';
import 'package:petriks_flutter_app/shared/widget/GroupDetailWidgets/group_detail_widgets.dart';

import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/shared/widget/CustomElevatedButton/custom_elevated_button.dart';
import 'package:petriks_flutter_app/shared/widget/AppLoader/app_loader.dart';

@RoutePage()
class MyGroupDetailScreen extends StatelessWidget {
  const MyGroupDetailScreen({super.key, this.canManage = false});

  final bool canManage;

  @override
  Widget build(BuildContext context) {

    return CubitScope<MyGroupCubit, int>(
      create: MyGroupCubit.new,
      builder: (context, controller, _) {
        return Scaffold(
      backgroundColor: const Color(0xFFF5F5FA),
      appBar: GlobalAppBar(
        title: ConstString.groupDetails,
        actions: [
          canManage
              ? PopupMenuButton<int>(
                  icon: const Icon(Icons.more_vert, color: ConstColor.black),
                  offset: const Offset(-10, 40),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  color: Colors.white,
                  onSelected: (value) {
                    if (value == 1) {
                      controller.onEditGroup();
                    } else if (value == 2) {
                      controller.onDeleteGroup();
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 1,
                      child: CustomText(
                        title: ConstString.editGroup,
                        textColor: ConstColor.black,
                        textSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const PopupMenuDivider(height: 1),
                    PopupMenuItem(
                      value: 2,
                      child: CustomText(
                        title: ConstString.deleteGroup,
                        textColor: ConstColor.black,
                        textSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                )
              : const SizedBox.shrink(),
        ],
      ),
      body: controller.isLoading ? const AppScreenLoader() : SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const GroupHeaderWidget(),
            SizedBox(height: 16.h),
            const GroupAboutCard(),
            SizedBox(height: 12.h),
            const GroupProgressCard(),
            SizedBox(height: 50.h),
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
        child: CustomElevatedButton(
          onPressed: () {
            appRouter.push(const InviteFriendsListRoute());
          },
          height: 50,
          top: 0,
          buttonBorderRadius: 30,
          gradient: [ConstColor.primaryDeepColor, ConstColor.primaryColor],
          child: CustomText(
            title: ConstString.inviteFriends,
            textColor: Colors.white,
            textSize: 16.sp,
            fontWeight: FontWeight.w500,
            maxLine: 1,
          ),
        ),
      ),
    );
      },
    );
  }
}
