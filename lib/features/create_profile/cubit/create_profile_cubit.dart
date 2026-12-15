import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/shared/widget/app_snack_bar/app_snack_bar.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';

class CreateProfileCubit extends SafeCubit<int> {
  CreateProfileCubit() : super(0) { onInit(); }
  void notify() { if (!isClosed) emit(state + 1); }

  // Step tracking
  var currentStep = 0;
  static const int totalSteps = 8;

  // Step 1
  var firstNameController = TextEditingController();
  final lastNameController  = TextEditingController();
  var dobController = TextEditingController();
  var selectedGender = '';
  DateTime? selectedDob;
  var selectedAgeBand = '';
  var locationText = '';
  var locationSearchController = TextEditingController();

  List<String> genderOptions = [
    'Male',
    'Female',
    'Non-binary',
    'Prefer not to say',
  ];
  List<String> ageBands = ['18 - 24', '25 - 34', '35 - 44', '45+'];

  void selectDob(DateTime picked) {
    selectedDob = picked;
    dobController.text =
        '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
    notify();
  }

  // Step 2
  var selectedInterests = <String>{};
  List<Map<String, String>> interests = [
    {'label': 'Coffee & Brunch', 'icon': 'assets/icons/cofee_icon.svg'},
    {'label': 'Hiking & Outdoors', 'icon': 'assets/icons/hiking_icon.svg'},
    {'label': 'Art & Museums', 'icon': 'assets/icons/art_icon.svg'},
    {'label': 'Fitness', 'icon': 'assets/icons/fitness_icon.svg'},
    {'label': 'Board games', 'icon': 'assets/icons/board_game_icon.svg'},
    {'label': 'Food', 'icon': 'assets/icons/food_icon.svg'},
  ];

  // Step 3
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

  // Step 4
  var selectedMeetPref = '';
  List<Map<String, String>> meetOptions = [
    {
      'label': '1:1',
      'desc': 'Focused, personal conversations for deeper connection.',
      'icon': 'assets/icons/person_icon.svg',
    },
    {
      'label': 'Small group',
      'desc': 'Dynamic interactions with 3-5 like-minded people.',
      'icon': 'assets/icons/person_group_icon.svg',
    },
    {
      'label': 'Both',
      'desc': "I'm open to all types of discovery and social experiences.",
      'icon': 'assets/icons/both_person_icon.svg',
    },
  ];

  // Step 5
  var selectedVibe = '';
  List<Map<String, String>> vibeOptions = [
    {
      'label': 'Quiet',
      'desc':
          'You prefer low-key, intimate settings and deep one-on-one conversations.',
      'icon': 'assets/icons/quit_icon.svg',
    },
    {
      'label': 'Easygoing',
      'desc':
          "A balanced mix—you're comfortable in groups but also enjoy calm moments.",
      'icon': 'assets/icons/easygoing_icon.svg',
    },
    {
      'label': 'Social',
      'desc':
          'You thrive in active environments and love meeting new groups of people.',
      'icon': 'assets/icons/person_group_icon.svg',
    },
    {
      'label': 'Lively',
      'desc':
          'High energy! You enjoy loud music, big crowds, and vibrant social scenes.',
      'icon': 'assets/icons/lively_icon.svg',
    },
  ];

  // Step 6
  var selectedAvailability = '';
  List<Map<String, String>> availabilityOptions = [
    {
      'label': 'Weekday evenings',
      'desc': 'Perfect for after-work hangouts and dinners.',
      'icon': 'assets/icons/weekday_icon.svg',
    },
    {
      'label': 'Weekend mornings',
      'desc': 'Coffee, markets, and early adventures.',
      'icon': 'assets/icons/weekend_morning_icon.svg',
    },
    {
      'label': 'Flexible',
      'desc': "My schedule changes often. I'm open!",
      'icon': 'assets/icons/flexible_icon.svg',
    },
  ];

