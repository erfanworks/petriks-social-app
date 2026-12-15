import 'package:petriks_flutter_app/features/navbar/cubit/navbar_cubit.dart';
import 'package:petriks_flutter_app/shared/utils/list_extensions.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/shared/widget/app_snack_bar/app_snack_bar.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';

import 'package:petriks_flutter_app/shared/widget/BlockService/block_service.dart';
import 'package:petriks_flutter_app/shared/widget/JoinedParticipantsSheet/joined_participants_sheet.dart';
import 'package:petriks_flutter_app/shared/widget/AppDialog/app_dialog.dart';
import 'package:petriks_flutter_app/shared/widget/SelectPackageSheet/select_package_sheet.dart';
import 'package:petriks_flutter_app/features/for_you/widgets/join_confirmation_sheet.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/shared/widget/AppLoader/app_loader.dart';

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

class PlanDetailsCubit extends SafeCubit<int> {
  PlanDetailsCubit() : super(0) { onInit(); }
  void notify() { if (!isClosed) emit(state + 1); }

  bool hasJoined = false;
  bool showBoostGate = true;

  // ---- Loading states (frontend phase: DemoApi) ----
  bool isLoading = true;
  bool isJoining = false;
  bool isConfirmingAttendance = false;
  bool isSubmittingReview = false;
  bool isPlanningAgain = false;
  bool isSubmittingReport = false;
  bool isBlocking = false;
  bool isSubmittingSupport = false;
  bool _joinSheetOpen = false;

  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch plan details
    if (isClosed) return;
    isLoading = false;
    notify();
  }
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


  void selectLocation(LocationVoteItem selected) {
    for (int i = 0; i < locationVotes.length; i++) {
      locationVotes[i] = locationVotes[i].copyWith(
        isSelected: locationVotes[i] == selected,
      );
    }
    notify();
  }

  void _startCountdown() {
    _timer?.cancel();
    _tick();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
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

  bool meetupHappened = true;
  int selectedVibe = 2;
  List<String> vibes = [
    'Electric',
    'Chill',
    'Unreal',
    'Awkward',
    'Boring',
  ];
  List<String> vibeEmojis = ['⚡', '😌', '🔥', '🤡', '😴'];
  var reviewController = TextEditingController();

  List<ReportReason> reportReasons = [
    ReportReason(label: 'Inappropriate behaviour'),
    ReportReason(label: 'Harassment or bullying'),
    ReportReason(label: 'Spam or fake account'),
    ReportReason(label: 'Unsafe or suspicious activity'),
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

  var supportSubjectController = TextEditingController();
  var supportDescController = TextEditingController();


  void showSelectPackageSheet() {
    showModalBottomSheet(context: appRouter.navigatorKey.currentContext!, isScrollControlled: true, backgroundColor: Colors.transparent, builder: (_) => SelectPackageSheet(
        onConfirm: () {
          appRouter.getBack();
          showBoostGate = false;
          notify();
          // showJoinSheet();
        },
      ));
  }

  // TODO(API): API থেকে joined user আসলে এই list বদলে দেবেন
  List<JoinedParticipant> joinedParticipants = const [
    JoinedParticipant(name: 'Alex Rivera', image: 'assets/images/person1_img.jpg'),
    JoinedParticipant(name: 'Marcus Chen', image: 'assets/images/onboarding5_img.jpg'),
    JoinedParticipant(name: 'Petris', image: 'assets/images/onboarding3_img.jpg'),
  ];

  void showJoinedParticipants() {
    JoinedParticipantsSheet.show(
      participants: joinedParticipants
          .where((p) => !BlockService.to.isBlocked(p.name))
          .toList(),
      maxCount: 6,
    );
  }

  void showJoinSheet() {
    _joinSheetOpen = true;
    showModalBottomSheet(context: appRouter.navigatorKey.currentContext!, isScrollControlled: true, backgroundColor: Colors.transparent, builder: (_) => JoinConfirmationSheet(controller: this))
        .whenComplete(() => _joinSheetOpen = false);
  }

  Future<void> confirmJoin() async {
    if (isJoining) return;
    isJoining = true;
    notify();
    await DemoApi.call(); // TODO(API): join plan
    if (isClosed) return;
    isJoining = false;
    // Only close the sheet if it is still open (it may have been dismissed
    // while the request was running) — never pop the details screen.
    if (_joinSheetOpen) {
      Navigator.of(appRouter.navigatorKey.currentContext!).pop();
    }
    hasJoined = true;
    notify();
    AppSnackBar.success("Joined successfully");

    NavbarCubit.current?.highlightMyPlan();
  }

  void leavePlan() {
    AppDialog.show(
      title: "Leave Plan",
      message: "Are you sure you want to leave this plan?",
      icon: Icons.logout_rounded,
      iconBackgroundColor: Colors.red.withAlpha(30),
      iconColor: Colors.red,
      primaryButtonText: "Leave Plan",
      primaryButtonColor: Colors.red,
      secondaryButtonText: "Cancel",
      onPrimaryTap: () async {
        appRouter.getBack(); // dialog বন্ধ
        await AppLoadingOverlay.run(() => DemoApi.call()); // TODO(API): leave plan
        if (isClosed) return;
        hasJoined = false;
        notify();
        AppSnackBar.message("You have left the plan");
      },
    );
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
    appRouter.push(HelpCenterRoute(cubit: this));
    AppSnackBar.success("Attendance successfully 🎉", seconds: 2);
  }

  void onSelectVibe(int index) { selectedVibe = index; notify(); }

  Future<void> submitReview() async {
    if (isSubmittingReview) return;
    isSubmittingReview = true;
    notify();
    await DemoApi.call(); // TODO(API): submit review / vibe
    if (isClosed) return;
    isSubmittingReview = false;
    notify();
    appRouter.push(NavBarRoute());
    AppSnackBar.success("Review submitted successfully! ✅", seconds: 3);
  }

  Future<void> planAgain() async {
    if (isPlanningAgain) return;
    isPlanningAgain = true;
    notify();
    await DemoApi.call(); // TODO(API): send plan-again request to host
    if (isClosed) return;
    isPlanningAgain = false;
    notify();
    appRouter.push(NavBarRoute());
    AppSnackBar.success("Your request has been sent to the host. ✅", seconds: 4);
  }

  void goToAttendanceTips() => appRouter.push(const AttendanceTipsRoute());

  void goToReportProblem() => appRouter.push(ReportProblemRoute(cubit: this));

  void goToBlockUser() => appRouter.push(BlockUserRoute(cubit: this));
  void goHowDidItGo() => appRouter.push(HowDidItGoRoute(cubit: this));
  void goToSupportHelp() => appRouter.push(SupportHelpRoute(cubit: this));

  void selectReason(ReportReason reason) {
    for (final r in reportReasons) {
      r.isSelected = false;
    }
    reason.isSelected = true;
    isOtherSelected = reason.isOther;
    if (!reason.isOther) otherReasonController.clear();
    notify();
  }

  void selectTime(int index) { selectedTimeIndex = index; notify(); }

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

  Future<void> blockUser() async {
    if (isBlocking) return;
    isBlocking = true;
    notify();
    await DemoApi.call(); // TODO(API): block user
    if (isClosed) return;
    isBlocking = false;
    // স্ক্রিনে "Marcus Chen" ও person1_img হার্ডকোড করা আছে, তাই এখানেও একই
    BlockService.to.block(
      name: 'Marcus Chen',
      image: 'assets/images/person1_img.jpg',
    );
    notify();
    appRouter.getBack();
    AppSnackBar.success("User blocked successfully 🚫");
  }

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
    
    // initLockTimer(DateTime.now().add(const Duration(hours: 2, minutes: 30)));
    initLockTimer(DateTime.now().add(const Duration(seconds: 35)));
    _load();
  }
}