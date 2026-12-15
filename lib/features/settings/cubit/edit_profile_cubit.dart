import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/shared/widget/MediaPickerBottomSheet/media_picker_bottom_sheet.dart';

import 'package:petriks_flutter_app/features/profile/cubit/profile_cubit.dart';

class EditProfileCubit extends SafeCubit<int> {
  EditProfileCubit() : super(0);
  void notify() { if (!isClosed) emit(state + 1); }

  var firstNameController = TextEditingController(text: 'Sophia');
  final lastNameController  = TextEditingController(text: 'Chen');
  final bioController       = TextEditingController(text: 'I love exploring new coffee shops and meeting new people!');
  var dateOfBirth        = '12 Aug, 2026';
  var selectedAgeBand    = '25 - 34';
  var searchLocationCtrl = TextEditingController();
  var locationLabel      = 'Covet Garden, Soho, Mayfair, Westminster (Big Ben).';
  var pickedAvatarPath   = '';
  var isSaving = false;

  var ageBands = const ['18 - 24', '25 - 34', '35 - 44', '45+'];

  @override
  Future<void> close() async {
    firstNameController.dispose();
    lastNameController.dispose();
    bioController.dispose();
    searchLocationCtrl.dispose();
    return super.close();
  }

  void onAgeBandSelected(String band) { selectedAgeBand = band; notify(); }

  void onDateOfBirthTap(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000, 8, 12),
      firstDate: DateTime(1960),
      lastDate: DateTime.now(),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(primary: Color(0xFF6C63FF)),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      dateOfBirth = '${picked.day} ${_month(picked.month)} ${picked.year}';
      notify();
    }
  }

  void onAvatarTap() {
    MediaPickerBottomSheet.show(
      onGallery: () => pickFromGallery(),
      onCamera: () => pickFromCamera(),
    );
  }

  Future<void> pickFromGallery() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) { pickedAvatarPath = picked.path; notify(); }
  }

  Future<void> pickFromCamera() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.camera);
    if (picked != null) { pickedAvatarPath = picked.path; notify(); }
  }

  Future<void> onSave() async {
    if (isSaving) return;
    try {
      isSaving = true;
      notify();
      await DemoApi.call(); // TODO(API): update user profile (+ avatar upload)
      if (isClosed) return;

      // Update ProfileController if it exists
      final pc = ProfileCubit.current;
      if (pc != null) {
        pc.userName = '${firstNameController.text}, ${pc.userName.split(',').last.trim()}';
        pc.userBio = bioController.text;
        pc.userLocation = locationLabel.split(',').first.trim();
        pc.notify();
      }

      // G et.back();
      appRouter.push(NavBarRoute(initialIndex: 3));
    } catch (_) {
      // TODO: error snack bar
    } finally {
      isSaving = false;
      notify();
    }
  }

  String _month(int m) => ['','Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'][m];
}