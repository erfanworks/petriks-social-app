import 'package:petriks_flutter_app/features/navbar/cubit/navbar_cubit.dart';
import 'package:petriks_flutter_app/features/vibe/widgets/joined_one_to_one_sheet.dart';
import 'package:petriks_flutter_app/shared/utils/list_extensions.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/shared/widget/PlanStateService/plan_state_service.dart';
import 'package:petriks_flutter_app/shared/widget/app_snack_bar/app_snack_bar.dart';
import 'package:petriks_flutter_app/shared/widget/SelectPackageSheet/select_package_sheet.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
class LocationVoteItem {
  final String image;
  final String name;
  final int votes;
  final int totalVotes;
  final bool isSelected;

  const LocationVoteItem({
    required this.image,
    required this.name,
    required this.votes,
    required this.totalVotes,
    this.isSelected = false,
  });

  int get percent => ((votes / totalVotes) * 100).round();
  LocationVoteItem copyWith({bool? isSelected}) {
    return LocationVoteItem(
      image: image,
      name: name,
      votes: votes,
      totalVotes: totalVotes,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}

class ChatMessage {
  final String senderName;
  final String message;
  final String time;
  final bool isMe;
  final String? avatar;

  const ChatMessage({
    required this.senderName,
    required this.message,
    required this.time,
    required this.isMe,
    this.avatar,
  });
}

class ReportReason {
  final String label;
  bool isSelected = false;

  ReportReason({required this.label}) : isSelected = false;

  bool get isOther => label == 'Other';
}

// ---- Plan Details Controller ----
class OneToOneMeetupDetailsCubit extends SafeCubit<int> {
  OneToOneMeetupDetailsCubit({this.planKeyArg}) : super(0) { onInit(); }

  /// Route arg (GetX `Get.arguments is String` plan key).
  final String? planKeyArg;
  void notify() { if (!isClosed) emit(state + 1); }

  bool hasJoined = false;

  // ---- Loading states (frontend phase: DemoApi) ----
  bool isLoading = true;
  bool isJoining = false;
  bool isConfirmingAttendance = false;
  bool isSubmittingReport = false;
  bool isBlocking = false;
  bool isSubmittingSupport = false;
  bool _joinSheetOpen = false;

  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch 1:1 meetup details
    if (isClosed) return;
    isLoading = false;
    notify();
  }

  String _planKey = 'one_to_one_default';
  bool showBoostGate = true;
  int selectedTimeIndex = (-1);
  var lockTimer = '';
  Timer? _timer;
  var attendanceConfirmed = false;
  bool get isTimerExpired => lockTimer.isEmpty && lockUntil != null;
  bool get isLocked => lockTimer.isEmpty && lockUntil != null;
  var hasNavigated = false;

  DateTime? lockUntil;

  void initLockTimer(DateTime lockUntilTime) {
    lockUntil = lockUntilTime;
    _startCountdown();
  }

  void _startCountdown() {
    _timer?.cancel();
    _tick();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void selectLocation(LocationVoteItem selected) {
    for (int i = 0; i < locationVotes.length; i++) {
      locationVotes[i] = locationVotes[i].copyWith(
        isSelected: locationVotes[i] == selected,
      );
    }
    notify();
  }


  void _tick() {
    if (lockUntil == null) return;

    final remaining = lockUntil!.difference(DateTime.now());

    if (remaining.isNegative || remaining.inSeconds == 0) {
      _timer?.cancel();
      lockTimer = '';
      notify();
      return;
    }

    final h = remaining.inHours;
    final m = remaining.inMinutes % 60;
    final s = remaining.inSeconds % 60;

    lockTimer = h > 0
        ? '${h}h ${m.toString().padLeft(2, '0')}m'
        : '${m}m ${s.toString().padLeft(2, '0')}s';
    notify();
  }


  // ---- Location Votes ----
  List<LocationVoteItem> locationVotes = <LocationVoteItem>[
    const LocationVoteItem(
      image: 'assets/images/location_img1.jpg',
      name: 'Hyde Park',
      votes: 3,
      totalVotes: 5,
      isSelected: false,
    ),
    const LocationVoteItem(
      image: 'assets/images/location_img2.jpg',
      name: 'Hempstead Heath',
      votes: 2,
      totalVotes: 5,
    ),
  ];

  // ---- Chat Messages ----
  List<ChatMessage> chatMessages = <ChatMessage>[
    const ChatMessage(
      senderName: 'Sarah L.',
      message: "Can't wait for the vinyl set! Is there a dress code? 🎵",
      time: '5:12 PM',
      isMe: false,
      avatar: 'assets/images/person1_img.jpg',
    ),
    const ChatMessage(
      senderName: 'Me',
      message: "I'm bringing a few rare records to show Marcus!",
      time: 'Just now',
      isMe: true,
    ),
  ];

  // ---- Post-meetup Review ----
  bool meetupHappened = true;
  int selectedVibe = 2;
  List<String> vibes = ['Electric', 'Chill', 'Unreal', 'Awkward', 'Boring'];
  List<String> vibeEmojis = ['⚡', '😌', '🔥', '🤡', '😴'];
  var reviewController = TextEditingController();


  // ---- Report ----
  List<ReportReason> reportReasons = [
    ReportReason(label: 'Sick / Feeling unwell'),
    ReportReason(label: 'Family emergency'),
    ReportReason(label: 'Schedule conflict'),
    ReportReason(label: 'Transport issues'),
    ReportReason(label: 'Other'),
  ];
  var otherReasonController = TextEditingController();
  bool isOtherSelected = false;

  String get finalReason {
    final selected = reportReasons.firstWhereOrNull((r) => r.isSelected);
    if (selected == null) return '';
    return selected.isOther ? otherReasonController.text.trim() : selected.label;
  }
  var urgencyLevels = ['Low', 'Medium', 'High'];
  var selectedUrgency = 'High';

  // ---- Support ----
  var supportSubjectController = TextEditingController();
  var supportDescController = TextEditingController();

  // ======= Actions =======

  void selectTime(int index) { selectedTimeIndex = index; notify(); }

  // Plan Detail
  void showSelectPackageSheet() {
    showModalBottomSheet(context: appRouter.navigatorKey.currentContext!, isScrollControlled: true, backgroundColor: Colors.transparent, builder: (_) => SelectPackageSheet(
        onConfirm: () {
          appRouter.getBack();
          showBoostGate = false;
          notify();
        },
      ));
  }

  void showJoinSheet() {
    _joinSheetOpen = true;
    showModalBottomSheet(context: appRouter.navigatorKey.currentContext!, isScrollControlled: true, backgroundColor: Colors.transparent, builder: (_) => JoinedOneToOneSheet(controller: this))
        .whenComplete(() => _joinSheetOpen = false);
  }

  Future<void> onJoinConfirmed() async {
    if (isJoining) return;
    isJoining = true;
    notify();
    await DemoApi.call(); // TODO(API): join 1:1 meetup
    if (isClosed) return;
    isJoining = false;
    // Only close the sheet if it is still open — never pop the details screen.
    if (_joinSheetOpen) {
      Navigator.of(appRouter.navigatorKey.currentContext!).pop();
    }
    hasJoined = true;
    PlanStateService.to.markJoined(_planKey);
    notify();
    AppSnackBar.success("Joined successfully");

    NavbarCubit.current?.highlightMyPlan();
  }

  Future<void> onConfirmAttendance() async {
    if (isConfirmingAttendance) return;
    isConfirmingAttendance = true;
    notify();
    await DemoApi.call(); // TODO(API): confirm attendance
    if (isClosed) return;
    isConfirmingAttendance = false;
    attendanceConfirmed = true;
    notify();
    appRouter.push(HelpCenterRoute());
    AppSnackBar.success("Attendance successfully 🎉", seconds: 2);
  }

  // Review
  void onSelectVibe(int index) { selectedVibe = index; notify(); }
  void submitReview() => appRouter.push(HelpCenterRoute());
  void planAgain() => appRouter.getBack();

  // Help Center Navigation
  void goToAttendanceTips() => appRouter.push(const AttendanceTipsRoute());
  void goToReportProblem() => appRouter.push(ReportProblemRoute());
  void goToBlockUser() => appRouter.push(BlockUserRoute());
  void goToSupportHelp() => appRouter.push(SupportHelpRoute());

  // Report
  void selectReason(ReportReason reason) {
    for (final r in reportReasons) {
      r.isSelected = false;
    }
    reason.isSelected = true;
    isOtherSelected = reason.isOther;
    if (!reason.isOther) otherReasonController.clear();
    notify();
  }

  Future<void> submitReport() async {
    if (isSubmittingReport) return;
    if (isOtherSelected && otherReasonController.text.trim().isEmpty) {
      AppSnackBar.error("Please tell us your reason");
      return;
    }
    isSubmittingReport = true;
    notify();
    await DemoApi.call(); // TODO(API): submit problem report
    if (isClosed) return;
    isSubmittingReport = false;
    notify();
    appRouter.getBack();
    AppSnackBar.success("Report submitted successfully! ✅");
  }

  // Block
  Future<void> blockUser() async {
    if (isBlocking) return;
    isBlocking = true;
    notify();
    await DemoApi.call(); // TODO(API): block user
    if (isClosed) return;
    isBlocking = false;
    notify();
    appRouter.getBack();
    AppSnackBar.success("User blocked successfully 🚫");
  }

  // Support
  Future<void> submitSupport() async {
    if (isSubmittingSupport) return;
    isSubmittingSupport = true;
    notify();
    await DemoApi.call(); // TODO(API): send support request
    if (isClosed) return;
    isSubmittingSupport = false;
    notify();
    appRouter.getBack();
    AppSnackBar.success("Support request sent successfully! ✅");
  }



  @override
  Future<void> close() async {
    reviewController.dispose();
    supportSubjectController.dispose();
    supportDescController.dispose();
    otherReasonController.dispose();
    _timer?.cancel();
    return super.close();
  }

  void onInit() {
    
    final args = planKeyArg;
    if (args != null && args.isNotEmpty) _planKey = args;
    final store = PlanStateService.to;
    hasJoined = store.isJoined(_planKey);
    notify();
    initLockTimer(store.lockUntilFor(_planKey, const Duration(seconds: 35)));
    _load();
  }
}