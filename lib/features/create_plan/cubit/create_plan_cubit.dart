import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/shared/widget/app_snack_bar/app_snack_bar.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';

class CreatePlanCubit extends SafeCubit<int> {
  CreatePlanCubit() : super(0) { onInit(); }
  void notify() { if (!isClosed) emit(state + 1); }

  var currentStep = 0;
  var selectedPlanType = '';
  var selectedPrivacy = 'public';
  var selectedTime2 = '08:00 PM';
  var voteDurationIndex = 0;
  final voteDurations = ['1h', '3h', '6h', '12h', '24h', '48h'];
  var customDuration = '';
  var autoLockTime = 'Today, 12:00 PM';

  List<Map<String, dynamic>> planTypes = [
    {
      'label': 'Easy Start',
      'desc': 'Quick, low-pressure 1:1 meetups. Perfect for coffee or a quiet walk.',
      'icon': 'assets/icons/cofee_icon.svg',
      'bgColor': const Color(0xFFF1F8E9),
      'iconColor': const Color(0xFF2E7D32),
      'tag': 'QUICKEST',
      'tagColor': const Color(0xFF2E7D32),
      'tagBg': const Color(0xFFE8F5E9),
      'showArrow': true,
    },
    {
      'label': 'Group Plan',
      'desc': 'Gather a small circle for a one-off activity like board games or football.',
      'icon': 'assets/icons/person_group_icon.svg',
      'bgColor': const Color(0xFFEEEBFF),
      'iconColor': const Color(0xFF6C5CE7),
      'tag': 'POPULAR',
      'tagColor': const Color(0xFF6C5CE7),
      'tagBg': const Color(0xFFEEEBFF),
      'showArrow': false,
    },
  ];

  var selectedActivity = '';

  List<Map<String, String>> activities = [
    {'label': 'Coffee',     'icon': 'assets/icons/cofee_icon.svg'},
    {'label': 'Walk',       'icon': 'assets/icons/hiking_icon.svg'},
    {'label': 'Football',   'icon': 'assets/icons/football_icon.svg'},
    {'label': 'Boar Games', 'icon': 'assets/icons/game_icon.svg'},
    {'label': 'Workout',    'icon': 'assets/icons/work_out_icon.svg'},
    {'label': 'Just Chill', 'icon': 'assets/icons/chill_icon.svg'},
  ];

  var selectedVibe      = '';
  var selectedGroupSize = '';
  var selectedBudget    = '';
  var selectedGender    = '';
  var selectedAgeBand   = '';
  var selectedLanguage  = '';

  final vibes      = ['Quite', 'Social', 'Lively', 'Easy Going',];
  final groupSizes = ['1:1', '2-4', '5-8', '10+'];
  final budgets    = ['Free', '£10', '£15', 'Custom'];
  final ageBands   = ['18 - 24', '25 - 34', '35 - 44', '45+'];
  final genders    = ['Male', 'Female', 'Non-binary', 'Prefer not to say'];
  final languages  =
  [ 'English',
    'Spanish',
    'French',
    'German',
    'Mandarin',
    'Japanese',
    'Hindi',
    'Arabic',
    'Portuguese',
    'Italian',
    ConstString.otherAddLanguageManually,
  ];

  final planTitleController = TextEditingController(text: 'Coffee Time');
  final customLanguageController = TextEditingController();
  String selectedDate = 'Saturday, 24 Nov';
  String selectedTime1 = '07:00 PM';
  String selectedCity = '';
  List<String> cities = ['London', 'Manchester', 'Birmingham', 'Liverpool', 'Leeds', 'Sheffield'];
  var selectedLocation = (-1);
  var selectedLocations = <int>{};
  var voteOnTime = false;
  var voteOnPlace = true;
  var autoLock = true;
  var coverPhotoPath = '';

  var isSafetyNoteEnabled = false;
  final safetyNoteController = TextEditingController();

  List<Map<String, String>> locations = <Map<String, String>>[
    {'name': 'Bean House Café',  'sub': '0.4 miles away', 'desc': 'Good for small coffee meetups.', 'discount': '10% off for GoodNiva users', 'image': 'assets/images/party_img.png'},
    {'name': 'Bean House Café ',  'sub': '0.4 miles away', 'desc': 'Good for small coffee meetups.', 'discount': '10% off for GoodNiva users', 'image': 'assets/images/location_img1.jpg'},
  ];

  // ── Custom Location (user added) ──
  final customLocationNameController = TextEditingController();
  final customLocationAddressController = TextEditingController();
  var customLocationFormTick = 0; // reactive trigger for form validity
  final customLocationSubtitleController = TextEditingController();
  var customLocationImagePath = '';

  Set<String> selectedLocationNames = <String>{};

  void pickCustomLocationImage(String path) {
    customLocationImagePath = path;
    notify();
  }

  bool get canAddCustomLocation =>
      customLocationNameController.text.trim().isNotEmpty &&
          customLocationAddressController.text.trim().isNotEmpty &&
          customLocationImagePath.isNotEmpty;

  void addCustomLocation() {
    if (!canAddCustomLocation) return;

    // Insert at the front (index 0) → custom locations show first
    locations.insert(0, {
      'name': customLocationNameController.text.trim(),
      'sub': customLocationAddressController.text.trim(),
      'desc': customLocationSubtitleController.text.trim(),
      'discount': '',
      'image': customLocationImagePath,
      'isCustom': 'true',
    });

    // reset form
    customLocationNameController.clear();
    customLocationAddressController.clear();
    customLocationSubtitleController.clear();
    customLocationImagePath = '';
    notify();
  }

