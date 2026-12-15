import 'package:petriks_flutter_app/features/settings/cubit/edit_profile_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:auto_route/auto_route.dart';
import 'dart:io';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/shared/widget/AppImage/app_image.dart';
import 'package:petriks_flutter_app/shared/widget/CustomElevatedButton/custom_elevated_button.dart';
import 'package:petriks_flutter_app/shared/widget/GlobalAppBar/global_app_bar.dart';


@RoutePage()
class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CubitScope<EditProfileCubit, int>(
      create: EditProfileCubit.new,
      builder: (context, c, _) {
        return Scaffold(
      backgroundColor: ConstColor.backgroundColor,
      appBar: GlobalAppBar(title: ConstString.editProfile, showBack: true),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Column(
                      children: [
                        Container(
                            width: 122.r,
                            height: 124.r,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 3.r,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withAlpha(20),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: c.pickedAvatarPath.isEmpty
                                  ? AppImage(
                                      path: 'assets/images/onboarding2_img.jpg',
                                      width: 110.r,
                                      height: 110.r,
                                      fit: BoxFit.cover,
                                    )
                                  : Image.file(
                                      File(c.pickedAvatarPath),
                                      width: 110.r,
                                      height: 110.r,
                                      fit: BoxFit.cover,
                                    ),
                            ),
                          ),
                        SizedBox(height: 12.h),
                        GestureDetector(
                          onTap: c.onAvatarTap,
                          child: CustomText(
                            title: "Change Profile picture",
                            textSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            textColor: ConstColor.primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24.h),
                  _FieldLabel(ConstString.firstName),
                  SizedBox(height: 6.h),
                  _InputTile(
                    icon: Icons.person_outline_rounded,
                    ctrl: c.firstNameController,
                  ),
                  SizedBox(height: 12.h),

                  _FieldLabel(ConstString.lastName),
                  SizedBox(height: 6.h),
                  _InputTile(
                    icon: Icons.person_outline_rounded,
                    ctrl: c.lastNameController,
                  ),
                  SizedBox(height: 12.h),

                  _FieldLabel(ConstString.bio),
                  SizedBox(height: 6.h),
                  _InputTile(
                    icon: Icons.edit_note_rounded,
                    ctrl: c.bioController,
                    maxLines: 4,
                  ),
                  SizedBox(height: 16.h),

                  // Date of Birth
                  _FieldLabel(ConstString.dateOfBirth),
                  SizedBox(height: 6.h),
                  _ReadonlyTile(
                      icon: Icons.calendar_today_outlined,
                      value: c.dateOfBirth,
                      onTap: () => c.onDateOfBirthTap(context),
                    ),
                  SizedBox(height: 16.h),

                  // Age Band
                  _FieldLabel(ConstString.selectAgeBand),
                  SizedBox(height: 10.h),
                  _AgeBandGrid(c: c),
                  SizedBox(height: 16.h),

                  // Location
                  _FieldLabel(ConstString.confirmArea),
                  SizedBox(height: 6.h),
                  _SearchField(c: c),
                  SizedBox(height: 10.h),
                  _MapPlaceholder(),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Icon(
                        Icons.near_me_outlined,
                        size: 14.sp,
                        color: ConstColor.primaryColor,
                      ),
                      SizedBox(width: 6.w),
                      Expanded(
                        child: CustomText(
                            title: c.locationLabel,
                            textSize: 12.sp,
                            textColor: ConstColor.grey,
                            maxLine: 2,
                          ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                ],
              ),
            ),
          ),
          _SaveBtn(c: c),
        ],
      ),
    );
      },
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;

  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return CustomText(
      title: text,
      textSize: 14.sp,
      fontWeight: FontWeight.w600,
      textColor: ConstColor.black,
      maxLine: 1,
      fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
    );
  }
}

class _InputTile extends StatelessWidget {
  final IconData icon;
  final TextEditingController ctrl;
  final int maxLines;

