import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/shared/widget/AppLoader/app_loader.dart';
import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';
import 'package:petriks_flutter_app/shared/widget/app_snack_bar/app_snack_bar.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/shared/widget/AppDialog/app_dialog.dart';
import 'package:petriks_flutter_app/features/community/cubit/my_community_cubit.dart';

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
class MyCommunityDetailCubit extends SafeCubit<int> {
  MyCommunityDetailCubit({this.community}) : super(0) { onInit(); }

  /// Route arg (GetX `Get.arguments is MyCommunityModel`).
  final MyCommunityModel? community;
  void notify() { if (!isClosed) emit(state + 1); }

  MyCommunityModel? communityItem;
  var isOwner = false;

  void onInit() {
    
    final community = this.community;
    if (community != null) {
      communityItem = community;
      isOwner = community.role.toLowerCase() == 'owner';
    }
    _load();
  }

  // ---- First load ----
  bool isLoading = true;
  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch my community detail (groups, competitions, progress table)
    if (isClosed) return;
    isLoading = false;
    notify();
  }

  // ---- Action loading flags ----
  bool isSaving = false;

  // ---- Groups ----
  List<GroupItem> groups = [
    GroupItem(
      image: 'assets/images/football_play.jpg',
      name: 'Morning Runners',
      memberCount: '1,248',
    ),
    GroupItem(
      image: 'assets/images/fotball_img.jpg',
      name: 'Morning Runners',
      memberCount: '1,248',
    ),
  ];

  // ---- Progress Table ----
  List<ProgressTeam> progressTeams = [
    const ProgressTeam(
      position: '01',
      emoji: '⚡',
      name: 'Neon Vipers',
      city: 'London 3',
      matches: 12,
      wins: 11,
      draws: 1,
      losses: 0,
    ),
    const ProgressTeam(
      position: '02',
      emoji: '🌅',
      name: 'Morning Run',
      city: 'London 2',
      matches: 12,
      wins: 11,
      draws: 1,
      losses: 0,
    ),
    const ProgressTeam(
      position: '03',
      emoji: '⚡',
      name: 'Neon Vipers',
      city: 'London 1',
      matches: 12,
      wins: 11,
      draws: 1,
      losses: 0,
    ),
  ];

  List<CompetitionItem> competitions = [
    const CompetitionItem(
      emoji: '🚀',
      title: 'Creative Sprint 2024',
      status: 'Upcoming (Starts in 2d)',
      isUpcoming: true,
    ),
    const CompetitionItem(
      emoji: '🧁',
      title: 'Winter Showcase',
      status: 'Completed 15 Jan',
      isUpcoming: false,

    ),
    const CompetitionItem(
      emoji: '🌅',
      title: 'Football Match',
      status: 'Next Monday',
      isUpcoming: true,
    ),
  ];

  // ── Edit Community ──
  var coverImagePath = '';
  var nameController = TextEditingController(text: 'Coffee Time');
  var descController = TextEditingController(
    text:
        'We are a collective of high-performance movers who treat the concrete as our playground.',
  );

  var availableLanguages = const [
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
  var selectedLanguages = <String>['English', 'Spanish'];
  var preferredLanguage = 'English';
  var customLanguageController = TextEditingController();
  var showCustomLanguageField = false;

  void addLanguage(String lang) {
    if (lang == ConstString.otherAddLanguageManually) {
      showCustomLanguageField = true;
    } else {
      if (!selectedLanguages.contains(lang)) selectedLanguages.add(lang);
    }
    notify();
  }

  void addCustomLanguage() {
    final lang = customLanguageController.text.trim();
    if (lang.isNotEmpty && !selectedLanguages.contains(lang)) {
      selectedLanguages.add(lang);
      customLanguageController.clear();
      showCustomLanguageField = false;
      notify();
    }
  }

  void removeLanguage(String lang) { selectedLanguages.remove(lang); notify(); }

  var allInterests = const [
    {'label': 'Coffee & Brunch', 'icon': 'assets/icons/cofee_icon.svg'},
    {'label': 'Hiking & Outdoors', 'icon': 'assets/icons/hiking_icon.svg'},
    {'label': 'Art & Museums', 'icon': 'assets/icons/art_icon.svg'},
    {'label': 'Fitness', 'icon': 'assets/icons/fitness_icon.svg'},
    {'label': 'Board games', 'icon': 'assets/icons/board_game_icon.svg'},
    {'label': 'Food', 'icon': 'assets/icons/food_icon.svg'},
  ];
  var selectedInterests = <Map<String, String>>[
    {'label': 'Coffee & Brunch', 'icon': 'assets/icons/cofee_icon.svg'},
    {'label': 'Hiking & Outdoors', 'icon': 'assets/icons/hiking_icon.svg'},
  ];

  void toggleInterest(Map<String, String> item) {
    final exists = selectedInterests.any((s) => s['label'] == item['label']);
    if (exists) {
      selectedInterests.removeWhere((s) => s['label'] == item['label']);
    } else {
      selectedInterests.add(item);
    }
    notify();
  }

  Future<void> pickFromGallery() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) { coverImagePath = picked.path; notify(); }
  }

  Future<void> pickFromCamera() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.camera);
    if (picked != null) { coverImagePath = picked.path; notify(); }
  }

  Future<void> onSave() async {
    if (nameController.text.trim().isEmpty) {
      AppSnackBar.error('Community name cannot be empty');
      return;
    }
    if (isSaving) return;
    isSaving = true;
    notify();
    await DemoApi.call(); // TODO(API): update community
    if (isClosed) return;
    isSaving = false;
    notify();
    appRouter.getBack();
    AppSnackBar.success('Community updated successfully! ✅');
  }

  // ---- Actions ----
  void onViewGroup(GroupItem item) =>
      appRouter.push(MyGroupDetailRoute(canManage: isOwner));

  void toCreateGroup() => appRouter.push(const CreateGroupRoute());

  void toCreateCompetition() => appRouter.push(ChooseGroupsRoute());

  // Edit Community
  void onEditCommunity() {
    // GetX used Get.create → EditCommunity got a fresh controller.
    appRouter.push(EditCommunityRoute());
  }
  void onDeleteCommunity() {
    AppDialog.show(
      title: "Delete Community",
      message: "Are you sure you want to delete this community? This action cannot be undone.",
      icon: Icons.delete_outline_rounded,
      iconBackgroundColor: Colors.red.withAlpha(30),
      iconColor: Colors.red,
      primaryButtonText: "Delete",
      primaryButtonColor: Colors.red,
      secondaryButtonText: "Cancel",
      onPrimaryTap: () async {
        appRouter.getBack(); // Close dialog
        await AppLoadingOverlay.run(() => DemoApi.call()); // TODO(API): delete community
        if (isClosed) return;
        appRouter.getBack(); // Close screen/sheet
        AppSnackBar.success("Community deleted successfully.");
      },
    );
  }



  void confirmJoinGroup() {
    appRouter.getBack();
  }

  void goToCommunityChat() => appRouter.getBack();

  void backToDiscovery() => appRouter.getBack();

  @override
  Future<void> close() async {
    nameController.dispose();
    descController.dispose();
    customLanguageController.dispose();
    return super.close();
  }
}

// class JoinSuccessSheet extends StatelessWidget {
//   const JoinSuccessSheet({super.key});
//   @override
//   Widget build(BuildContext context) => const SizedBox.shrink();
// }
