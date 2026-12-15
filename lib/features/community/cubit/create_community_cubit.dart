import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';
import 'package:petriks_flutter_app/shared/widget/app_snack_bar/app_snack_bar.dart';

import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/shared/widget/MediaPickerBottomSheet/media_picker_bottom_sheet.dart';

class CreateCommunityCubit extends SafeCubit<int> {
  CreateCommunityCubit() : super(0);
  void notify() { if (!isClosed) emit(state + 1); }

  var currentStep = 0;
  static const totalSteps = 4;

  var selectedCategory = '';

  List<Map<String, dynamic>> categories = [
    {
      'label': 'Sports Community',
      'desc': 'Football, badminton, fitness groups, or team training.',
      'icon': 'assets/icons/sports_icon.svg',
      'bgColor': const Color(0xFFEEEBFF),
      'iconColor': const Color(0xFF6C5CE7),
      'tag': '',
    },
    {
      'label': 'Social Community',
      'desc': 'Coffee meetups, casual hangouts, and networking events.',
      'icon': 'assets/icons/person_group_icon.svg',
      'bgColor': const Color(0xFFFFF0E5),
      'iconColor': const Color(0xFFE07B4F),
      'tag': '',
    },
    {
      'label': 'Custom Community',
      'desc': 'Fully flexible setup. Build exactly what you have in mind.',
      'icon': 'assets/icons/custom_community_icon.svg',
      'bgColor': const Color(0xFFE5F4FF),
      'iconColor': const Color(0xFF0562FC),
      'tag': '',
    },
  ];


  // language
  var selectedLanguages = <String>{};
  var preferredChatLanguage = '';
  List<String> languages = [
    'English',
    'Spanish',
    'French',
    'German',
    'Mandarin',
    'Japanese',
    'Hindi',
    'Arabic',
    'Portuguese',
    'Italian',
  ];
  List<String> chatLanguages = [
    'English',
    'Spanish',
    'French',
    'German',
    'Mandarin',
    'Japanese',
    'Hindi',
    'Arabic',
    'Portuguese',
    'Italian',
  ];

  //Step 2
  var nameController = TextEditingController();
  var descController = TextEditingController();
  var nameText = '';
  var descText = '';

  String coverPhotoPath = '';
  ImagePicker _picker = ImagePicker();


  void pickCoverPhoto() {
    MediaPickerBottomSheet.show(
      onCamera: () async {
        XFile? photo = await _picker.pickImage(source: ImageSource.camera);
        if (photo != null) { coverPhotoPath = photo.path; notify(); }
      },
      onGallery: () async {
        XFile? photo = await _picker.pickImage(source: ImageSource.gallery);
        if (photo != null) { coverPhotoPath = photo.path; notify(); }
      },
    );
  }

  //Step 3
  var selectedInterest = '';
  var customInterestController = TextEditingController();
  var customInterestText = '';

  List<Map<String, String>> interests = [
    {'label': 'Coffee',     'icon': 'assets/icons/cofee_icon.svg'},
    {'label': 'Walk',       'icon': 'assets/icons/hiking_icon.svg'},
    {'label': 'Football',   'icon': 'assets/icons/football_icon.svg'},
    {'label': 'Boar Games', 'icon': 'assets/icons/game_icon.svg'},
    {'label': 'Workout',    'icon': 'assets/icons/work_out_icon.svg'},
    {'label': 'Just Chill', 'icon': 'assets/icons/chill_icon.svg'},
  ];

  void selectCategory(String label) { selectedCategory = label; notify(); }
  void selectInterest(String label)  { selectedInterest = label; notify(); }

  void toggleLanguage(String lang) {
    if (selectedLanguages.contains(lang)) {
      selectedLanguages.remove(lang);
    } else {
      selectedLanguages.add(lang);
    }
    notify();
  }

  bool get canProceed {
    if (currentStep == 0) {
      return selectedCategory.isNotEmpty;
    } else if (currentStep == 1) {
      return selectedLanguages.isNotEmpty ||
          preferredChatLanguage.isNotEmpty;
    } else if (currentStep == 2) {
      return nameText.trim().isNotEmpty &&
          descText.trim().isNotEmpty &&
          coverPhotoPath.isNotEmpty;
    } else if (currentStep == 3) {
      if (selectedCategory == 'Custom Community') {
        return customInterestText.trim().isNotEmpty;
      }
      return selectedInterest.isNotEmpty;
    }
    return false;
  }

  bool isSubmitting = false;

  Future<void> nextStep() async {
    if (!canProceed) return;

    if (currentStep < totalSteps - 1) {
      currentStep++;
      notify();
    } else {
      if (isSubmitting) return;
      isSubmitting = true;
      notify();
      await DemoApi.call(); // TODO(API): create community
      if (isClosed) return;
      isSubmitting = false;

      AppSnackBar.success("Success! \nCommunity Created Successfully",seconds: 3);


      currentStep = 0;
      selectedCategory = '';
      selectedInterest = '';
      customInterestController.clear();
      customInterestText = '';
      coverPhotoPath = '';
      nameController.clear();
      descController.clear();
      nameText = '';
      descText = '';
      selectedLanguages.clear();
      preferredChatLanguage = '';
      notify();

      appRouter.replaceAll([NavBarRoute()]);
    }
  }

  String get buttonLabel =>
      currentStep == totalSteps - 1 ? 'Confirm' : 'Continue';

  @override
  Future<void> close() async {
    nameController.dispose();
    descController.dispose();
    customInterestController.dispose();
    return super.close();
  }
}