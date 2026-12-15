import 'package:petriks_flutter_app/config/bloc/shared_cubit_scope.dart';
import 'package:petriks_flutter_app/features/profile/cubit/profile_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/shared/widget/AppImage/app_image.dart';
import 'package:petriks_flutter_app/shared/widget/CustomElevatedButton/custom_elevated_button.dart';
import 'package:petriks_flutter_app/shared/widget/GlobalAppBar/global_app_bar.dart';

@RoutePage()
class InviteFriendsListScreen extends StatelessWidget {
  const InviteFriendsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SharedCubitScope<ProfileCubit, int>(
      cubit: ProfileCubit.current,
      create: ProfileCubit.new,
      builder: (context, c, _) {
        return Scaffold(
      backgroundColor: ConstColor.backgroundColor,
      appBar: GlobalAppBar(title: ConstString.inviteFriends, showBack: true),
      body: ListView.separated(
          padding: EdgeInsets.only(
            left: 16.w,
            right: 16.w,
            top: 12.h,
            bottom: 12.h + MediaQuery.of(context).padding.bottom,
          ),
          itemCount: c.friends.length,
          separatorBuilder: (_, _) => SizedBox(height: 10.h),
          itemBuilder: (_, i) => _FriendTile(
            friend: c.friends[i],
            onInvite: () => c.onInviteFriend(i),
            isInviting: c.invitingIndexes.contains(i),
          ),
        ),
    );
      },
    );
  }
}

class _FriendTile extends StatelessWidget {
  final InviteFriendModel friend;
  final VoidCallback onInvite;
  final bool isInviting;

  const _FriendTile({
    required this.friend,
    required this.onInvite,
    this.isInviting = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: ConstColor.white,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24.r),
            child: AppImage(
              path: friend.image,
              width: 46.w,
              height: 46.h,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  title: friend.name,
                  textSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  textColor: ConstColor.black,
                  maxLine: 1,
                ),
                SizedBox(height: 2.h),
                CustomText(
                  title: friend.username,
                  textSize: 12.sp,
                  textColor: ConstColor.grey,
                  maxLine: 1,
                ),
              ],
            ),
          ),
          CustomElevatedButton(
              onPressed: onInvite,
              isLoading: isInviting,
              loaderColor: friend.isInvited ? ConstColor.primaryColor : null,
              height: 36,
              width: friend.isInvited ? 100 : 80,
              top: 0,
              buttonBorderRadius: 20,
              color: friend.isInvited
                  ? ConstColor.boxColor
                  : ConstColor.primaryColor,
              borderColor: friend.isInvited
                  ? ConstColor.borderColor
                  : null,
              child: friend.isInvited
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.check_rounded,
                          size: 13.sp,
                          color: ConstColor.primaryColor,
                        ),
                        SizedBox(width: 4.w),
                        CustomText(
                          title: ConstString.invited,
                          textSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          textColor: ConstColor.primaryColor,
                          maxLine: 1,
                        ),
                      ],
                    )
                  : CustomText(
                      title: ConstString.invite,
                      textSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      textColor: ConstColor.white,
                      maxLine: 1,
                    ),
            ),
          // SizedBox(height: 58.h,)
        ],
      ),
    );
  }
}
