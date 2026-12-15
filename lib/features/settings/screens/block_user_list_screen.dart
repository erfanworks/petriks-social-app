import 'package:petriks_flutter_app/shared/widget/AppLoader/app_loader.dart';
import 'package:petriks_flutter_app/shared/widget/BlockService/block_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:petriks_flutter_app/features/settings/cubit/block_user_list_cubit.dart';
import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/shared/widget/AppImage/app_image.dart';
import 'package:petriks_flutter_app/shared/widget/GlobalAppBar/global_app_bar.dart';

@RoutePage()
class BlockUserListScreen extends StatelessWidget {
  const BlockUserListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CubitScope<BlockUserListCubit, int>(
      create: BlockUserListCubit.new,
      builder: (context, c, _) {
        return Scaffold(
      backgroundColor: ConstColor.backgroundColor,
      appBar: GlobalAppBar(title: ConstString.blockUserTitle, showBack: true),
      body: c.isLoading
          ? const AppScreenLoader()
          : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 8.h),
              child: CustomText(
                title:
                    '${ConstString.currentlyBlocked} (${c.blockedUsers.length})',
                textSize: 13.sp,
                textColor: ConstColor.grey,
                maxLine: 1,
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemCount: c.blockedUsers.length,
                separatorBuilder: (_, __) => SizedBox(height: 10.h),
                itemBuilder: (_, i) =>
                    _BlockedTile(user: c.blockedUsers[i], controller: c),
              ),
            ),
          ],
        ),
    );
      },
    );
  }
}

class _BlockedTile extends StatelessWidget {
  final BlockedUserModel user;
  final BlockUserListCubit controller;

  const _BlockedTile({required this.user, required this.controller});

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
              path: user.image,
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
                  title: user.name,
                  textSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  textColor: ConstColor.black,
                  maxLine: 1,
                  fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
                ),
                SizedBox(height: 2.h),
                CustomText(
                  title: '${ConstString.blockedSince}${user.blockedSince}',
                  textSize: 12.sp,
                  textColor: ConstColor.grey,
                  maxLine: 1,
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => controller.onUnblockTap(user),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                border: Border.all(color: ConstColor.primaryColor),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: CustomText(
                title: ConstString.unblock,
                textSize: 13.sp,
                fontWeight: FontWeight.w500,
                textColor: ConstColor.primaryColor,
                maxLine: 1,
                fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
