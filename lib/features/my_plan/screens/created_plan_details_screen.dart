import 'package:petriks_flutter_app/config/bloc/shared_cubit_scope.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:petriks_flutter_app/features/my_plan/cubit/my_plan_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petriks_flutter_app/features/my_plan/cubit/created_plan_details_cubit.dart';
import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:core_kit/core_kit.dart'
    hide Responsive, ResponsiveDouble, CkScreenUtilExtension;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/shared/widget/AppImage/app_image.dart';
import 'package:petriks_flutter_app/shared/widget/app_snack_bar/app_snack_bar.dart';
import 'package:petriks_flutter_app/shared/widget/AppDialog/app_confirm_dialog.dart';
import 'package:petriks_flutter_app/shared/widget/AppDialog/app_dialog.dart';
import 'package:petriks_flutter_app/shared/widget/CustomElevatedButton/custom_elevated_button.dart';
import 'package:petriks_flutter_app/shared/widget/GlobalAppBar/global_app_bar.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/shared/widget/AppLoader/app_loader.dart';

class PlanDetailHeader extends StatelessWidget {
  const PlanDetailHeader({super.key, required this.plan, this.statusTag});

  final PlanModel plan;
  final String? statusTag;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
            child: AppImage(
              path: plan.image,
              width: double.infinity,
              height: 160.h,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(14.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: CustomText(
                        title: plan.title,
                        textSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        textColor: ConstColor.black,
                        maxLine: 1,
                        fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
                      ),
                    ),
                    if (statusTag != null)
                      _StatusTag(label: statusTag!)
                    else
                      _FreeEntryTag(),
                  ],
                ),
                SizedBox(height: 6.h),
                _DetailRow(
                  icon: 'assets/icons/ic_location_pin.svg',
                  label: plan.location,
                ),
                _DetailRow(
                  icon: 'assets/icons/ic_calendar.svg',
                  label: plan.date,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        'assets/icons/ic_chill.svg',
                        width: 12.r,
                        height: 12.r,
                        colorFilter: const ColorFilter.mode(
                          ConstColor.primaryColor,
                          BlendMode.srcIn,
                        ),
                      ),
                      SizedBox(width: 3.w),
                      CustomText(
                        title: plan.vibe,
                        textSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        textColor: ConstColor.primaryColor,
                        maxLine: 1,
                      ),
                    ],
                  ),
                ),
                _DetailRow(
                  icon: 'assets/icons/language_icon.svg',
                  label: plan.language,
                ),
                _DetailRow(
                  icon: 'assets/icons/person_group_icon.svg',
                  label: plan.type,
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    _StackedAvatars(),
                    SizedBox(width: 8.w),
                    CustomText(
                      title: '${plan.joined}/${plan.total} JOINED',
                      textSize: 11.sp,
                      fontWeight: FontWeight.w700,
                      textColor: ConstColor.primaryColor,
                      maxLine: 1,
                    ),
                    const Spacer(),
                    _InviteSmallButton(),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Created Plan Details Screen
@RoutePage()
class CreatedPlanDetailsScreen extends StatelessWidget {
  const CreatedPlanDetailsScreen({super.key, this.plan, this.myPlanCubit});

  /// Route arg (GetX `arguments: plan`).
  final PlanModel? plan;

  /// Shared MyPlanCubit from the My Plan tab (GetX `Get.find<MyPlanController>`).
  final MyPlanCubit? myPlanCubit;

  @override
  Widget build(BuildContext context) {
    return CubitScope<CreatedPlanDetailsCubit, int>(
      create: () => CreatedPlanDetailsCubit(planArg: plan),
      builder: (context, detailsCubit, _) {
        return SharedCubitScope<MyPlanCubit, int>(
          cubit: myPlanCubit,
          create: MyPlanCubit.new,
          builder: (context, c, _) {
            final plan = detailsCubit.plan;

    if (plan == null) {
      return const Scaffold(body: AppScreenLoader());
    }

    if (detailsCubit.isLoading) {
      return Scaffold(
        backgroundColor: ConstColor.backgroundColor,
        appBar: GlobalAppBar(title: ConstString.planDetails),
        body: const AppScreenLoader(),
      );
    }

    return Scaffold(
      backgroundColor: ConstColor.backgroundColor,
      appBar: GlobalAppBar(title: ConstString.planDetails),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              // padding: EdgeInsets.symmetric(vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 420.h,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                      AppImage(
                        path: 'assets/images/party_place_img.jpg',
                        width: double.infinity,
                        height: 200.h,
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        top: 8.h,
                        left: 10.w,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 3.h,
                          ),
                          decoration: BoxDecoration(
                            color: ConstColor.white,
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset("assets/icons/world_icon.svg"),
                              const SizedBox(width: 5),
                              CustomText(
                                title: ConstString.publicLabel,
                                textColor: ConstColor.primaryColor,
                                textSize: 10.sp,
                                fontWeight: FontWeight.w700,
                                maxLine: 1,
                              ),
                            ],
                          ),
                        ),
                      ),

                      Positioned(
                        top: 145.h,
                        left: 16.w,
                        right: 16.w,
                        child: Container(
                          padding: EdgeInsets.all(16.r),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(24.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withAlpha(20),
                                blurRadius: 12,
                                offset: Offset(0, 4.h),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CustomText(
                                    title: ConstString.hangOutPark,
                                    textColor: ConstColor.black,
                                    textSize: 20.sp,
                                    fontWeight: FontWeight.w700,
                                    maxLine: 1,
                                  ),
                                  _PillBadge(
                                    label: ConstString.freeEntry,
                                    bgColor: const Color(0xFFEDE9FF),
                                    textColor: ConstColor.primaryColor,
                                  ),
                                ],
                              ),
                              SizedBox(height: 10.h),
                              _DetailRow(
                                icon: "assets/icons/location_icon.svg",
                                label: 'Hyde Park, London',
                              ),
                              SizedBox(height: 6.h),
                              Row(
                                children: [
                                  Icon(
                                    Icons.calendar_today_outlined,
                                    size: 13.sp,
                                    color: ConstColor.primaryDeepColor,
                                  ),
                                  SizedBox(width: 6.w),
                                  CustomText(
                                    title: 'Saturday, 24 June',
                                    textColor: ConstColor.grey,
                                    textSize: 12.sp,
                                    maxLine: 1,
                                  ),
                                  SizedBox(width: 10.w),
                                  _PillBadge(
                                    label: '👥 Chill Vibe',
                                    bgColor: const Color(0xFFEDE9FF),
                                    textColor: ConstColor.primaryColor,
                                  ),
                                ],
                              ),
                              SizedBox(height: 6.h),
                              _DetailRow(
                                icon: "assets/icons/language_icon.svg",
                                label: 'English',
                              ),
                              SizedBox(height: 6.h),
                              Row(
                                children: [
                                  SvgPicture.asset(
                                      width: 14.w,
                                      height: 14.h,
                                      "assets/icons/male_icon.svg"),
                                  SizedBox(width: 6.w),
                                  CustomText(
                                    title: "Male (20-25)",
                                    textColor: ConstColor.textColor,
                                    textSize: 12.sp,
                                    maxLine: 1,
                                  ),
                                ],
                              ),
                              SizedBox(height: 6.h),
                              _DetailRow(
                                icon: "assets/icons/person_group_icon.svg",
                                label: 'Group Plan',
                              ),
                              SizedBox(height: 12.h),
                              Row(
                                children: [
                                  GestureDetector(
                                    behavior: HitTestBehavior.opaque,
                                    onTap: detailsCubit.showJoinedParticipants,
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        _SmallAvatarStack(),
                                        SizedBox(width: 8.w),
                                        CustomText(
                                          title: '3/6 REQUESTED',
                                          textColor: ConstColor.primaryColor,
                                          textSize: 12.sp,
                                          fontWeight: FontWeight.w600,
                                          maxLine: 1,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Spacer(),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: _InviteButton(),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                  _SectionPad(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _SectionTitle(
                          title: '${ConstString.requestedParticipants} (2/6)',
                        ),
                        SizedBox(height: 10.h),
                        ...[
                          {
                            'name': 'Alex Rivera',
                            'img': 'assets/images/onboarding5_img.jpg',
                          },
                          {
                            'name': 'Marcus Chen',
                            'img': 'assets/images/onboarding2_img.jpg',
                          },
                          {
                            'name': 'Petris',
                            'img': 'assets/images/onboarding1_img.jpg',
                          },
                        ].map(
                          (p) =>
                              _ParticipantRow(name: p['name']!, img: p['img']!),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20.h),

                  _SectionPad(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _SectionTitle(title: ConstString.pollResult),
                        SizedBox(height: 16.h),
                        _PollSection(
                          title: ConstString.timePoll,
                          subtitle: 'Leading choice for Sunday',
                          options: [
                            {'label': 'Sunday 4:00 PM', 'percent': 0.85},
                            {'label': 'Sunday 5:00 PM', 'percent': 0.15},
                          ],
                        ),
                        SizedBox(height: 20.h),
                        _PollSection(
                          title: ConstString.placePoll,
                          subtitle: 'Leading choice for Serpentine Lake',
                          options: [
                            {'label': 'Serpentine Lake', 'percent': 0.85},
                            {'label': "Regent's Park", 'percent': 0.15},
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10.h),

                  // Vote & Lock Settings
                  _SectionPad(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _SectionTitle(title: ConstString.voteLockSettings),
                        SizedBox(height: 12.h),
                        _ToggleRow(
                            icon: Icons.lock_outline,
                            label: ConstString.enableAutoLock,
                            value: c.autoLock,
                            onChanged: (v) { c.autoLock = v; c.notify(); },
                          ),
                        SizedBox(height: 10.h),
                        CustomText(
                          title: ConstString.setTime,
                          textSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          textColor: ConstColor.black,
                          maxLine: 1,
                        ),
                        SizedBox(height: 8.h),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 14.w,
                            vertical: 12.h,
                          ),
                          decoration: BoxDecoration(
                            color: ConstColor.backgroundColor,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                'assets/icons/clock_icon.svg',
                                width: 16.r,
                                height: 16.r,
                                colorFilter: const ColorFilter.mode(
                                  ConstColor.primaryColor,
                                  BlendMode.srcIn,
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Expanded(
                                child: CustomText(
                                  title: 'Today, 11:59 PM',
                                  textSize: 16.sp,
                                  textColor: ConstColor.black,
                                  fontWeight: FontWeight.w600,
                                  maxLine: 1,
                                ),
                              ),
                              // Icon(
                              //   Icons.edit_outlined,
                              //   size: 19.r,
                              //   color: ConstColor.black,
                              // ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10.h),

                  // Plan Group Chat preview
                  _SectionPad(
                    child: Row(
                      children: [
                        Container(
                          width: 48.r,
                          height: 48.r,
                          decoration: BoxDecoration(
                            color: ConstColor.primaryColor.withAlpha(20),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              'assets/icons/message_icon.svg',
                              width: 20.r,
                              height: 20.r,
                              colorFilter: const ColorFilter.mode(
                                ConstColor.primaryColor,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                title: ConstString.planGroupChat,
                                textSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                textColor: ConstColor.black,
                                maxLine: 1,
                              ),
                              CustomText(
                                title: 'Marcus: I can bring th...',
                                textSize: 12.sp,
                                textColor: ConstColor.textColor,
                                maxLine: 1,
                              ),
                            ],
                          ),
                        ),
                        CustomElevatedButton(
                          top: 0,
                          width: 100,
                          height: 36,
                          onPressed: () => appRouter.push(DirectChatRoute()),
                          color: ConstColor.primaryColor,
                          buttonBorderRadius: 20,
                          child: CustomText(
                            title: ConstString.openChat,
                            textSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            textColor: Colors.white,
                            maxLine: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 56.h),
                ],
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.fromLTRB(
              16.w,
              0,
              16.w,
              5.h + MediaQuery.of(context).padding.bottom,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomElevatedButton(
                  top: 0,
                  onPressed: c.goToEditPlan,
                  gradient: [ConstColor.primaryDeepColor, ConstColor.primaryColor],
                  buttonBorderRadius: 30,
                  child: CustomText(
                    title: ConstString.editPlan,
                    textSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    textColor: Colors.white,
                    maxLine: 1,
                  ),
                ),
                CustomElevatedButton(
                  top: 10,
                  onPressed: () {
                    AppDialog.show(
                      title: "Delete plan",
                      message: "Are you sure you want to delete this plan? This action cannot be undone.",
                      icon: Icons.delete,
                      iconBackgroundColor: Colors.red,
                      primaryButtonText: "Delete",
                      primaryButtonColor: Colors.red,
                      secondaryButtonText: "Cancel",
                      onPrimaryTap: () async {
                        appRouter.getBack(); // close dialog
                        await AppLoadingOverlay.run(() => DemoApi.call()); // TODO(API): delete plan
                        if (detailsCubit.isClosed) return;
                        appRouter.getBack(); // close details screen
                        AppSnackBar.success("Plan deleted successfully.");
                      },
                      onSecondaryTap: () => appRouter.getBack(),
                    );
                  },
                  isOutLined: true,
                  outLineColour: Colors.red,
                  borderColor: Colors.red,
                  elevation: 0,
                  buttonBorderRadius: 30,
                  child: CustomText(
                    title: "Delete Plan",
                    textSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    textColor: Colors.red,
                    maxLine: 1,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
          },
        );
      },
    );
  }
}

// Reusable sub-widgets

class _SectionPad extends StatelessWidget {
  const _SectionPad({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: child,
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) => CustomText(
    title: title,
    textSize: 18.sp,
    fontWeight: FontWeight.w600,
    textColor: ConstColor.black,
    maxLine: 1,
  );
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.icon, required this.label, this.trailing});

  final String icon, label;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Row(
        children: [
          SvgPicture.asset(
            icon,
            width: 13.r,
            height: 13.r,
            colorFilter: const ColorFilter.mode(
              ConstColor.primaryDeepColor,
              BlendMode.srcIn,
            ),
          ),
          SizedBox(width: 5.w),
          Expanded(
            child: CustomText(
              title: label,
              textSize: 12.sp,
              textColor: ConstColor.grey,
              fontWeight: FontWeight.w500,
              maxLine: 1,
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

class _ParticipantRow extends StatefulWidget {
  const _ParticipantRow({required this.name, required this.img});

  final String name, img;

  @override
  State<_ParticipantRow> createState() => _ParticipantRowState();
}

class _ParticipantRowState extends State<_ParticipantRow> {

  bool isApproved = false;
  bool isApproving = false;

  Future<void> _approve() async {
    if (isApproving) return;
    setState(() => isApproving = true);
    await DemoApi.call(); // TODO(API): approve participant
    if (!mounted) return;
    setState(() {
      isApproving = false;
      isApproved = true;
    });
  }

  void _confirmDontApprove() {
    AppConfirmDialog.show(
      title: "Don't Approve?",
      message:
          "Remove approval for ${widget.name}? They will go back to requested participants.",
      confirmText: "Don't Approve",
      icon: Icons.person_remove_alt_1_rounded,
      onConfirm: () async {
        await AppLoadingOverlay.run(() => DemoApi.call()); // TODO(API): remove participant approval
        if (!mounted) return;
        setState(() => isApproved = false);
        AppSnackBar.message("${widget.name}'s approval removed");
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: ConstColor.boxColor,
        border: Border.all(color: ConstColor.borderColor, width: 1),
        borderRadius: BorderRadius.circular(32.r),
      ),
      child: Row(
        children: [
          ClipOval(
            child: AppImage(
              path: widget.img,
              width: 40.r,
              height: 40.r,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 10.w),

          Expanded(
            child: CustomText(
              title: widget.name,
              textSize: 14.sp,
              fontWeight: FontWeight.w500,
              textColor: ConstColor.black,
              maxLine: 1,
            ),
          ),

          GestureDetector(
            onTap: isApproved ? null : _approve,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: EdgeInsets.symmetric(
                horizontal: 15.w,
                vertical: 6.h,
              ),
              decoration: BoxDecoration(
                color: isApproved
                    ? const Color(0xFFE8F7EE)
                    : ConstColor.white,
                borderRadius: BorderRadius.circular(30.r),
                border: Border.all(
                  color: isApproved
                      ? const Color(0xFF22C55E)
                      : const Color(0xFF6C63FF),
                  width: 1.2,
                ),
                boxShadow: isApproved
                    ? [
                  BoxShadow(
                    color: const Color(0xFF22C55E).withAlpha(40),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ]
                    : [],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Opacity(
                    opacity: isApproving ? 0 : 1,
                    child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      if (isApproved) ...[
                        Icon(
                          Icons.check_circle,
                          color: const Color(0xFF16A34A),
                          size: 14.sp,
                        ),
                        SizedBox(width: 4.w),
                      ],

                      CustomText(
                        title: isApproved ? "Approved" : "Approve",
                        textSize: 10.sp,
                        fontWeight: FontWeight.w600,
                        textColor: isApproved
                            ? const Color(0xFF15803D)
                            : ConstColor.primaryColor,
                        maxLine: 1,
                      ),
                    ],
                  ),
                  ),
                  if (isApproving)
                    AppButtonLoader(
                      color: ConstColor.primaryColor,
                      dotSize: 5.r,
                    ),
                ],
              ),
            ),
          ),

          if (isApproved) ...[
            SizedBox(width: 6.w),
            GestureDetector(
              onTap: _confirmDontApprove,
              child: Container(
                width: 28.r,
                height: 28.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.all(color: Colors.red.withAlpha(120), width: 1.2),
                ),
                child: Icon(Icons.close_rounded, size: 14.r, color: Colors.red),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _PollSection extends StatelessWidget {
  const _PollSection({
    required this.title,
    required this.subtitle,
    required this.options,
  });

  final String title, subtitle;
  final List<Map<String, dynamic>> options;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          title: title,
          textSize: 18.sp,
          fontWeight: FontWeight.w600,
          textColor: ConstColor.black,
          maxLine: 1,
        ),
        CustomText(
          title: subtitle,
          textSize: 14.sp,
          textColor: ConstColor.textColor,
          maxLine: 1,
        ),
        SizedBox(height: 10.h),
        ...options.map(
          (o) => _PollBar(
            label: o['label'] as String,
            percent: o['percent'] as double,
          ),
        ),
      ],
    );
  }
}

class _PollBar extends StatelessWidget {
  const _PollBar({required this.label, required this.percent});

  final String label;
  final double percent;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                title: label,
                textSize: 14.sp,
                textColor: ConstColor.black,
                fontWeight: FontWeight.w500,
                maxLine: 1,
              ),
              CustomText(
                title: '${(percent * 100).toInt()}%',
                textSize: 14.sp,
                fontWeight: FontWeight.w700,
                textColor: ConstColor.primaryColor,
                maxLine: 1,
              ),
            ],
          ),
          SizedBox(height: 4.h),
          ClipRRect(
            borderRadius: BorderRadius.circular(4.r),
            child: LinearProgressIndicator(
              value: percent,
              minHeight: 6.h,
              backgroundColor: ConstColor.borderColor,
              valueColor: const AlwaysStoppedAnimation(ConstColor.primaryColor),
            ),
          ),
        ],
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: ConstColor.backgroundColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18.r, color: ConstColor.primaryColor),
          SizedBox(width: 10.w),
          Expanded(
            child: CustomText(
              title: label,
              textSize: 16.sp,
              fontWeight: FontWeight.w500,
              textColor: ConstColor.black,
              maxLine: 1,
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: ConstColor.primaryColor,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ],
      ),
    );
  }
}

class _StackedAvatars extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 50.w,
      height: 26.h,
      child: Stack(
        children: List.generate(
          2,
          (i) => Positioned(
            left: (i * 16).w,
            child: ClipOval(
              child: AppImage(
                path: 'assets/images/avatar_${i + 1}.png',
                width: 26.r,
                height: 26.r,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FreeEntryTag extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
    decoration: BoxDecoration(
      color: ConstColor.primaryColor.withAlpha(15),
      borderRadius: BorderRadius.circular(20.r),
      border: Border.all(
        color: ConstColor.primaryColor.withAlpha(60),
        width: 1,
      ),
    ),
    child: CustomText(
      title: ConstString.freeEntry,
      textSize: 10.sp,
      fontWeight: FontWeight.w600,
      textColor: ConstColor.primaryColor,
      maxLine: 1,
    ),
  );
}

class _StatusTag extends StatelessWidget {
  const _StatusTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
    decoration: BoxDecoration(
      color: const Color(0xFFFFEDD5),
      borderRadius: BorderRadius.circular(20.r),
    ),
    child: CustomText(
      title: label,
      textSize: 10.sp,
      fontWeight: FontWeight.w700,
      textColor: const Color(0xFFEA8C00),
      maxLine: 1,
    ),
  );
}

class _InviteSmallButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
    decoration: BoxDecoration(
      color: ConstColor.primaryColor.withAlpha(15),
      borderRadius: BorderRadius.circular(20.r),
      border: Border.all(
        color: ConstColor.primaryColor.withAlpha(60),
        width: 1,
      ),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(
          'assets/icons/ic_invite.svg',
          width: 12.r,
          height: 12.r,
          colorFilter: const ColorFilter.mode(
            ConstColor.primaryColor,
            BlendMode.srcIn,
          ),
        ),
        SizedBox(width: 4.w),
        CustomText(
          title: ConstString.invite,
          textSize: 11.sp,
          fontWeight: FontWeight.w600,
          textColor: ConstColor.primaryColor,
          maxLine: 1,
        ),
      ],
    ),
  );
}

class _PillBadge extends StatelessWidget {
  final String label;
  final Color bgColor;
  final Color textColor;

  const _PillBadge({
    required this.label,
    required this.bgColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: ConstColor.primaryDeepColor.withAlpha(40),
          width: 1.5,
        ),
      ),
      child: CustomText(
        title: label,
        textColor: textColor,
        textSize: 12.sp,
        fontWeight: FontWeight.w600,
        maxLine: 1,
      ),
    );
  }
}

class _SmallAvatarStack extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 58.w,
      height: 26.h,
      child: Stack(
        children: [
          // Avatar 1
          Positioned(
            left: 0,
            child: _CircleAvatar(path: 'assets/images/onboarding5_img.jpg'),
          ),
          // Avatar 2
          Positioned(
            left: 15.w,
            child: _CircleAvatar(path: 'assets/images/onboarding3_img.jpg'),
          ),
          // +1 count badge
          Positioned(
            left: 30.w,
            child: Container(
              width: 28.w,
              height: 28.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: ConstColor.primaryColor,
                border: Border.all(color: Colors.white, width: 1.5.w),
              ),
              child: Center(
                child: CustomText(
                  title: '+1',
                  textColor: Colors.white,
                  textSize: 9.sp,
                  fontWeight: FontWeight.w700,
                  maxLine: 1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleAvatar extends StatelessWidget {
  final String path;

  const _CircleAvatar({required this.path});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28.w,
      height: 28.h,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 1.5.w),
      ),
      child: ClipOval(
        child: AppImage(
          path: path,
          width: 26.w,
          height: 26.h,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class _InviteButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        appRouter.push(const InviteFriendsListRoute());
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: ConstColor.primaryColor.withAlpha(60),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              'assets/icons/invite_icon.svg',
              width: 12.r,
              height: 12.r,
              colorFilter: const ColorFilter.mode(
                ConstColor.primaryColor,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(width: 4.w),
            CustomText(
              title: ConstString.invite,
              textSize: 11.sp,
              fontWeight: FontWeight.w600,
              textColor: ConstColor.primaryColor,
              maxLine: 1,
            ),
          ],
        ),
      ),
    );
  }
}
