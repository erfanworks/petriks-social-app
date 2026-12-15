import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/shared/widget/AppLoader/app_loader.dart';
import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';
import 'package:petriks_flutter_app/shared/widget/app_snack_bar/app_snack_bar.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/widget/AppDialog/app_dialog.dart';

import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';

class MyGroupCubit extends SafeCubit<int> {
  MyGroupCubit() : super(0) {
    _load();
  }
  void notify() { if (!isClosed) emit(state + 1); }

  // ── First load ──
  bool isLoading = true;
  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch group detail
    if (isClosed) return;
    isLoading = false;
    notify();
  }

  // ── Action loading flags ──
  bool isSaving = false;

  // ── Cover photo ──
  var coverImagePath = '';

  // ── Fields ──
  var nameController = TextEditingController(text: 'Morning Runners');
  var descController = TextEditingController(
    text:
        'We are a collective of high- performance movers who treat the concrete as our playground. Pushing urban endurance limits through collaborative training, competitive heat, and shared grit.',
  );

  // ── Group Limit ──
  var groupLimits = const ['1:1', '2-4', '5-8', 'Custom'];
  var selectedLimitIndex = 1; // default: 2-4

  void selectLimit(int index) { selectedLimitIndex = index; notify(); }

  // ── Image Picker ──
  Future<void> pickFromGallery() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) { coverImagePath = picked.path; notify(); }
  }

  Future<void> pickFromCamera() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.camera);
    if (picked != null) { coverImagePath = picked.path; notify(); }
  }

  // ── Save ──
  Future<void> onSave() async {
    if (nameController.text.trim().isEmpty) {
      AppSnackBar.error('Group name cannot be empty');
      return;
    }
    if (isSaving) return;
    isSaving = true;
    notify();
    await DemoApi.call(); // TODO(API): update group (name, description, limit, cover)
    if (isClosed) return;
    isSaving = false;
    notify();
    AppSnackBar.success('Group updated successfully! ✅');
    // TODO: API call
  }

  void onEditGroup() {
    appRouter.push(EditGroupRoute(cubit: this));
  }

  void onDeleteGroup() {
    AppDialog.show(
      title: "Delete Group",
      message: "Are you sure you want to delete this group? This action cannot be undone.",
      icon: Icons.delete,
      iconBackgroundColor: Colors.red,
      primaryButtonText: "Delete",
      primaryButtonColor: Colors.red,
      secondaryButtonText: "Cancel",
      onPrimaryTap: () async {
        appRouter.getBack(); // close dialog
        await AppLoadingOverlay.run(() => DemoApi.call()); // TODO(API): delete group
        if (isClosed) return;
        appRouter.getBack(); // navigate back from screen
        AppSnackBar.success("Group deleted successfully.");
      },
      onSecondaryTap: () => appRouter.getBack(),
    );
  }

  @override
  Future<void> close() async {
    nameController.dispose();
    descController.dispose();
    return super.close();
  }
}
