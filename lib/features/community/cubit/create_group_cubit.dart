import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';

import 'package:petriks_flutter_app/shared/widget/app_snack_bar/app_snack_bar.dart';
import 'package:petriks_flutter_app/shared/widget/MediaPickerBottomSheet/media_picker_bottom_sheet.dart';

class CreateGroupCubit extends SafeCubit<int> {
  CreateGroupCubit() : super(0) { onInit(); }
  void notify() { if (!isClosed) emit(state + 1); }


  ImagePicker _picker = ImagePicker();
  String descriptionPhotoPath = '';
  var selectedGroupLimit = '2-4';
  var groupLimits = ['1:1', '2-4', '5-8', 'Custom'];
  var showCustomInput = false;
  var groupNameController = TextEditingController();
  var descriptionController = TextEditingController();
  var customLimitController = TextEditingController();
  var groupNameText = '';
  var descriptionText = '';


  bool isCreating = false;

  bool get canCreate =>
      groupNameText.trim().isNotEmpty &&
          descriptionText.trim().isNotEmpty &&
          descriptionPhotoPath.isNotEmpty &&
          selectedGroupLimit.isNotEmpty;

  void onInit() {
    
  }


  void selectGroupLimit(String limit) {
    Future.microtask(() {
      selectedGroupLimit = limit;
      showCustomInput = false;
      customLimitController.clear();
      notify();
    });
  }

  void updateGroupName(String val) {
    if (groupNameText != val) {
      Future.microtask(() { groupNameText = val; notify(); });
    }
  }

  void updateDescription(String val) {
    if (descriptionText != val) {
      Future.microtask(() { descriptionText = val; notify(); });
    }
  }

  void submitCustomLimit(String value) {
    if (value.isNotEmpty) {
      Future.microtask(() {
        selectedGroupLimit = value;
        showCustomInput = false;
        notify();
      });
    }
  }

  void pickDescriptionPhoto() {
    MediaPickerBottomSheet.show(
      onCamera: () async {
        XFile? photo = await _picker.pickImage(source: ImageSource.camera);
        if (photo != null) { descriptionPhotoPath = photo.path; notify(); }
      },
      onGallery: () async {
        XFile? photo = await _picker.pickImage(source: ImageSource.gallery);
        if (photo != null) { descriptionPhotoPath = photo.path; notify(); }
      },
    );
  }

  Future<void> onCreateGroup() async {
    if (!canCreate) {
      if (groupNameController.text.trim().isEmpty) {
        AppSnackBar.error("Please enter a group name");
      } else if (descriptionController.text.trim().isEmpty) {
        AppSnackBar.error("Please enter a description");
      } else if (descriptionPhotoPath.isEmpty) {
        AppSnackBar.error("Please upload a cover photo");
      } else if (selectedGroupLimit.isEmpty) {
        AppSnackBar.error("Please select a group limit");
      }
      return;
    }
    if (isCreating) return;
    isCreating = true;
    notify();
    await DemoApi.call(); // TODO(API): create group
    if (isClosed) return;
    isCreating = false;
    notify();
    appRouter.getBack();
    AppSnackBar.success("Group created successfully 🎉");
  }

  @override
  Future<void> close() async {
    groupNameController.dispose();
    descriptionController.dispose();
    customLimitController.dispose();
    return super.close();
  }
}
