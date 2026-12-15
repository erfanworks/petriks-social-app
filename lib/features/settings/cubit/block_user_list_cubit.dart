import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/shared/widget/AppLoader/app_loader.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/shared/widget/BlockService/block_service.dart';
export 'package:petriks_flutter_app/shared/widget/BlockService/block_service.dart'
    show BlockedUserModel;

// Block User Controller
class BlockUserListCubit extends SafeCubit<int> {
  BlockUserListCubit() : super(0) {
    _load();
  }
  void notify() { if (!isClosed) emit(state + 1); }

  var blockedUsers = BlockService.to.blockedUsers;

  bool isLoading = true;
  bool isUnblocking = false;

  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch blocked users
    if (isClosed) return;
    isLoading = false;
    notify();
  }

  void onUnblockTap(BlockedUserModel user) {
    showModalBottomSheet(context: appRouter.navigatorKey.currentContext!, isScrollControlled: true, backgroundColor: Colors.transparent, builder: (_) => UnblockSheet(user: user, controller: this));
  }

  Future<void> onConfirmUnblock(BlockedUserModel user) async {
    if (isUnblocking) return;
    isUnblocking = true;
    notify();
    await DemoApi.call(); // TODO(API): unblock user
    if (isClosed) return;
    isUnblocking = false;
    appRouter.getBack();
    BlockService.to.remove(user);
    notify();
  }
}

// Unblock Sheet Widget
class UnblockSheet extends StatelessWidget {
  final BlockedUserModel user;
  final BlockUserListCubit controller;
  const UnblockSheet({super.key, required this.user, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40, height: 4,
            decoration: BoxDecoration(color: const Color(0xFFE4E5EB), borderRadius: BorderRadius.circular(2)),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.topRight,
            child: GestureDetector(
              onTap: appRouter.maybePop,
              child: const Icon(Icons.close, size: 20, color: Color(0xFF191C1E)),
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(32),
            child: Image.asset(user.image, width: 64, height: 64, fit: BoxFit.cover),
          ),
          const SizedBox(height: 14),
          Text(
            'Unblock ${user.name.split(' ').first}',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF191C1E), fontFamily: 'Roboto'),
          ),
          const SizedBox(height: 6),
          const Text(
            'They will be able to message you and see your profile updates again',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: Color(0xFF999999), fontFamily: 'Roboto'),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: appRouter.maybePop,
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFE4E5EB)),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Center(
                      child: Text('Cancel', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF191C1E), fontFamily: 'Roboto')),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GestureDetector(
                  onTap: () => controller.onConfirmUnblock(user),
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xFF6C5CE7),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Center(
                      child: BlocBuilder<BlockUserListCubit, int>(
                        bloc: controller,
                        builder: (_, _) => controller.isUnblocking
                            ? const AppButtonLoader()
                            : const Text('Unblock', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white, fontFamily: 'Roboto')),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
        ],
      ),
    );
  }
}
