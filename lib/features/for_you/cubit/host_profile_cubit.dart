import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/shared/widget/AppDialog/app_confirm_dialog.dart';
import 'package:petriks_flutter_app/shared/widget/BlockService/block_service.dart';
import 'package:petriks_flutter_app/shared/widget/app_snack_bar/app_snack_bar.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/shared/widget/AppLoader/app_loader.dart';

class HostProfileCubit extends SafeCubit<int> {
  HostProfileCubit() : super(0) { _load(); }
  void notify() { if (!isClosed) emit(state + 1); }

  // ---- Loading states (frontend phase: DemoApi) ----
  bool isLoading = true;
  bool isFollowLoading = false;
  bool isSubmittingReport = false;

  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch host profile
    if (isClosed) return;
    isLoading = false;
    notify();
  }

  var selectedReason = '';
  var selectedUrgency = 'High';
  var isReportSubmitted = false;
  var otherReasonController = TextEditingController();

  String get finalReason => selectedReason == 'Other'
      ? otherReasonController.text.trim()
      : selectedReason;

  String get _userName => name.split(',').first.trim();
  bool get isBlocked => BlockService.to.isBlocked(_userName);

  List<String> reportReasons = [
    'Inappropriate behaviour',
    'Harassment or bullying',
    'Spam or fake account',
    'Unsafe or suspicious activity',
    'Other',
  ];

  List<String> urgencyLevels = ['Low', 'Medium', 'High'];

  var name = 'Oliver, 26';
  var location = 'London';
  var languages = 'English, French';
  var bio =
      'Passionate about exploring local culture and finding the best street food in London. Always up for a friendly cricket match or a tech talk!';
  var followers = '24 Followers';
  var following = '18 Following';
  var mutualCount = '2 mutual connections you both know';
  var isVerified = true;
  var isFollowing = false;

  List<Map<String, String>> aboutStats = [
    {'label': 'Preference', 'value': '1:1', 'icon': 'assets/icons/both_person_icon.svg'},
    {'label': 'Energy', 'value': 'Social', 'icon': 'assets/icons/energy_icon.svg'},
    {'label': 'Travel', 'value': 'Flexible', 'icon': 'assets/icons/watch_icon.svg'},
  ];

  List<Map<String, String>> interests = [
    {'label': 'Coffee & Brunch', 'icon': 'assets/icons/cofee_cup_icon.svg'},
    {'label': 'Hiking & Outdoors', 'icon': 'assets/icons/hiking_outdoors_icon.svg'},
    {'label': 'Art & Museums', 'icon': 'assets/icons/art_icon.svg'},
    {'label': 'Travel', 'icon': 'assets/icons/travel_icon.svg'},
    {'label': 'Cooking', 'icon': 'assets/icons/cooking_icon.svg'},
    {'label': 'Photography', 'icon': 'assets/icons/camera_icon.svg'},
    {'label': 'Live Music', 'icon': 'assets/icons/music_icon.svg'},
  ];

  List<Map<String, String>> badges = [
    {'label': 'On-time host', 'sub': '12 Plans', 'icon': 'assets/icons/watch_icon.svg'},
    {'label': 'Inclusive host', 'sub': 'All Welcome', 'icon': 'assets/icons/profile_icon.svg'},
    {'label': 'Quick reply', 'sub': 'Under 2 HR', 'icon': 'assets/icons/energy_icon.svg'},
  ];

  List<Map<String, String>> communityIndicators = [
    {
      'label': 'Newcomer friendly',
      'sub': 'Actively welcomes members joining for their first time',
      'icon': 'assets/icons/newcommer_icon.svg',
    },
    {
      'label': 'Multilingual host',
      'sub': 'English, Spanish, French',
      'icon': 'assets/icons/translate_icon.svg',
    },
  ];

  List<Map<String, String>> plans = [
    {
      'title': 'Weekend Coding Retreat',
      'location': 'Shoreditch Innovation Lab',
      'date': 'Saturday, 10:00 AM',
      'tag': 'HOSTED',
    },
    {
      'title': 'Weekend Coding Retreat',
      'location': 'Shoreditch Innovation Lab',
      'date': 'Saturday, 10:00 AM',
      'tag': 'HOSTED',
    },
  ];

  List<Map<String, String>> communities = [
    {'name': 'Urban Athletes', 'sub': '12 Group', 'image': 'assets/images/hank_out_park_party_img.jpg'},
    {'name': 'Urban Athletes', 'sub': '12 Group', 'image': 'assets/images/hank_out_party_img.jpg'},
  ];

  bool _guardBlocked() {
    if (!isBlocked) return false;
    AppSnackBar.message('Unblock $_userName to continue');
    return true;
  }

  Future<void> toggleFollow() async {
    if (isFollowLoading) return;
    if (_guardBlocked()) return;
    isFollowLoading = true;
    notify();
    await DemoApi.call(); // TODO(API): follow / unfollow host
    if (isClosed) return;
    isFollowLoading = false;
    isFollowing = !isFollowing;
    notify();
  }

  void onMessage() {
    if (_guardBlocked()) return;
    appRouter.push(DirectChatRoute());
  }

  void onBlockTap() {
    if (isBlocked) {
      AppConfirmDialog.show(
        title: 'Unblock $_userName?',
        message: 'They will be able to message you and see your profile again.',
        confirmText: 'Unblock',
        icon: Icons.lock_open_rounded,
        isDestructive: false,
        onConfirm: () async {
          await AppLoadingOverlay.run(() => DemoApi.call()); // TODO(API): unblock user
          if (isClosed) return;
          BlockService.to.unblock(_userName);
          notify();
          AppSnackBar.success('$_userName unblocked');
        },
      );
      return;
    }
    AppConfirmDialog.show(
      title: 'Block $_userName?',
      message:
          "They won't be able to message you or see your profile, and you won't see theirs. You can unblock them later.",
      confirmText: 'Block',
      icon: Icons.block_rounded,
      onConfirm: () async {
        await AppLoadingOverlay.run(() => DemoApi.call()); // TODO(API): block user
        if (isClosed) return;
        BlockService.to.block(
          name: _userName,
          image: 'assets/images/onboarding2_img.jpg',
        );
        notify();
        appRouter.getBack(); // প্রোফাইল বন্ধ
        AppSnackBar.success('$_userName blocked');
      },
    );
  }

  void selectReason(String reason) {
    selectedReason = reason;
    if (reason != 'Other') otherReasonController.clear();
    notify();
  }

  void selectUrgency(String level) { selectedUrgency = level; notify(); }

  Future<void> submitReport() async {
    if (isSubmittingReport) return;
    if (selectedReason.isEmpty) return;
    if (selectedReason == 'Other' &&
        otherReasonController.text.trim().isEmpty) {
      AppSnackBar.error("Please tell us your reason");
      return;
    }
    isSubmittingReport = true;
    notify();
    await DemoApi.call(); // TODO(API): submit user report
    if (isClosed) return;
    isSubmittingReport = false;
    isReportSubmitted = true;
    notify();
  }

  void resetReport() {
    selectedReason = '';
    selectedUrgency = 'High';
    isReportSubmitted = false;
    otherReasonController.clear();
    notify();
  }

  @override
  Future<void> close() async {
    otherReasonController.dispose();
    return super.close();
  }
}
