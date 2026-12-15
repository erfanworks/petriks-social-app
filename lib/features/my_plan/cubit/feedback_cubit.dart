import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';

class FeelingModel {
  final String emoji;
  final String label;
  final double progress;
  final int count;

  const FeelingModel({
    required this.emoji,
    required this.label,
    required this.progress,
    required this.count,
  });
}

class JoinedUser {
  final String image;
  const JoinedUser({required this.image});
}

class FeedbackCubit extends SafeCubit<int> {
  FeedbackCubit() : super(0) {
    _load();
  }

  bool isLoading = true;

  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch plan feedback summary
    if (isClosed) return;
    isLoading = false;
    notify();
  }
  void notify() { if (!isClosed) emit(state + 1); }

  final planTitle    = 'Hang out at the park';
  var planLocation = 'Hyde Park, London';
  final planDate     = 'Saturday, 24 June';
  final planVibe     = 'Chill Vibe';
  var planLanguage = 'English';
  final planType     = 'Group Plan';

  final overallVibe  = 'Good';
  var attended = 4;
  final positive     = '80%';

  var feelings = <FeelingModel>[
    const FeelingModel(emoji: '⚡', label: 'Electric', progress: 0.65, count: 2),
    const FeelingModel(emoji: '😊', label: 'Chill',    progress: 0.50, count: 2),
    const FeelingModel(emoji: '🔥', label: 'Unreal',   progress: 0.0,  count: 0),
    const FeelingModel(emoji: '🌿', label: 'Awkward',  progress: 0.0,  count: 0),
    const FeelingModel(emoji: '😴', label: 'Boring',   progress: 0.0,  count: 0),
  ];

  var joinedUsers = <JoinedUser>[
    const JoinedUser(image: 'assets/images/person1_img.jpg'),
    const JoinedUser(image: 'assets/images/onboarding5_img.jpg'),
    const JoinedUser(image: 'assets/images/onboarding2_img.jpg'),
    const JoinedUser(image: 'assets/images/onboarding4_img.jpg'),
  ];

  void onCreateAgain() => appRouter.push(const CreatePlanRoute());
}