  // Step 7
  var selectedMood = '';
  List<Map<String, String>> moodOptions = [
    {'label': 'Get out of the house', 'emoji': '🏠'},
    {'label': 'Talk to someone', 'emoji': '💬'},
    {'label': 'Do something calm', 'emoji': '🙏'},
    {'label': 'Do something active', 'emoji': '⚡'},
    {'label': 'Laugh more', 'emoji': '😄'},
    {'label': 'Try something new', 'emoji': '✨'},
    {'label': 'Meet people in my language', 'emoji': '🌍'},
  ];

  // Step 8
  var currentLocation = 'London, United Kingdom';
  var selectedTransport = 'Driving';
  var commuteMinutes = 15.0;

  List<String> transportOptions = ['Walking', 'Driving'];

  // Slider labels
  List<String> sliderLabels = ['5m', '20m', '40m', 'Flexible'];

  // Validation per step
  bool get isCurrentStepValid {
    switch (currentStep) {
      case 0:
        return firstNameController.text.trim().isNotEmpty &&
            lastNameController.text.trim().isNotEmpty &&
            selectedGender.isNotEmpty &&
            selectedDob != null &&
            selectedAgeBand.isNotEmpty;
      case 1:
        return selectedInterests.length >= 3;
      case 2:
        return preferredChatLanguage.isNotEmpty ||
            selectedLanguages.contains('custom');
      case 3:
        return selectedMeetPref.isNotEmpty;
      case 4:
        return selectedVibe.isNotEmpty;
      case 5:
        return selectedAvailability.isNotEmpty;
      case 6:
        return selectedMood.isNotEmpty;
      case 7:
        return selectedTransport.isNotEmpty;
      default:
        return false;
    }
  }

  void onNext() {
    if (!isCurrentStepValid) {
      AppSnackBar.error("Please make a selection to continue", seconds: 2);
      return;
    }
    nextStep();
  }

  // Final profile submit (last step) loading state.
  bool isSubmitting = false;

  // Navigation
  Future<void> nextStep() async {
    if (currentStep < totalSteps - 1) {
      currentStep++;
      notify();
    } else {
      if (isSubmitting) return;
      isSubmitting = true;
      notify();
      await DemoApi.call(); // TODO(API): create / submit user profile
      if (isClosed) return;
      isSubmitting = false;
      notify();
      // Last step → go to verify ID screen
      appRouter.push(VerifyIdRoute());
    }
  }

  void selectAgeBand(String band) {
    selectedAgeBand = band;
    notify();
  }

  void toggleInterest(String item) {
    selectedInterests.contains(item)
        ? selectedInterests.remove(item)
        : selectedInterests.add(item);
    notify();
  }

  void toggleLanguage(String lang) {
    selectedLanguages.contains(lang)
        ? selectedLanguages.remove(lang)
        : selectedLanguages.add(lang);
    notify();
  }

  void selectMeetPref(String pref) {
    selectedMeetPref = pref;
    notify();
  }

  void selectVibe(String vibe) {
    selectedVibe = vibe;
    notify();
  }

  void selectAvailability(String avail) {
    selectedAvailability = avail;
    notify();
  }

  void selectMood(String mood) {
    selectedMood = mood;
    notify();
  }

  void selectTransport(String t) {
    selectedTransport = t;
    notify();
  }

  void setCommute(double val) {
    commuteMinutes = val;
    notify();
  }

  void editLocation() {
    // TODO: open location picker
  }

  String get commuteLabelDisplay {
    final v = commuteMinutes.toInt();
    if (v >= 60) return 'Flexible';
    final unit = selectedTransport == 'Walking' ? 'mins' : 'km';
    return '$v $unit';
  }

  void onInit() {
    firstNameController.addListener(() {
      notify(); // selectedAgeBand.refresh(); currentStep.refresh();
    });
    lastNameController.addListener(() {
      notify(); // selectedAgeBand.refresh(); currentStep.refresh();
    });
  }


  @override
  Future<void> close() async {
    firstNameController.dispose();
    lastNameController.dispose();
    locationSearchController.dispose();
    dobController.dispose();
    return super.close();
  }
}
