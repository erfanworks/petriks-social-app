import 'package:petriks_flutter_app/features/navbar/cubit/navbar_cubit.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';

import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/widget/AppDialog/app_dialog.dart';
// ---- Models ----
class GroupItem {
  final String image;
  final String name;
  final String memberCount;

  GroupItem({
    required this.image,
    required this.name,
    required this.memberCount,
  });
}

class CompetitionItem {
  final String emoji;
  final String title;
  final String status;
  final bool isUpcoming;

  const CompetitionItem({
    required this.emoji,
    required this.title,
    required this.status,
    required this.isUpcoming,
  });
}

class ProgressTeam {
  final String position;
  final String emoji;
  final String name;
  final String city;
  final int matches;
  final int wins;
  final int draws;
  final int losses;

  const ProgressTeam({
    required this.position,
    required this.emoji,
    required this.name,
    required this.city,
    required this.matches,
    required this.wins,
    required this.draws,
    required this.losses,
  });
}

class JoinableGroup {
  final String image;
  final String name;
  final String activeMembers;
  bool isSelected = false;

  JoinableGroup({
    required this.image,
    required this.name,
    required this.activeMembers,
  }) : isSelected = false;
}

// ---- Community Detail Controller ----
class CommunityDetailCubit extends SafeCubit<int> {
  CommunityDetailCubit() : super(0) {
    _load();
  }
  void notify() { if (!isClosed) emit(state + 1); }

  // ---- First load ----
  bool isLoading = true;
  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch community detail (groups, competitions, progress table)
    if (isClosed) return;
    isLoading = false;
    notify();
  }

  // ---- Action loading flags ----
  bool isJoiningGroup = false;

  bool hasJoined = false;
  var showUpgradeGate = true;
  // ---- Groups ----
  List<GroupItem> groups = [
    GroupItem(image: 'assets/images/football_play.jpg', name: 'Morning Runners', memberCount: '1,248'),
    GroupItem(image: 'assets/images/fotball_img.jpg', name: 'Morning Runners', memberCount: '1,248'),
    GroupItem(image: 'assets/images/football_play.jpg', name: 'Morning Runners', memberCount: '1,248'),
  ];

  // ---- Progress Table ----
  List<ProgressTeam> progressTeams = [
    const ProgressTeam(position: '01', emoji: '⚡', name: 'Neon Vipers', city: 'London 3', matches: 12, wins: 11, draws: 1, losses: 0),
    const ProgressTeam(position: '02', emoji: '🌅', name: 'Morning Run', city: 'London 2', matches: 12, wins: 11, draws: 1, losses: 0),
    const ProgressTeam(position: '03', emoji: '⚡', name: 'Neon Vipers', city: 'London 1', matches: 12, wins: 11, draws: 1, losses: 0),
  ];

  // ---- Competitions ----
  List<CompetitionItem> competitions = [
    const CompetitionItem(emoji: '🚀', title: 'Creative Sprint 2024', status: 'Upcoming (Starts in 2d)', isUpcoming: true),
    const CompetitionItem(emoji: '🧁', title: 'Winter Showcase', status: 'Completed 15 Jan', isUpcoming: false),
  ];

  // ---- Join Group ----
  List<JoinableGroup> joinableGroups = <JoinableGroup>[
    JoinableGroup(image: 'assets/images/football_play.jpg', name: 'Urban Sprinters', activeMembers: '42 ACTIVE MEMBERS'),
    JoinableGroup(image: 'assets/images/football_play.jpg', name: 'Trail Blazers', activeMembers: '18 ACTIVE MEMBERS'),
    JoinableGroup(image: 'assets/images/football_play.jpg', name: 'Trail Blazers', activeMembers: '18 ACTIVE MEMBERS'),
    JoinableGroup(image: 'assets/images/football_play.jpg', name: 'Trail Blazers', activeMembers: '18 ACTIVE MEMBERS'),
    JoinableGroup(image: 'assets/images/football_play.jpg', name: 'Trail Blazers', activeMembers: '18 ACTIVE MEMBERS'),
  ];

  // ---- Actions ----
  bool isGroupLoading = false;
  void onViewGroup(GroupItem item) {
    isGroupLoading = true;
    notify();
    appRouter.push(GroupDetailRoute(cubit: this));
    _loadGroup();
  }

  Future<void> _loadGroup() async {
    await DemoApi.load(); // TODO(API): fetch group detail
    if (isClosed) return;
    isGroupLoading = false;
    notify();
  }

  void onJoinCommunity() => appRouter.push(JoinGroupRoute(cubit: this));

  void onJoinGroup() => appRouter.push(JoinGroupRoute(cubit: this));

  void selectGroup(JoinableGroup selected) {
    for (final g in joinableGroups) {
      g.isSelected = false;
    }
    selected.isSelected = true;
    notify();
  }

  Future<void> confirmJoinGroup(BuildContext context) async {
    if (isJoiningGroup) return;
    isJoiningGroup = true;
    notify();
    await DemoApi.call(); // TODO(API): join community with selected group
    if (isClosed) return;
    isJoiningGroup = false;

    hasJoined = true;
    notify();

    NavbarCubit.current?.highlightMyPlan();

    AppDialog.show(
      icon: Icons.check,
      iconColor: ConstColor.primaryColor,
      iconBackgroundColor: ConstColor.primaryColor.withAlpha(30),
      title: "You're in! 🎉",
      content: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: TextStyle(fontSize: 14.sp, color: ConstColor.textColor),
          children: [
            const TextSpan(text: 'Welcome to '),
            const TextSpan(
              text: 'Urban Athletes',
              style: TextStyle(fontWeight: FontWeight.w700, color: ConstColor.primaryColor),
            ),
            const TextSpan(text: '. You can now participate in discussions and join upcoming plans.'),
          ],
        ),
      ),
      buttons: [
        AppDialogButton(
          label: ConstString.goTOCommunityChat,
          icon: Icons.chat_bubble_outline_rounded,
          gradient: const [ConstColor.primaryDeepColor, ConstColor.primaryColor],
          onTap: () {
            appRouter.getBack();
            appRouter.push(DirectChatRoute());
          },
        ),
        AppDialogButton(
          label: ConstString.backToDiscovery,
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

  void goToCommunityChat() => appRouter.getBack();

  void backToDiscovery() => appRouter.getBack();
}
