import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:petriks_flutter_app/shared/widget/app_snack_bar/app_snack_bar.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/shared/widget/MediaPickerBottomSheet/media_picker_bottom_sheet.dart';

class VerifyIdCubit extends SafeCubit<int> {
  VerifyIdCubit({this.fromProfile = false}) : super(0) { onInit(); }

  /// Route arg (GetX `Get.arguments['fromProfile']`).
  final bool fromProfile;
  void notify() { if (!isClosed) emit(state + 1); }

  File? selectedIdImage;
  File? selectedPhotoImage;
  final _picker = ImagePicker();
  var isFromProfile = false;
  var isLoading = false;

  void onInit() {
    if (fromProfile) {
      isFromProfile = true;
    }
  }

  bool get hasIdImage    => selectedIdImage != null;
  bool get hasPhotoImage => selectedPhotoImage != null;

  Future<void> pickIdFromGallery() async {
    final xFile = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 85);
    if (xFile != null) {
      selectedIdImage = File(xFile.path);
      notify();
    }
  }

  Future<void> pickPhotoFromCamera() async {
    final xFile = await _picker.pickImage(source: ImageSource.camera, imageQuality: 85);
    if (xFile != null) {
      selectedPhotoImage = File(xFile.path);
      notify();
    }
  }

  Future<void> pickPhotoFromGallery() async {
    final xFile = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 85);
    if (xFile != null) {
      selectedPhotoImage = File(xFile.path);
      notify();
    }
  }

  void onSkip() {
    if (isFromProfile) {
      appRouter.getBack();
    } else {
      appRouter.push(SubscriptionRoute(showFreePlan: true));
    }
  }

  Future<void> onContinueToVerification() async {
    if (isLoading) return;
    if (hasIdImage) {
      isLoading = true;
      notify();
      await DemoApi.call(); // TODO(API): upload ID document for verification
      if (isClosed) return;
      isLoading = false;
      notify();
    }
    if (isFromProfile) {
      appRouter.getBack();
    } else {
      appRouter.push(ProfilePhotoRoute(cubit: this));
    }
  }

  Future<void> onVerifyIdContinue() async {
    if (isFromProfile) {
      isLoading = true;
      notify();
      await DemoApi.call(); // TODO(API): verify ID
      if (isClosed) return;
      isLoading = false;
      notify();
      appRouter.getBack();
      AppSnackBar.success("Verified ID");

    } else {
      appRouter.push(ProfilePhotoRoute(cubit: this));
    }
  }

  bool isUploadingPhoto = false;

  Future<void> onProfilePhotoContinue() async {
    if (isUploadingPhoto) return;
    if (!hasPhotoImage) {
      _showSnackBar('Profile photo is required');
      return;
    }
    isUploadingPhoto = true;
    notify();
    await DemoApi.call(); // TODO(API): upload profile photo
    if (isClosed) return;
    isUploadingPhoto = false;
    notify();
    appRouter.push(SubscriptionRoute(showFreePlan: true));
  }

  void _showSnackBar(String message) {
    AppSnackBar.error(message, seconds: 2);
  }

  void pickIdFromCamera() async {
    final xFile = await _picker.pickImage(source: ImageSource.camera, imageQuality: 85);
    if (xFile != null) {
      selectedIdImage = File(xFile.path);
      notify();
    }
  }

  void onIdUploadTap() {
    MediaPickerBottomSheet.show(
      onCamera: () => pickIdFromCamera(),
      onGallery: () => pickIdFromGallery(),
    );
  }
}
