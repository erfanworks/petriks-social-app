import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
class NotificationItem {
  final String name, message, planName, planEmoji, time, image;
  const NotificationItem({
    required this.name,
    required this.message,
    required this.planName,
    required this.planEmoji,
    required this.time,
    required this.image,
  });
}

class NotificationCubit extends SafeCubit<int> {
  NotificationCubit() : super(0) {
    _load();
  }
  void notify() { if (!isClosed) emit(state + 1); }

  bool isLoading = true;

  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch notifications
    if (isClosed) return;
    isLoading = false;
    notify();
  }

  var recentActivity = <NotificationItem>[
    const NotificationItem(
      name: 'Marcus Chen', message: 'invited you to join',
      planName: 'Nature Walk', planEmoji: '🌿',
      time: '2m ago', image: 'assets/images/person1_img.jpg',
    ),
    const NotificationItem(
      name: 'Marcus Chen', message: 'invited you to join',
      planName: 'Nature Walk', planEmoji: '🌿',
      time: '2m ago', image: 'assets/images/onboarding5_img.jpg',
    ),
  ];

  var yesterday = <NotificationItem>[
    const NotificationItem(
      name: 'Marcus Chen', message: 'invited you to join',
      planName: 'Nature Walk', planEmoji: '🌿',
      time: '2m ago', image: 'assets/images/onboarding2_img.jpg',
    ),
    const NotificationItem(
      name: 'Marcus Chen', message: 'invited you to join',
      planName: 'Nature Walk', planEmoji: '🌿',
      time: '2m ago', image: 'assets/images/onboarding3_img.jpg',
    ),
    const NotificationItem(
      name: 'Marcus Chen', message: 'invited you to join',
      planName: 'Nature Walk', planEmoji: '🌿',
      time: '2m ago', image: 'assets/images/onboarding1_img.jpg',
    ),
    const NotificationItem(
      name: 'Marcus Chen', message: 'invited you to join',
      planName: 'Nature Walk', planEmoji: '🌿',
      time: '2m ago', image: 'assets/images/onboarding4_img.jpg',
    ),
    const NotificationItem(
      name: 'Marcus Chen', message: 'invited you to join',
      planName: 'Nature Walk', planEmoji: '🌿',
      time: '2m ago', image: 'assets/images/fitness_img.jpg',
    ),
  ];
}