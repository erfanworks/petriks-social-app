import 'package:petriks_flutter_app/features/create_profile/cubit/create_profile_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/widget/CustomElevatedButton/custom_elevated_button.dart';

class StepShell extends StatelessWidget {
  const StepShell({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
    this.onContinue,
    this.continueEnabled = true,
  });

  final String title;
  final String subtitle;
  final Widget child;
  final VoidCallback? onContinue;
  final bool continueEnabled;

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<CreateProfileCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Scrollable area: title + subtitle + content ──
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                CustomText(
                  title: title,
                  textSize: 28.sp,
                  fontWeight: FontWeight.w700,
                  textColor: Colors.black,
                  maxLine: 3,
                  fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
                ),
                SizedBox(height: 6.h),
                // Subtitle
                CustomText(
                  title: subtitle,
                  textSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  textColor: ConstColor.silverGray20,
                  maxLine: 3,
                ),
                SizedBox(height: 20.h),
                // Step content
                child,
              ],
            ),
          ),
        ),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Builder(builder: (context) {
            final enabled = controller.isCurrentStepValid;
            return CustomElevatedButton(
              top: 0,
              onPressed: enabled
                  ? (onContinue ?? controller.onNext)
                  : controller.onNext,
              color: enabled
                  ? ConstColor.primaryColor
                  : ConstColor.primaryColor.withAlpha(100),
              buttonBorderRadius: 30,
              isLoading: controller.isSubmitting,
              child: CustomText(
                title: ConstString.continueA,
                textSize: 16.sp,
                fontWeight: FontWeight.w500,
                textColor: Colors.white,
              ),
            );
          }),
        ),
      ],
    );
  }
}

class SelectableOptionCard extends StatelessWidget {
  const SelectableOptionCard({
    super.key,
    required this.label,
    required this.description,
    required this.iconWidget,
    required this.isSelected,
    required this.onTap,
    this.showSelectedBadge = false,
  });

  final String label;
  final String description;
  final Widget iconWidget;
  final bool isSelected;
  final VoidCallback onTap;
  final bool showSelectedBadge;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: EdgeInsets.only(bottom: 12.h),
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFF6C5CE7).withAlpha(20)
                  : Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF6C5CE7)
                    : Colors.transparent,
                width: 1.5,
              ),
              boxShadow: isSelected
                  ? []
                  : [
                BoxShadow(
                  color: Colors.black.withAlpha(15),
                  blurRadius: 8.r,
                  offset: Offset(0, 2.h),
                ),
              ],
            ),
            child: Row(
              children: [
                // Icon circle
                Container(
                  width: 60.r,
                  height: 60.r,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF6C5CE7)
                        : ConstColor.primaryColor.withAlpha(25),
                    shape: BoxShape.circle,
                  ),
                  child: Center(child: iconWidget),
                ),
                SizedBox(width: 14.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        title: label,
                        textSize: 18.sp,
                        fontWeight: FontWeight.w700,
                        textColor: const Color(0xFF1A1A2E),
                        maxLine: 1,
                        fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
                      ),
                      SizedBox(height: 2.h),
                      CustomText(
                        title: description,
                        textSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        textColor: const Color(0xFF6B6B80),
                        maxLine: 3,
                      ),
                    ],
                  ),
                ),
                if (isSelected)
                  Container(
                    width: 24.r,
                    height: 24.r,
                    decoration: const BoxDecoration(
                      color: Color(0xFF6C5CE7),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.check, color: Colors.white, size: 14.r),
                  ),
              ],
            ),
          ),
          if (isSelected && showSelectedBadge)
            Positioned(
              top: -11,
              right: -10,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 5.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF6C5CE7),
                  borderRadius: BorderRadius.circular(12.r)
                ),
                child: CustomText(
                  title: ConstString.selected,
                  textSize: 11.sp,
                  fontWeight: FontWeight.w600,
                  textColor: Colors.white,
                  maxLine: 1,
                ),
              ),
            ),
        ],
      ),
    );
  }
}