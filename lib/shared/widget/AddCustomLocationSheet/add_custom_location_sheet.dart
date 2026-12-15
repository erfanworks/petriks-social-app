import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:material_ui/material_ui.dart';
import 'package:core_kit/core_kit.dart'
    hide Responsive, ResponsiveDouble, CkScreenUtilExtension;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../CoverRatioHint/cover_ratio_hint.dart';
import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import '../AppImage/app_image.dart';
import '../CustomElevatedButton/custom_elevated_button.dart';
import '../CustomTextFormField/custom_text_form_field.dart';

void showAddCustomLocationSheet({
  required String imagePath,
  required Function(String path) onPickImage,
  required TextEditingController nameController,
  required TextEditingController addressController,
  required TextEditingController subtitleController,
  required bool Function() canAdd,
  required VoidCallback onAdd,
  required int formTick,
  String? title,
  String? buttonTitle,
  StateStreamable<Object?>? listenTo,
  String Function()? imagePathOf,
}) {
  showModalBottomSheet(context: appRouter.navigatorKey.currentContext!, isScrollControlled: true, backgroundColor: Colors.transparent, builder: (_) => AddCustomLocationSheet(
      imagePath: imagePath,
      onPickImage: onPickImage,
      nameController: nameController,
      addressController: addressController,
      subtitleController: subtitleController,
      canAdd: canAdd,
      onAdd: onAdd,
      formTick: formTick,
      title: title,
      buttonTitle: buttonTitle,
      listenTo: listenTo,
      imagePathOf: imagePathOf,
    ));
}

class AddCustomLocationSheet extends StatelessWidget {
  final String imagePath;
  final Function(String path) onPickImage;
  final TextEditingController nameController;
  final TextEditingController addressController;
  final TextEditingController subtitleController;
  final bool Function() canAdd;
  final VoidCallback onAdd;
  final int formTick;
  final String? title;
  final String? buttonTitle;

  /// The cubit that owns the form. The GetX version observed `RxString imagePath`
  /// and `RxInt formTick` with `Obx`; here the sheet rebuilds whenever
  /// [listenTo] emits and reads the live value through [imagePathOf].
  final StateStreamable<Object?>? listenTo;
  final String Function()? imagePathOf;

  String get _imagePath => imagePathOf?.call() ?? imagePath;

  Widget _reactive(Widget Function() builder) {
    final bloc = listenTo;
    if (bloc == null) return builder();
    return StreamBuilder<Object?>(
      stream: bloc.stream,
      builder: (_, _) => builder(),
    );
  }

  const AddCustomLocationSheet({
    super.key,
    required this.imagePath,
    required this.onPickImage,
    required this.nameController,
    required this.addressController,
    required this.subtitleController,
    required this.canAdd,
    required this.onAdd,
    required this.formTick,
    this.title,
    this.buttonTitle,
    this.listenTo,
    this.imagePathOf,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      child: Container(
        padding: EdgeInsets.fromLTRB(
          20.w,
          16.h,
          20.w,
          24.h + MediaQuery.of(context).padding.bottom,
        ),
        decoration: BoxDecoration(
          color: ConstColor.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: ConstColor.borderColor,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 20.h),

              CustomText(
                title: title ?? ConstString.addCustomLocation,
                textSize: 18.sp,
                fontWeight: FontWeight.w700,
                textColor: ConstColor.black,
                maxLine: 1,
              ),
              SizedBox(height: 16.h),

              // ── Image picker ──
              _reactive(() => GestureDetector(
                  onTap: () async {
                    final picked = await ImagePicker().pickImage(
                      source: ImageSource.gallery,
                    );
                    if (picked != null) onPickImage(picked.path);
                  },
                  child: Container(
                    width: double.infinity,
                    height: 140.h,
                    decoration: BoxDecoration(
                      color: ConstColor.boxColor,
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(color: ConstColor.borderColor),
                    ),
                    child: _imagePath.isEmpty
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add_a_photo_outlined,
                                color: ConstColor.primaryColor,
                                size: 26.sp,
                              ),
                              SizedBox(height: 6.h),
                              CustomText(
                                title: ConstString.uploadPlaceImage,
                                textSize: 13.sp,
                                textColor: ConstColor.grey,
                                maxLine: 1,
                              ),
                            ],
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(14.r),
                            child: AppImage(
                              filePath: _imagePath,
                              width: double.infinity,
                              height: 140.h,
                              fit: BoxFit.cover,
                            ),
                          ),
                  ),
                )),
              const CoverRatioHint(ratio: '5:2', size: '1200 × 480 px'),
              SizedBox(height: 14.h),

              CustomTextFormField(
                backgroundColor: ConstColor.boxColor,
                fromTitle: ConstString.placeName,
                textController: nameController,
                hintText: const SizedBox.shrink(),
              ),
              SizedBox(height: 12.h),

              CustomTextFormField(
                backgroundColor: ConstColor.boxColor,
                fromTitle: ConstString.placeAddress,
                textController: addressController,
                hintText: const SizedBox.shrink(),
              ),
              SizedBox(height: 12.h),

              CustomTextFormField(
                backgroundColor: ConstColor.boxColor,
                fromTitle: ConstString.placeSubtitleOptional,
                textController: subtitleController,
                hintText: const SizedBox.shrink(),
              ),
              SizedBox(height: 20.h),

              _reactive(() {
                return CustomElevatedButton(
                  onPressed: canAdd()
                      ? () {
                          onAdd();
                          appRouter.getBack();
                        }
                      : null,
                  height: 50,
                  top: 0,
                  buttonBorderRadius: 30,
                  gradient: const [
                    ConstColor.primaryDeepColor,
                    ConstColor.primaryColor,
                  ],
                  child: CustomText(
                    title: buttonTitle ?? ConstString.addLocation,
                    textSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    textColor: Colors.white,
                    maxLine: 1,
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