  // ── Place voting becomes relevant only when 2+ locations selected ──
  bool get showPlaceVoting => selectedLocationNames.length >= 2;

  void onDateSelected(DateTime date) {
    selectedDate = '${date.day} ${_month(date.month)} ${date.year}';
    notify();
  }
  void toggleLocation(String name) {
    if (selectedLocationNames.contains(name)) {
      selectedLocationNames.remove(name);
    } else {
      selectedLocationNames.add(name);
    }
    notify();
  }

  void onTimeSelected(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    selectedTime1 = '$hour:$minute $period';
    notify();
  }

  void onTime2Selected(TimeOfDay time) {
    final hour   = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    selectedTime2 = '$hour:$minute $period';
    notify();
  }

  void onAutoLockTimeSelected(TimeOfDay time) {
    final hour   = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    autoLockTime = 'Today, $hour:$minute $period';
    notify();
  }


  void onPickCustomDuration(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 2, minute: 0),
      helpText: 'Set custom vote duration',
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(primary: ConstColor.primaryColor),
        ),
        child: child!,
      ),
    );
    if (picked == null) return;
    if (picked.hour == 0 && picked.minute == 0) return;
    final h = picked.hour;
    final m = picked.minute;
    customDuration = h > 0 ? (m > 0 ? '${h}h ${m}m' : '${h}h') : '${m}m';
    notify();
  }

  String _month(int m) => ['','Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'][m];

  bool get isLastStep {
    if (selectedPlanType == 'Easy Start') {
      return currentStep == 2; // Step1 + Step3Vibe + Step4WhenWhere = index 2
    } else {
      return currentStep == 3; // Step1 + Step2Activity + Step3Vibe + Step4WhenWhere = index 3
    }
  }

  bool get canProceed {
    if (currentStep == 0) {
      return selectedPlanType.isNotEmpty;
    }

    if (selectedPlanType == 'Group Plan') {
      if (currentStep == 1) return selectedActivity.isNotEmpty;
      if (currentStep == 2) {
        bool isLanguageValid = (selectedLanguage.isNotEmpty &&
                selectedLanguage != ConstString.otherAddLanguageManually) ||
            customLanguageController.text.trim().isNotEmpty;

        return selectedVibe.isNotEmpty &&
            selectedGroupSize.isNotEmpty &&
            selectedBudget.isNotEmpty &&
            selectedGender.isNotEmpty &&
            selectedAgeBand.isNotEmpty &&
            isLanguageValid;
      }
      if (currentStep == 3) {
        return planTitleController.text.isNotEmpty &&
            selectedLocationNames.isNotEmpty &&
            selectedCity.isNotEmpty;
      }
    } else {
      // Easy Start
      if (currentStep == 1) {
        bool isLanguageValid = (selectedLanguage.isNotEmpty &&
                selectedLanguage != ConstString.otherAddLanguageManually) ||
            customLanguageController.text.trim().isNotEmpty;

        return selectedVibe.isNotEmpty &&
            // selectedGroupSize.isNotEmpty &&
            selectedBudget.isNotEmpty &&
            selectedGender.isNotEmpty &&
            selectedAgeBand.isNotEmpty &&
            isLanguageValid;
      }
      if (currentStep == 2) {
        return planTitleController.text.isNotEmpty &&
            selectedLocationNames.isNotEmpty &&
            selectedCity.isNotEmpty;
      }
    }
    return false;
  }

  String get buttonLabel => isLastStep ? ConstString.complete : ConstString.next;

  bool isCreating = false;

  Future<void> nextStep() async {
    if (!canProceed) return;
    if (isCreating) return;

    if (isLastStep) {
      isCreating = true;
      notify();
      await DemoApi.call(); // TODO(API): create / publish plan
      if (isClosed) return;
      isCreating = false;

      AppSnackBar.success("Success! \nYour plan has been created successfully.",seconds: 2);

      currentStep = 0;

      selectedPlanType = '';
      selectedActivity = '';
      selectedVibe = '';
      selectedLanguage = '';
      customLanguageController.clear();
      selectedLocation = -1;

    } else {
      currentStep++;
    }
    notify();
  }

  void selectPlanType(String v) { selectedPlanType = v; notify(); }
  void selectActivity(String v) { selectedActivity = v; notify(); }
  void selectVibe(String v) { selectedVibe = v; notify(); }
  void selectBudget(String v) { selectedBudget = v; notify(); }
  void selectGender(String v) { selectedGender = v; notify(); }
  void selectAgeBand(String v) { selectedAgeBand = v; notify(); }
  void selectLanguage(String v) { selectedLanguage = v; notify(); }
  void selectGroupSize(String v) { selectedGroupSize = v; notify(); }
  void selectCity(String v) { selectedCity = v; notify(); }


  void onInit() {
    selectedLocationNames.clear();
    customLocationNameController.addListener(_bumpCustomLocationTick);
    customLocationAddressController.addListener(_bumpCustomLocationTick);
    customLanguageController.addListener(_updateStepValidity);
  }

  void _updateStepValidity() => notify();

  void _bumpCustomLocationTick() { customLocationFormTick++; notify(); }

  @override
  Future<void> close() async {
    // planTitleController.dispose();
    // customLanguageController.dispose();
    return super.close();
  }
}