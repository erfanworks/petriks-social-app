import 'package:flutter/foundation.dart';

class BlockedUserModel {
  final String image;
  final String name;
  final String blockedSince;
  const BlockedUserModel({
    required this.image,
    required this.name,
    required this.blockedSince,
  });
}

/// App-wide singleton (GetX: permanent `BlockService`).
/// Listeners are notified on every change (GetX: `RxList` observed by `Obx`).
class BlockService extends ChangeNotifier {
  BlockService._();
  static final BlockService instance = BlockService._();
  static BlockService get to => instance;

  // TODO(API): নিচের sample data মুছে API থেকে আনবেন
  final List<BlockedUserModel> blockedUsers = <BlockedUserModel>[
    const BlockedUserModel(image: 'assets/images/onboarding1_img.jpg', name: 'Elena Rodriguez', blockedSince: '12 Oct 2023'),
    const BlockedUserModel(image: 'assets/images/onboarding2_img.jpg', name: 'Marcus Sterling', blockedSince: '04 Sep 2023'),
    const BlockedUserModel(image: 'assets/images/onboarding1_img.jpg', name: 'Sarah Jenkins', blockedSince: '21 Aug 2023'),
    const BlockedUserModel(image: 'assets/images/onboarding2_img.jpg', name: 'David Chen', blockedSince: '15 Jul 2023'),
  ];

  bool isBlocked(String name) => blockedUsers.any((u) => u.name == name);

  void block({required String name, required String image}) {
    if (isBlocked(name)) return;
    blockedUsers.insert(
      0,
      BlockedUserModel(image: image, name: name, blockedSince: _today()),
    );
    notifyListeners();
  }

  void unblock(String name) {
    blockedUsers.removeWhere((u) => u.name == name);
    notifyListeners();
  }

  void remove(BlockedUserModel user) {
    blockedUsers.remove(user);
    notifyListeners();
  }

  String _today() {
    const m = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    final d = DateTime.now();
    return '${d.day.toString().padLeft(2, '0')} ${m[d.month - 1]} ${d.year}';
  }
}
