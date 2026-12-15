import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/shared/widget/app_snack_bar/app_snack_bar.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/widget/AppDialog/app_dialog.dart';
import 'package:petriks_flutter_app/shared/widget/MediaPickerBottomSheet/media_picker_bottom_sheet.dart';

// ---- Models ----
class CompetitionGroup {
  final String image;
  final String name;
  final String memberCount;
  bool isSelected = false;

  CompetitionGroup({
    required this.image,
    required this.name,
    required this.memberCount,
  }) : isSelected = false;
}

class ActivityItem {
  final String icon;
  final String name;

  const ActivityItem({required this.icon, required this.name});
}

// ---- Controller ----
class CreateCompetitionCubit extends SafeCubit<int> {
  CreateCompetitionCubit() : super(0) { onInit(); }
  void notify() { if (!isClosed) emit(state + 1); }

  // ---- Step 1: Choose Groups ----
  List<CompetitionGroup> groups = <CompetitionGroup>[
    CompetitionGroup(
      image: 'assets/images/location_img2.jpg',
      name: 'Urban Cyclists',
      memberCount: '24 members',
    ),
    CompetitionGroup(
      image: 'assets/images/hank_out_party_img.jpg',
      name: 'Summit Strikers',
      memberCount: '24 members',
    ),
    CompetitionGroup(
      image: 'assets/images/hank_out_park_party_img.jpg',
      name: 'Morning Flow',
      memberCount: '18 members',
    ),
    CompetitionGroup(
      image: 'assets/images/location_img2.jpg',
      name: 'Garden Collective',
      memberCount: '32 members',
    ),
    CompetitionGroup(
      image: 'assets/images/location_img2.jpg',
      name: 'Tech Nomads',
      memberCount: '156 members',
    ),
  ];

  // max 2 group select
  void toggleGroup(CompetitionGroup group) {
    final selectedCount = groups.where((g) => g.isSelected).length;
    if (!group.isSelected && selectedCount >= 2) return;
    group.isSelected = !group.isSelected;
    notify();
  }

  // ---- Step 2: Select Activity ----
  List<ActivityItem> activities = const [
    ActivityItem(icon: 'assets/icons/football.svg', name: 'Football'),
    ActivityItem(icon: 'assets/icons/basket_ball_icon.svg', name: 'Basketball'),
    ActivityItem(icon: 'assets/icons/cricket_icon.svg', name: 'Cricket'),
    ActivityItem(icon: 'assets/icons/badminton_icon.svg', name: 'Badminton'),
    ActivityItem(icon: 'assets/icons/volley_ball_icon.svg', name: 'Volleyball'),
    ActivityItem(icon: 'assets/icons/badminton_icon.svg', name: 'Tennis'),
  ];

  int selectedActivity = (-1);

  void selectActivity(int index) { selectedActivity = index; notify(); }

  // ---- Validations ----
  bool get isStep1Valid => groups.where((g) => g.isSelected).length == 2;
  bool get isStep2Valid => selectedActivity != -1;
  bool get isStep3Valid =>
      competitionTitle.trim().isNotEmpty &&
      selectedMatchLocationNames.isNotEmpty &&
      selectedDate.isNotEmpty &&
      selectedTime.isNotEmpty;

  // ---- Step 3: Match Locations ----
  List<Map<String, String>> matchLocations = <Map<String, String>>[
    {'name': 'Astro Turf', 'sub': '0.4 miles away', 'desc': 'Perfect for 5-a-side football matches, floodlights included', 'discount': '10% off for GoodNiva users', 'image': 'assets/images/party_img.png'},
    {'name': 'Green Fields Arena', 'sub': '0.4 miles away', 'desc': 'Excellent grass conditions, seating arrangement.', 'discount': '10% off for GoodNiva users', 'image': 'assets/images/location_img1.jpg'},
  ];
  Set<String> selectedMatchLocationNames = <String>{};

  void toggleMatchLocation(String name) {
    if (selectedMatchLocationNames.contains(name)) {
      selectedMatchLocationNames.remove(name);
    } else {
      selectedMatchLocationNames.add(name);
    }
    notify();
  }

  // ── Custom Match Location (user added) ──
  var customMatchLocationNameController = TextEditingController();
  var customMatchLocationAddressController = TextEditingController();
  var customMatchLocationSubtitleController = TextEditingController();
  var customMatchLocationImagePath = '';
  var customMatchLocationFormTick = 0;
  bool get showMatchPlaceVoting => selectedMatchLocationNames.length >= 2;

  void pickCustomMatchLocationImage(String path) {
    customMatchLocationImagePath = path;
    notify();
  }

  bool get canAddCustomMatchLocation =>
      customMatchLocationNameController.text.trim().isNotEmpty &&
          customMatchLocationAddressController.text.trim().isNotEmpty &&
          customMatchLocationImagePath.isNotEmpty;

  void addCustomMatchLocation() {
    if (!canAddCustomMatchLocation) return;

    // Insert at the front (index 0) → custom locations show first
    matchLocations.insert(0, {
      'name': customMatchLocationNameController.text.trim(),
      'sub': customMatchLocationAddressController.text.trim(),
      'desc': customMatchLocationSubtitleController.text.trim(),
      'discount': '',
      'image': customMatchLocationImagePath,
      'isCustom': 'true',
    });

    // reset form
    customMatchLocationNameController.clear();
    customMatchLocationAddressController.clear();
    customMatchLocationSubtitleController.clear();
    customMatchLocationImagePath = '';
    notify();
  }

