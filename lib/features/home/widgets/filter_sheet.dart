import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/shared/widget/CustomElevatedButton/custom_elevated_button.dart';

void showFilterSheet() {
  showModalBottomSheet(
    context: appRouter.navigatorKey.currentContext!,
    builder: (_) => const _FilterSheet(),
    backgroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
    ),
    isScrollControlled: true,
  );
}

class _FilterSheet extends StatefulWidget {
  const _FilterSheet();

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  String? selectedCity;
  double radius = 40;
  bool isDropdownOpen = false;
  bool isApplying = false;

  final List<String> cities = [
    'London',
    'Birmingham',
    'Manchester',
    'Glasgow',
    'Leeds',
    'Liverpool',
  ];

  final List<String> feelingFilters = ['Quiet', 'Easy Going', 'Social', 'Lively'];
  int selectedFeeling = 1;

  final List<String> meetFilters = ['Everyone', 'Women', 'Men'];
  int selectedMeet = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 32.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                title: ConstString.filter,
                textSize: 20.sp,
                fontWeight: FontWeight.w700,
                textColor: ConstColor.black,
                maxLine: 1,
                fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
              ),
              GestureDetector(
                onTap: appRouter.maybePop,
                child: Icon(Icons.close, size: 22.sp, color: ConstColor.black),
              ),
            ],
          ),
          SizedBox(height: 20.h),

          CustomText(
            title: ConstString.city,
            textSize: 14.sp,
            fontWeight: FontWeight.w600,
            textColor: ConstColor.black,
            maxLine: 1,
            fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
          ),
          SizedBox(height: 10.h),

          GestureDetector(
            onTap: () => setState(() => isDropdownOpen = !isDropdownOpen),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
              decoration: BoxDecoration(
                color: ConstColor.boxColor,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: CustomText(
                      title: selectedCity ?? ConstString.selectCity,
                      textSize: 15.sp,
                      textColor: selectedCity != null ? ConstColor.black : ConstColor.grey,
                      maxLine: 1,
                    ),
                  ),
                  Icon(
                    isDropdownOpen
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    size: 20.sp,
                    color: ConstColor.grey,
                  ),
                ],
              ),
            ),
          ),

          if (isDropdownOpen)
            Container(
              margin: EdgeInsets.only(top: 4.h),
              decoration: BoxDecoration(
                color: ConstColor.white,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: ConstColor.borderColor),
                boxShadow: [
                  BoxShadow(color: Colors.black.withAlpha(15), blurRadius: 8),
                ],
              ),
              child: Column(
                children: cities
                    .map(
                      (city) => GestureDetector(
                    onTap: () => setState(() {
                      selectedCity = city;
                      isDropdownOpen = false;
                    }),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                      child: Row(
                        children: [
                          Expanded(
                            child: CustomText(
                              title: city,
                              textSize: 14.sp,
                              textColor: ConstColor.black,
                              maxLine: 1,
                            ),
                          ),
                          if (selectedCity == city)
                            Icon(Icons.check, size: 16.sp, color: ConstColor.primaryColor),
                        ],
                      ),
                    ),
                  ),
                )
                    .toList(),
              ),
            ),

          SizedBox(height: 20.h),

          CustomText(
            title: ConstString.radius,
            textSize: 14.sp,
            fontWeight: FontWeight.w600,
            textColor: ConstColor.black,
            maxLine: 1,
          ),
          SizedBox(height: 8.h),

          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: ConstColor.primaryColor,
              inactiveTrackColor: ConstColor.borderColor,
              thumbColor: ConstColor.primaryColor,
              overlayColor: ConstColor.primaryColor.withAlpha(30),
              trackHeight: 4.h,
              thumbShape: RoundSliderThumbShape(enabledThumbRadius: 11.r),
            ),
            child: Slider(
              value: radius,
              min: 1,
              max: 100,
              onChanged: (val) => setState(() => radius = val),
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  title: '${radius.toInt()}km',
                  textSize: 13.sp,
                  textColor: ConstColor.grey,
                  maxLine: 1,
                ),
                CustomText(
                  title: ConstString.radius100km,
                  textSize: 13.sp,
                  textColor: ConstColor.grey,
                  maxLine: 1,
                ),
              ],
            ),
          ),
          SizedBox(height: 24.h),

          Align(
            alignment: Alignment.centerRight,
            child: CustomElevatedButton(
              onPressed: () async {
                if (isApplying) return;
                setState(() => isApplying = true);
                await DemoApi.call(); // TODO(API): fetch plans with applied filters
                if (!mounted) return;
                setState(() => isApplying = false);
                appRouter.getBack();
              },
              isLoading: isApplying,
              gradient: [ConstColor.primaryDeepColor, ConstColor.primaryColor],
              height: 44,
              width: 110,
              top: 0,
              buttonBorderRadius: 30,
              child: CustomText(
                title: ConstString.apply,
                textSize: 15.sp,
                fontWeight: FontWeight.w600,
                textColor: ConstColor.white,
                maxLine: 1,
              ),
            ),
          ),
          SizedBox(height: 28.h),
        ],
      ),
    );
  }
}