import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/shared/widget/AppLoader/app_loader.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:image_picker/image_picker.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/shared/widget/MediaPickerBottomSheet/media_picker_bottom_sheet.dart'; // TODO: adjust to actual relative path

class InterestModel {
  final String icon;
  final String label;
  const InterestModel({required this.icon, required this.label});
}

class CommunityModel {
  final String image;
  final String name;
  final String memberCount;
  const CommunityModel({required this.image, required this.name, required this.memberCount});
}

class BadgeModel {
  final String icon;
  final String title;
  final String subtitle;
  const BadgeModel({required this.icon, required this.title, required this.subtitle});
}

class InviteFriendModel {
  final String image;
  final String name;
  final String username;
  bool isInvited;
  InviteFriendModel({
    required this.image,
    required this.name,
    required this.username,
    bool invited = false,
  }) : isInvited = invited;
}

class ProfileCubit extends SafeCubit<int> {
  ProfileCubit() : super(0) {
    _load();
  }
  void notify() { if (!isClosed) emit(state + 1); }

  /// First load of the profile data.
  bool isLoading = true;

  /// Indexes of friends whose invite request is in flight.
  final invitingIndexes = <int>{};

  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch my profile
    if (isClosed) return;
    isLoading = false;
    notify();
  }

  /// The ProfileCubit of the mounted Profile tab (GetX `Get.find<ProfileController>`),
  /// shared with EditProfile / InviteFriendsList like the GetX singleton was.
  static final List<ProfileCubit> _alive = [];
  static ProfileCubit? get current => _alive.isEmpty ? null : _alive.last;

  ProfileCubit register() {
    _alive.add(this);
    return this;
  }

  var userName         = 'Oliver, 26';
  var userLocation     = 'London';
  var userLanguages  = 'English, French';
  var userBio          = 'Passionate about exploring local culture and finding the best street food in London. Always up for a friendly cricket match or a tech talk!';
  var followerCount = 24;
  var followingCount = 18;
  var isPremium = true;
  var preferenceLabel = '1:1';
  var energyLabel    = 'Social';
  var travelLabel    = 'Flexible';
  final availabilityTitle    = 'Weekday evenings';
  var availabilitySubtitle = 'Perfect for after-work hangouts and dinners.';
  var moodEmoji = '🙏';
  var moodTitle = 'Do something calm';

  // ===== ADDED: Intro Video state =====
  String? introVideoPath;
  var isIntroVideoActionVisible = false;
  // =====================================

  var interests = <InterestModel>[
    const InterestModel(icon: 'assets/icons/cofee_cup_icon.svg',  label: 'Coffee & Brunch'),
    const InterestModel(icon: 'assets/icons/hiking_outdoors_icon.svg',  label: 'Hiking & Outdoors'),
    const InterestModel(icon: 'assets/icons/art_icon.svg',     label: 'Art & Museums'),
    const InterestModel(icon: 'assets/icons/travel_icon.svg',  label: 'Travel'),
    const InterestModel(icon: 'assets/icons/cooking_icon.svg', label: 'Cooking'),
    const InterestModel(icon: 'assets/icons/camera_icon.svg',   label: 'Photography'),
    const InterestModel(icon: 'assets/icons/music_icon.svg',   label: 'Live Music'),
  ];

  var badges = <BadgeModel>[
    const BadgeModel(icon: 'assets/icons/clock_icon.svg',     title: 'On-time host',   subtitle: '12 Plans'),
    const BadgeModel(icon: 'assets/icons/person_icon.svg', title: 'Inclusive host', subtitle: '45 Meetme'),
    const BadgeModel(icon: 'assets/icons/energy_icon.svg',     title: 'Quick reply',    subtitle: 'Under 2 HR'),
  ];

  var indicators = <BadgeModel>[
    const BadgeModel(icon: 'assets/icons/newcommer_icon.svg',     title: 'Newcomer friendly', subtitle: 'Actively welcomes members joining for their first time'),
    const BadgeModel(icon: 'assets/icons/translate_icon.svg', title: 'Multilingual host',  subtitle: 'English, Spanish, French'),
  ];

  var communities = <CommunityModel>[
    const CommunityModel(image: 'assets/images/football_play.jpg', name: 'Urban Athletes', memberCount: '12 Group'),
    const CommunityModel(image: 'assets/images/hank_out_park_party_img.jpg', name: 'Urban Athletes', memberCount: '12 Group'),
  ];

  var friends = <InviteFriendModel>[
    InviteFriendModel(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235'),
    InviteFriendModel(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235'),
    InviteFriendModel(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235'),
    InviteFriendModel(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235'),
    InviteFriendModel(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235'),
    InviteFriendModel(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235'),
    InviteFriendModel(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235'),
    InviteFriendModel(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235'),
    InviteFriendModel(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235'),
  ];

  void onSettingsTap()                  => appRouter.push(const SettingsRoute());
  void onManagePlan()                   => appRouter.push(SubscriptionRoute());
  // Original GetX route '/intro-video' was never registered, so this stays a no-op.
  void onIntroVideoTap() {}
  void onFollowersTap()                 => appRouter.push(const ConnectionRoute());
  void onFollowingTap()                 => appRouter.push(const ConnectionRoute());
  void onCommunityTap(CommunityModel c) => appRouter.push(const CommunityDetailRoute());

  Future<void> onInviteFriend(int index) async {
    if (invitingIndexes.contains(index)) return;
    invitingIndexes.add(index);
    notify();
    await DemoApi.call(); // TODO(API): send / cancel friend invite
    if (isClosed) return;
    invitingIndexes.remove(index);
    friends[index].isInvited = !friends[index].isInvited;
    notify();
    // Original then pushed '/inviteFriendsScreen', which was never registered (no-op).
  }

  // ===== ADDED: Intro Video methods =====
  Future<void> _pickIntroVideo(ImageSource source) async {
    final picker = ImagePicker();
    final XFile? file = await picker.pickVideo(source: source);
    if (file != null) {
      await AppLoadingOverlay.run(() => DemoApi.call()); // TODO(API): upload intro video
      if (isClosed) return;
      introVideoPath = file.path;
      isIntroVideoActionVisible = false;
      notify();
    }
  }

  void onUploadIntroVideo() {
    MediaPickerBottomSheet.show(
      title: "Select Video Source",
      onGallery: () => _pickIntroVideo(ImageSource.gallery),
      onCamera: () => _pickIntroVideo(ImageSource.camera),
    );
  }

  void onIntroVideoLongPress() {
    if (introVideoPath != null) {
      isIntroVideoActionVisible = true;
      notify();
    }
  }

  void onReplaceIntroVideo() {
    isIntroVideoActionVisible = false;
    notify();
    onUploadIntroVideo();
  }

  Future<void> onDeleteIntroVideo() async {
    await AppLoadingOverlay.run(() => DemoApi.call()); // TODO(API): delete intro video
    if (isClosed) return;
    introVideoPath = null;
    isIntroVideoActionVisible = false;
    notify();
  }
// ========================================

  @override
  Future<void> close() {
    _alive.remove(this);
    return super.close();
  }
}
