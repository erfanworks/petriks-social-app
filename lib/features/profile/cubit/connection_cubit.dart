import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
class ConnectionUser {
  final String image;
  final String name;
  final String username;
  bool isFollowing;

  ConnectionUser({
    required this.image,
    required this.name,
    required this.username,
    bool following = false,
  }) : isFollowing = following;
}

// Connection Controller
class ConnectionCubit extends SafeCubit<int> {
  ConnectionCubit() : super(0) {
    _load();
  }
  void notify() { if (!isClosed) emit(state + 1); }

  bool isLoading = true;

  /// Users whose follow / unfollow request is in flight.
  final togglingUsers = <ConnectionUser>{};

  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch followers & following
    if (isClosed) return;
    isLoading = false;
    notify();
  }

  var selectedTab = 0;

  var followers = <ConnectionUser>[
    ConnectionUser(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235'),
    ConnectionUser(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235'),
    ConnectionUser(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235'),
    ConnectionUser(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235'),
    ConnectionUser(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235'),
    ConnectionUser(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235'),
  ];

  var following = <ConnectionUser>[
    ConnectionUser(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235', following: true),
    ConnectionUser(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235', following: true),
    ConnectionUser(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235', following: true),
    ConnectionUser(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235', following: true),
    ConnectionUser(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235', following: true),
    ConnectionUser(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235', following: true),
    ConnectionUser(image: 'assets/images/person1_img.jpg', name: 'Elena Rodriguez', username: 'Elena@1235', following: true),
  ];

  void onTabChanged(int index) { selectedTab = index; notify(); }

  Future<void> onFollowToggle(ConnectionUser user) async {
    if (togglingUsers.contains(user)) return;
    togglingUsers.add(user);
    notify();
    await DemoApi.call(); // TODO(API): follow / unfollow user
    if (isClosed) return;
    togglingUsers.remove(user);
    user.isFollowing = !user.isFollowing;
    notify();
  }
}