  const _InputTile({
    required this.icon,
    required this.ctrl,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: ConstColor.boxColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        crossAxisAlignment: maxLines > 1 ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(top: maxLines > 1 ? 2.h : 0),
            child: Icon(icon, size: 18.sp, color: ConstColor.textColor),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: TextField(
              controller: ctrl,
              maxLines: maxLines,
              style: TextStyle(
                fontSize: 14.sp,
                color: ConstColor.black,
                fontFamily: 'Roboto',
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                isDense: true,
              ),
              cursorColor: ConstColor.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _ReadonlyTile extends StatelessWidget {
  final IconData icon;
  final String value;
  final VoidCallback onTap;

  const _ReadonlyTile({
    required this.icon,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: ConstColor.boxColor,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18.sp, color: ConstColor.textColor),
            SizedBox(width: 10.w),
            CustomText(
              title: value,
              textSize: 14.sp,
              textColor: ConstColor.black,
              maxLine: 1,
            ),
          ],
        ),
      ),
    );
  }
}

class _AgeBandGrid extends StatelessWidget {
  final EditProfileCubit c;

  const _AgeBandGrid({required this.c});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 10.h,
        crossAxisSpacing: 10.w,
        childAspectRatio: 3.2,
        children: c.ageBands.map((band) {
          final selected = c.selectedAgeBand == band;
          return GestureDetector(
            onTap: () => c.onAgeBandSelected(band),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              decoration: BoxDecoration(
                color: selected
                    ? ConstColor.primaryColor
                    : ConstColor.black.withAlpha(10),
                borderRadius: BorderRadius.circular(30.r),
              ),
              child: Center(
                child: CustomText(
                  title: band,
                  textSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  textColor: selected ? ConstColor.white : ConstColor.grey,
                  maxLine: 1,
                ),
              ),
            ),
          );
        }).toList(),
      );
  }
}

class _SearchField extends StatelessWidget {
  final EditProfileCubit c;

  const _SearchField({required this.c});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: ConstColor.black.withAlpha(10),
        borderRadius: BorderRadius.circular(32.r),
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, size: 18.sp, color: ConstColor.grey),
          SizedBox(width: 10.w),
          Expanded(
            child: TextField(
              controller: c.searchLocationCtrl,
              style: TextStyle(
                fontSize: 14.sp,
                color: ConstColor.black,
                fontFamily: 'Roboto',
              ),
              decoration: InputDecoration(
                hintText: ConstString.searchLocation,
                hintStyle: TextStyle(
                  fontSize: 14.sp,
                  color: ConstColor.grey,
                  fontFamily: 'Roboto',
                ),
                border: InputBorder.none,
                isDense: true,
              ),
              cursorColor: ConstColor.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _MapPlaceholder extends StatelessWidget {
  const _MapPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(14.r),
          child: AppImage(
            path: 'assets/images/map_img.png',
            width: double.infinity,
            height: 160.h,
            fit: BoxFit.cover,
          ),
        ),
        Positioned.fill(
          child: Center(
            child: Icon(
              Icons.location_pin,
              size: 36.sp,
              color: ConstColor.primaryColor,
            ),
          ),
        ),
        Positioned(
          bottom: 10.h,
          right: 10.w,
          child: Container(
            width: 34.w,
            height: 34.h,
            decoration: BoxDecoration(
              color: ConstColor.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: Colors.black.withAlpha(20), blurRadius: 6),
              ],
            ),
            child: Icon(
              Icons.my_location_rounded,
              size: 16.sp,
              color: ConstColor.primaryColor,
            ),
          ),
        ),
      ],
    );
  }
}

class _SaveBtn extends StatelessWidget {
  final EditProfileCubit c;

  const _SaveBtn({required this.c});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        16.w,
        0,
        16.w,
        5.h + MediaQuery.of(context).padding.bottom,
      ),
      color: ConstColor.white,
      child: CustomElevatedButton(
          onPressed: c.onSave,
          isLoading: c.isSaving,
          height: 52,
          top: 0,
          buttonBorderRadius: 30,
          child: CustomText(
                  title: ConstString.save,
                  textSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  textColor: ConstColor.white,
                  maxLine: 1,
                ),
        ),
    );
  }
}
