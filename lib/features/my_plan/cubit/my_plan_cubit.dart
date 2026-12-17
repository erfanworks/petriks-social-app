import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:socket_io_client/socket_io_client.dart';

import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/features/navbar/cubit/navbar_cubit.dart';

class PlanModel {
  final String id, title, location, date, time, language, type, image, vibe;
  final int joined, total;
  final String? tag;
  final bool isFree;

  const PlanModel({
    required this.id,
    required this.title,
    required this.location,
    required this.date,
    required this.time,
    required this.language,
    required this.type,
    required this.image,
    required this.vibe,
    required this.joined,
    required this.total,
    this.tag,
    this.isFree = true,
  });
}

class MyPlanCubit extends SafeCubit<int> {
  MyPlanCubit() : super(0) { onInit(); }
  void notify() { if (!isClosed) emit(state + 1); }

  var selectedTab = 0;

  var autoLock = true;
  var voteOnTime = true;
  var voteOnPlace = true;

  final titleController    = TextEditingController(text: 'Hang out at the park');
  var selectedActivity   = 'Coffee';
  var selectedDate       = 'Saturday, 24 Nov';
  var selectedTime1      = '07:00 PM';
  var selectedTime2      = '08:00 PM';

  final activities = ['Coffee', 'Sports', 'Art', 'Outdoors', 'Music'];

  List<Map<String, String>> locations = <Map<String, String>>[
    {'name': 'Bean House Café',  'sub': '0.4 miles away', 'desc': 'Good for small coffee meetups.', 'discount': '10% off for GoodNiva users', 'image': 'assets/images/party_img.png'},
    {'name': 'Hyde Park',  'sub': 'London W2 2UH', 'desc': 'Great for outdoor activities.', 'discount': '', 'image': 'assets/images/centarl_park_img.png'},
  ];

  Set<String> selectedLocationNames = {'Hyde Park'};

  final customLocationNameController = TextEditingController();
  final customLocationAddressController = TextEditingController();
  final customLocationSubtitleController = TextEditingController();
  var customLocationImagePath = '';
  var customLocationFormTick = 0;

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
    locations.insert(0, {
      'name': customLocationNameController.text.trim(),
      'sub': customLocationAddressController.text.trim(),
      'desc': customLocationSubtitleController.text.trim(),
      'discount': '',
      'image': customLocationImagePath,
      'isCustom': 'true',
    });
    selectedLocationNames.add(customLocationNameController.text.trim());
    customLocationNameController.clear();
    customLocationAddressController.clear();
    customLocationSubtitleController.clear();
    customLocationImagePath = '';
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

  // ---- Loading state ----
  bool isLoading = true;

