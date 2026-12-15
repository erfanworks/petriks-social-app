import 'package:petriks_flutter_app/shared/widget/AppLoader/app_loader.dart';
import 'package:petriks_flutter_app/features/profile/cubit/connection_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:petriks_flutter_app/shared/widget/AppImage/app_image.dart';

import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/shared/widget/CustomElevatedButton/custom_elevated_button.dart';
import 'package:petriks_flutter_app/shared/widget/GlobalAppBar/global_app_bar.dart';

@RoutePage()
class ConnectionScreen extends StatelessWidget {
  const ConnectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CubitScope<ConnectionCubit, int>(
      create: ConnectionCubit.new,
      builder: (context, c, _) {
        return Scaffold(
      backgroundColor: ConstColor.backgroundColor,
      appBar: GlobalAppBar(title: ConstString.connection, showBack: true),
      body: Column(
        children: [
          SizedBox(height: 12.h),
          _TabBar(c: c),
          SizedBox(height: 12.h),
          Expanded(
            child: c.isLoading
                ? const AppScreenLoader()
                : Builder(builder: (context) {
              final list = c.selectedTab == 0 ? c.followers : c.following;
              return ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemCount: list.length,
                separatorBuilder: (_, _) => SizedBox(height: 10.h),
                itemBuilder: (_, i) => _UserTile(
                  user: list[i],
                  isFollowingTab: c.selectedTab == 1,
                  onTap: () => c.onFollowToggle(list[i]),
                  isBusy: c.togglingUsers.contains(list[i]),
                ),
              );
            }),
          ),
        ],
      ),
    );
      },
    );
  }
}

class _TabBar extends StatelessWidget {
  final ConnectionCubit c;
  const _TabBar({required this.c});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        padding: EdgeInsets.all(4.r),
        decoration: BoxDecoration(color: ConstColor.white, borderRadius: BorderRadius.circular(30.r)),
        child: Row(
          children: [
            _TabItem(label: ConstString.followersTab, isSelected: c.selectedTab == 0, onTap: () => c.onTabChanged(0)),
            _TabItem(label: ConstString.followingTab,  isSelected: c.selectedTab == 1, onTap: () => c.onTabChanged(1)),
          ],
        ),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  const _TabItem({required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: EdgeInsets.symmetric(vertical: 10.h),
          decoration: BoxDecoration(
            color: isSelected ? ConstColor.white : Colors.transparent,
            borderRadius: BorderRadius.circular(26.r),
            boxShadow: isSelected ? [BoxShadow(color: Colors.black.withAlpha(12), blurRadius: 6)] : [],
          ),
          child: Center(
            child: CustomText(
              title: label,
              textSize: 14.sp,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              textColor: isSelected ? ConstColor.primaryColor : ConstColor.grey,
              maxLine: 1,
            ),
          ),
        ),
      ),
    );
  }
}

class _UserTile extends StatelessWidget {
  final ConnectionUser user;
  final bool isFollowingTab;
  final VoidCallback onTap;
  final bool isBusy;

  const _UserTile({
    required this.user,
    required this.isFollowingTab,
    required this.onTap,
    this.isBusy = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(color: ConstColor.white, borderRadius: BorderRadius.circular(14.r)),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24.r),
            child: AppImage(path: user.image, width: 46.w, height: 46.h, fit: BoxFit.cover),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(title: user.name,     textSize: 14.sp, fontWeight: FontWeight.w600, textColor: ConstColor.black, maxLine: 1),
                SizedBox(height: 2.h),
                CustomText(title: user.username, textSize: 12.sp, textColor: ConstColor.grey,  maxLine: 1),
              ],
            ),
          ),
          SizedBox(
            width: 96.w,
            height: 36.h,
            child: Builder(builder: (context) {
              // ─── ERROR FIXED: Explicitly read the observable before short-circuit logic ───
              final bool isFollowing = user.isFollowing;

              final showFollowing = isFollowingTab || isFollowing;

              return CustomElevatedButton(
                onPressed: onTap,
                isLoading: isBusy,
                loaderColor: showFollowing ? ConstColor.primaryColor : null,
                height: 36,
                width: 96,
                top: 0,
                buttonBorderRadius: 20,
                color: showFollowing ? ConstColor.boxColor : ConstColor.primaryColor,
                child: CustomText(
                  title: showFollowing ? ConstString.followingLabel : ConstString.follow,
                  textSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  textColor: showFollowing ? ConstColor.grey : ConstColor.white,
                  maxLine: 1,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
