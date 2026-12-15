import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/shared/widget/AppLoader/app_loader.dart';
import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';

import 'package:petriks_flutter_app/shared/widget/app_snack_bar/app_snack_bar.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/widget/AppDialog/app_dialog.dart';

////// Models
class RosterGroup {
  final String image;
  final String name;
  final String memberCount;
  final List<String> avatars;
  final int extraCount;

  const RosterGroup({
    required this.image,
    required this.name,
    required this.memberCount,
    required this.avatars,
    required this.extraCount,
  });
}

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

///// Controller
class ViewCompetitionCubit extends SafeCubit<int> {
  ViewCompetitionCubit() : super(0) { onInit(); }
  void notify() { if (!isClosed) emit(state + 1); }

  ///// State
  bool isRegistered = false;
  bool isCompleted = false;
  var isOwner = false;
  var lockTimer = '';
  Timer? _timer;
  DateTime? lockUntil;
  var attendanceConfirmed = false;

  ///// Loading
  bool isLoading = true;
  bool isConfirmingAttendance = false;
  bool isConfirmingResult = false;

  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch competition detail (roster, locations, chat)
    if (isClosed) return;
    isLoading = false;
    notify();
  }

  bool get isLocked => lockTimer.isEmpty && lockUntil != null;

  void setOwner(bool value) { isOwner = value; notify(); }

  void initLockTimer(DateTime lockUntilTime) {
    lockUntil = lockUntilTime;
    _startCountdown();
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

  //// Select Winner (0=GroupA, 1=GroupB, 2=Draw)
  int selectedWinner = 0;

  ///// Notes
  var notesController = TextEditingController();
  List<RosterGroup> rosterGroups = [
    const RosterGroup(
      image: 'assets/images/hank_out_party_img.jpg',
      name: 'Group A',
      memberCount: '6 Members Registered',
      avatars: [
        'assets/images/person1_img.jpg',
        'assets/images/onboarding5_img.jpg',
        'assets/images/hank_out_party_img.jpg',
      ],
      extraCount: 9,
    ),
    const RosterGroup(
      image: 'assets/images/hank_out_park_party_img.jpg',
      name: 'Group B',
      memberCount: '8 Members Registered',
      avatars: [
        'assets/images/person1_img.jpg',
        'assets/images/onboarding5_img.jpg',
      ],
      extraCount: 6,
    ),
  ];

  List<LocationVoteItem> locationVotes = <LocationVoteItem>[
    const LocationVoteItem(
      image: 'assets/images/location_img1.jpg',
      name: 'Green Fields Arena',
      votes: 2,
      totalVotes: 5,
      isSelected: false,
    ),
    const LocationVoteItem(
      image: 'assets/images/location_img2.jpg',
      name: 'Central Sports Complex',
      votes: 3,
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


  void onRegister() {
    final teamName = rosterGroups[0].name;

    AppDialog.show(
      icon: Icons.assignment_ind_outlined,
      iconBackgroundColor: ConstColor.primaryColor.withAlpha(30),
      iconColor: ConstColor.primaryColor,
      title: 'Register Confirmation',
      titleColor: const Color(0xFF2E7D32),
      content: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: TextStyle(
            fontSize: 14.sp,
            color: ConstColor.textColor,
          ),
          children: [
            const TextSpan(text: 'You are about to register for this competition as a member of '),
            TextSpan(
              text: teamName,
              style: const TextStyle(fontWeight: FontWeight.w700, color: ConstColor.black),
            ),
          ],
        ),
      ),
      secondaryButtonText: ConstString.cancel,
      onSecondaryTap: () => appRouter.getBack(),
      primaryButtonText: ConstString.confirm,
      onPrimaryTap: () async {
        appRouter.getBack();
        await AppLoadingOverlay.run(() => DemoApi.call()); // TODO(API): register for competition
        if (isClosed) return;
        _showRegisterSuccessDialog(teamName);
      },
    );
  }

  void _showRegisterSuccessDialog(String teamName) {
    AppDialog.show(
      icon: Icons.check,
      iconBackgroundColor: const Color(0xFF22C55E),
      iconColor: Colors.white,
      title: 'Awesome!',
      titleColor: ConstColor.grey,
      message: "You're successfully registered",
      primaryButtonText: 'Done',
      onPrimaryTap: () {
        appRouter.getBack();
        isRegistered = true;
        notify();
      },
      autoDismissDuration: const Duration(seconds: 3),
      onAutoDismiss: () {
        isRegistered = true;
        notify();
      },
    );
  }

  Future<void> selectLocation(LocationVoteItem selected) async {
    if (!isRegistered) {
      AppSnackBar.message("Please register to vote for a location.");
      return;
    }
    if (isLocked) return;
    await AppLoadingOverlay.run(() => DemoApi.call()); // TODO(API): vote for match location
    if (isClosed) return;
    for (int i = 0; i < locationVotes.length; i++) {
      locationVotes[i] = locationVotes[i].copyWith(
        isSelected: locationVotes[i] == selected,
      );
    }
    notify();
  }

  void onNavigate() {
    appRouter.push(PlanMapRoute());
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
    AppSnackBar.success("Attendance confirmed successfully! 🎉");
  }

  void onChat() {
    appRouter.push(const GroupPlanChatRoute());
  }

  void onMarkCompleted() => appRouter.push(AddMatchResultRoute(cubit: this));

  void onEditCompetition() => appRouter.push(SetMatchDetailsRoute());

  void onInviteFriends() {
    appRouter.push(const InviteFriendsListRoute());
  }

  void backToHome() =>
  appRouter.replaceAll([NavBarRoute()]);

  void selectWinner(int index) { selectedWinner = index; notify(); }

  Future<void> confirmResult() async {
    if (isConfirmingResult) return;
    isConfirmingResult = true;
    notify();
    await DemoApi.call(); // TODO(API): submit match result (winner + notes)
    if (isClosed) return;
    isConfirmingResult = false;
    isCompleted = true;
    notify();
    // appRouter.getBack();
    appRouter.push(FinalScoreRoute(cubit: this));
    AppSnackBar.success("Match result confirmed successfully.✅");
  }

  void onEditResult() => appRouter.push(AddMatchResultRoute(cubit: this));

  void onInit() {
    
    initLockTimer(DateTime.now().add(const Duration(seconds: 30)));
    _load();
  }

  @override
  Future<void> close() async {
    notesController.dispose();
    _timer?.cancel();
    return super.close();
  }
}