  var titleController = TextEditingController(text: 'Football Match');
  String competitionTitle = 'Football Match';
  var notesController = TextEditingController();
  var capacityController = TextEditingController();
  String selectedDate = 'Saturday, 24 Nov';
  String selectedTime = '07:00 PM';
  var descriptionController = TextEditingController();
  var uploadImage = '';

  // ── Vote Duration ──
  var voteDurationIndex = 0;
  var voteDurations = ['1h', '3h', '6h', '12h', '24h', '48h'];
  var customDuration = '';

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

  Future<void> _pickDescriptionImage(ImageSource source) async {
    final picker = ImagePicker();
    XFile? file = await picker.pickImage(source: source);
    if (file != null) {
      uploadImage = file.path;
      notify();
    }
  }

  void pickDescriptionPhoto() {
    MediaPickerBottomSheet.show(
      onGallery: () => _pickDescriptionImage(ImageSource.gallery),
      onCamera: () => _pickDescriptionImage(ImageSource.camera),
    );
  }

  Future<void> pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: ConstColor.primaryColor,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),

            datePickerTheme: const DatePickerThemeData(
              backgroundColor: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      selectedDate =
      '${_weekday(picked.weekday)}, ${picked.day} ${_month(picked.month)}';
      notify();
    }
  }

  Future<void> pickTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: ConstColor.primaryColor,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),

            timePickerTheme: const TimePickerThemeData(
              backgroundColor: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      final hour = picked.hourOfPeriod == 0 ? 12 : picked.hourOfPeriod;
      final minute = picked.minute.toString().padLeft(2, '0');
      final period = picked.period == DayPeriod.am ? 'AM' : 'PM';
      selectedTime = '$hour:$minute $period';
      notify();
    }
  }

  bool isPublishing = false;

  Future<void> onPublish() async {
    if (isPublishing) return;
    isPublishing = true;
    notify();
    await DemoApi.call(); // TODO(API): publish competition
    if (isClosed) return;
    isPublishing = false;
    notify();
    showSuccessDialog();
  }

  void showSuccessDialog() {
    AppDialog.show(
      icon: Icons.check,
      iconColor: ConstColor.primaryColor,
      iconBackgroundColor: ConstColor.primaryColor.withAlpha(30),
      title: "You're all set! 🎉",
      message: 'Your competition has been successfully scheduled.',
      buttons: [
        AppDialogButton(
          label: ConstString.viewCompetition,
          gradient: const [ConstColor.primaryDeepColor, ConstColor.primaryColor],
          onTap: () {
            appRouter.getBack();
            appRouter.push(ViewCompetitionRoute());
          },
        ),
        AppDialogButton(
          label: ConstString.backToCommunity,
          backgroundColor: Colors.white,
          textColor: ConstColor.black,
          isOutlined: true,
          onTap: () {
            appRouter.getBack();
            appRouter.push(NavBarRoute());
          },
        ),
      ],
    );
  }

  String _weekday(int d) =>
      ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'][d - 1];

  String _month(int m) => [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ][m - 1];

  // ---- Navigation ----
  void goToSelectActivity() {
    if (isStep1Valid) {
      appRouter.push(SelectActivityRoute(cubit: this));
    } else {
      AppSnackBar.error("Please select exactly 2 groups to continue.");
    }
  }

  void goToMatchDetails() {
    if (isStep2Valid) {
      appRouter.push(SetMatchDetailsRoute(cubit: this));
    } else {
      AppSnackBar.error("Please select an activity to continue.");
    }
  }

  void goToFinalReview() {
    if (isStep3Valid) {
      appRouter.push(FinalReviewRoute(cubit: this));
    } else {
      if (competitionTitle.trim().isEmpty) {
        AppSnackBar.error("Please enter a competition title.");
      } else if (selectedMatchLocationNames.isEmpty) {
        AppSnackBar.error("Please select at least one match location.");
      } else {
        AppSnackBar.error("Please fill in all required fields.");
      }
    }
  }

  // Original pushed the literal string "AppRoutes.selectActivityScreen" (not a
  // registered route), so this stays a no-op.
  void goToPublish() {}

  void viewCompetition() => appRouter.getBack();

  void backToCommunity() => appRouter.getBack();

  void onInit() {
    
    selectedMatchLocationNames.clear();
    titleController.addListener(() { competitionTitle = titleController.text; notify(); });
    customMatchLocationNameController.addListener(_bumpCustomMatchLocationTick);
    customMatchLocationAddressController.addListener(_bumpCustomMatchLocationTick);
    _load();
  }

  // ── First load (shown only by the flow's first screen: Choose Groups) ──
  bool isLoading = true;
  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch community groups for the competition
    if (isClosed) return;
    isLoading = false;
    notify();
  }

  void _bumpCustomMatchLocationTick() { customMatchLocationFormTick++; notify(); }

  @override
  Future<void> close() async {
    titleController.dispose();
    notesController.dispose();
    capacityController.dispose();
    descriptionController.dispose();
    customMatchLocationNameController.dispose();
    customMatchLocationAddressController.dispose();
    customMatchLocationSubtitleController.dispose();
    return super.close();
  }
}