  void onInit() {
    customLocationNameController.addListener(_bumpCustomLocationTick);
    customLocationAddressController.addListener(_bumpCustomLocationTick);
    _load();
  }

  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch my created & joined plans
    if (isClosed) return;
    isLoading = false;
    notify();
  }

  void _bumpCustomLocationTick() {
    customLocationFormTick++;
    notify();
  }

  var createdPlans = <PlanModel>[
    // const PlanModel(
    //   id: '1', title: 'Hang out at the park',
    //   location: 'Central Park West', date: 'Saturday, 24 June',
    //   time: '6:30 PM Today', language: 'English',
    //   type: 'Group', image: 'assets/images/night_party_img.jpg',
    //   vibe: 'Social', joined: 3, total: 6,
    // ),
    const PlanModel(
      id: '2', title: 'Hang out at the park',
      location: 'Hyde Park', date: 'Saturday, 24 June',
      time: '6:30 PM Today', language: 'English',
      type: 'Group', image: 'assets/images/hank_out_park_party_img.jpg',
      vibe: 'Social', joined: 3, total: 6,
      tag: 'COMPLETED',
    ),
    const PlanModel(
      id: '3', title: 'Hang out at the park',
      location: 'Hyde Park', date: 'Saturday, 24 June',
      time: '6:30 PM Today', language: 'English',
      type: 'Group', image: 'assets/images/hank_out_party_img.jpg',
      vibe: 'Social', joined: 3, total: 6,
      tag: 'BOOST',
    ),
    const PlanModel(
      id: '4', title: 'Hang out at the park',
      location: 'Hyde Park', date: 'Saturday, 24 June',
      time: '6:30 PM Today', language: 'English',
      type: 'Group', image: 'assets/images/hank_out_party_img.jpg',
      vibe: 'Social', joined: 11, total: 6,
      tag: 'BOOSTED',
    ),
  ];

  var joinedPlans = <PlanModel>[
    const PlanModel(
      id: '4', title: 'Hang out at the park',
      location: 'Hyde Park', date: 'Saturday, 24 June',
      time: '6:30 PM Today', language: 'English',
      type: 'Group', image: 'assets/images/hank_out_party_img.jpg',
      vibe: 'Social', joined: 3, total: 6,
    ),
    const PlanModel(
      id: '5', title: 'Hang out at the park',
      location: 'Hyde Park, London', date: 'Saturday, 24 June',
      time: '6:30 PM Today', language: 'English',
      type: 'Group', image: 'assets/images/night_party_img.jpg',
      vibe: 'Nature Walk', joined: 6, total: 6, tag: 'COMPLETED',
    ),
    const PlanModel(
      id: '6', title: 'Hang out at the park',
      location: 'Hyde Park, London', date: 'Saturday, 24 June',
      time: '6:30 PM Today', language: 'English',
      type: 'Group', image: 'assets/images/night_party_img.jpg',
      vibe: 'Nature Walk', joined: 3, total: 6, tag: 'OPEN',
    ),
  ];

  void switchTab(int i) {
    selectedTab = i;
    notify();
  }

  void goToCreatedDetails(PlanModel plan) =>
      appRouter.push(CreatedPlanDetailsRoute(plan: plan, myPlanCubit: this));

  void goToJoinedDetails(PlanModel plan) =>
      appRouter.push(const JoinedPlanDetailsRoute());

  void goToEditPlan() => appRouter.push(EditPlanRoute(cubit: this));

  bool isSavingPlan = false;

  Future<void> saveEditedPlan() async {
    if (isSavingPlan) return;
    isSavingPlan = true;
    notify();
    await DemoApi.call(); // TODO(API): update plan
    if (isClosed) return;
    isSavingPlan = false;
    notify();
    // GetX parity: the NavBar controller was already alive, so the user
    // simply returned to the existing NavBar on the My Plan tab.
    if (appRouter.stack.any((r) => r.name == NavBarRoute.name)) {
      appRouter.popUntilRouteWithName(NavBarRoute.name);
      NavbarCubit.current?.onTabTap(1);
    } else {
      appRouter.replaceAll([NavBarRoute(initialIndex: 1)]);
    }
  }

  // Date picker
  Future<void> pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) => Theme(
        data: ThemeData.light().copyWith(
          colorScheme: const ColorScheme.light(
            primary: ConstColor.primaryColor,
          ),
        ),
        child: child!,
      ),
    );
    if (picked == null) return;
    final day = _weekday(picked.weekday);
    final month = _month(picked.month);
    selectedDate = '$day, ${picked.day} $month';
    notify();
  }

// Time picker
  Future<void> pickTime(BuildContext context, {required bool isFirst}) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) => Theme(
        data: ThemeData.light().copyWith(
          colorScheme: const ColorScheme.light(
            primary: ConstColor.primaryColor,
          ),
        ),
        child: child!,
      ),
    );
    if (picked == null) return;
    final formatted = picked.format(context);
    if (isFirst) {
      selectedTime1 = formatted;
    } else {
      selectedTime2 = formatted;
    }
    notify();
  }

  String _weekday(int w) =>
      ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'][w - 1];

  String _month(int m) =>
      ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'][m - 1];

  @override
  Future<void> close() async {
    // titleController.dispose();
    return super.close();
  }
}