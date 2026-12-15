import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:petriks_flutter_app/features/ads/cubit/ad_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/widget/AppImage/app_image.dart';

class PartnerLocalOfferCard extends StatelessWidget {
  const PartnerLocalOfferCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CubitScope<AdCubit, int>(
      create: AdCubit.new,
      builder: (context, c, _) {
    return Padding(
        padding: EdgeInsets.only(bottom: 12.h),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: ConstColor.borderColor.withAlpha(80)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                child: CustomText(
                  title: c.partnerLabel,
                  textSize: 11.sp,
                  textColor: ConstColor.grey,
                  fontWeight: FontWeight.w500,
                  maxLine: 1,
                ),
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: AppImage(
                  path: c.partnerImagePath,
                  width: double.infinity,
                  height: 160.h,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 8.h),
            ],
          ),
        ),
      );
      },
    );
  }
}

class BannerAdCard extends StatelessWidget {
  const BannerAdCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CubitScope<AdCubit, int>(
      create: AdCubit.new,
      builder: (context, c, _) {
    return Padding(
        padding: EdgeInsets.only(bottom: 12.h),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: AppImage(
            path: c.bannerImagePath,
            width: double.infinity,
            height: 80.h,
            fit: BoxFit.cover,
          ),
        ),
      );
      },
    );
  }
}