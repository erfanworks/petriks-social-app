import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';

// ---- Models ----
class CommunityItem {
  final String image;
  final String tag;
  final String title;
  final String description;
  final String memberCount;

  CommunityItem({
    required this.image,
    required this.tag,
    required this.title,
    required this.description,
    required this.memberCount,
  });
}

class AppNewsItem {
  final String emoji;
  final String title;
  final String description;
  final String timeAgo;

  const AppNewsItem({
    required this.emoji,
    required this.title,
    required this.description,
    required this.timeAgo,
  });
}

// ---- Community Controller ----
class CommunityCubit extends SafeCubit<int> {
  CommunityCubit() : super(0) {
    _load();
  }
  void notify() { if (!isClosed) emit(state + 1); }

  // ---- First load ----
  bool isLoading = true;
  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch discover communities + app news
    if (isClosed) return;
    isLoading = false;
    notify();
  }

  // ---- Sub Tabs ----
  var communityTabs = ['Discover', 'My Community'];
  var selectedCommunityTab = 0;

  // ---- Communities ----
  List<CommunityItem> communities = [
    CommunityItem(
      image: 'assets/images/fitness_img.jpg',
      tag: 'FITNESS',
      title: 'Urban Athletes',
      description: 'High-intensity street workouts and community-led track sessions in the heart of the city.',
      memberCount: '1.2k',
    ),
    CommunityItem(
      image: 'assets/images/fotball_img.jpg',
      tag: 'FITNESS',
      title: 'Urban Athletes',
      description: 'High-intensity street workouts and community-led track sessions in the heart of the city.',
      memberCount: '1.2k',
    ),
    CommunityItem(
      image: 'assets/images/fitness_img.jpg',
      tag: 'FITNESS',
      title: 'Urban Athletes',
      description: 'High-intensity street workouts and community-led track sessions in the heart of the city.',
      memberCount: '1.2k',
    ),
  ];

  // ---- App News ----
  List<AppNewsItem> appNews = [
    const AppNewsItem(
      emoji: '⭐',
      title: 'Pro Curators Badge Launched',
      description: 'Top community leaders can now earn verified badges for high engagement.',
      timeAgo: '2h ago',
    ),
    const AppNewsItem(
      emoji: '🎁',
      title: '1 Million Members!',
      description: "We've reached a huge milestone thanks to you. Special gifts in your inbox.",
      timeAgo: '5h ago',
    ),
  ];

  // ---- My Community Gate ----
  var showUpgradeWall = true;
  void onUpgradeTap() {
    appRouter.push(
      SubscriptionRoute(
        onConfirm: () {
          showUpgradeWall = false;
          notify();
        },
      ),
    );
  }

  // ---- Actions ----
  void onViewCommunity(CommunityItem item) => appRouter.push(const CommunityDetailRoute());
}