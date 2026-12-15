import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import '../text/custom_text.dart';

class MediaPickerBottomSheet {
  static Future<void> show({
    required VoidCallback onGallery,
    required VoidCallback onCamera,
    String title = "Select Image Source",
  }) async {
    await showModalBottomSheet(context: appRouter.navigatorKey.currentContext!, isScrollControlled: true, backgroundColor: Colors.transparent, builder: (_) => Builder(
        builder: (context) {
          final bottomPad = MediaQuery.of(context).padding.bottom;
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20.r),
                topRight: Radius.circular(20.r),
              ),
            ),
            child: Material(
              type: MaterialType.transparency,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 12.h),
                    width: 40.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  CustomText(
                    title: title,
                    textSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 8.h),

                  ListTile(
                    leading: Icon(Icons.camera_alt,
                        size: 28.sp, color: ConstColor.primaryColor),
                    title: CustomText(
                      title: "Camera",
                      textSize: 16.sp,
                      fontWeight: FontWeight.w400,
                    ),
                    onTap: () async {
                      Navigator.of(context, rootNavigator: true).pop();
                      await Future.delayed(const Duration(milliseconds: 350));
                      try {
                        onCamera();
                      } catch (e) {
                        debugPrint("Error opening camera: $e");
                      }
                    },
                  ),

                  ListTile(
                    leading: Icon(Icons.photo_library,
                        size: 28.sp, color: ConstColor.primaryColor),
                    title: CustomText(
                      title: "Gallery",
                      textSize: 16.sp,
                      fontWeight: FontWeight.w400,
                    ),
                    onTap: () async {
                      Navigator.of(context, rootNavigator: true).pop();
                      await Future.delayed(const Duration(milliseconds: 350));
                      try {
                        onGallery();
                      } catch (e) {
                        debugPrint("Error opening gallery: $e");
                      }
                    },
                  ),

                  SizedBox(height: 10.h + bottomPad),
                ],
              ),
            ),
          );
        },
      ));
  }
}
