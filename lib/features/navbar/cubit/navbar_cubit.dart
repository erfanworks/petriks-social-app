import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/features/chat/screens/chat_screen.dart';
import 'package:petriks_flutter_app/features/create_plan/screens/create_plan_screen.dart';
import 'package:petriks_flutter_app/features/create_plan/widgets/create_plan_sheet.dart';
import 'package:petriks_flutter_app/features/home/cubit/home_cubit.dart';
import 'package:petriks_flutter_app/features/home/screens/home_screen.dart';
import 'package:petriks_flutter_app/features/my_plan/screens/my_plan_screen.dart';
import 'package:petriks_flutter_app/features/profile/screens/profile_screen.dart';

import 'navbar_state.dart';

/// Lives as long as the NavBar route (same as the GetX `Get.put` in nav_bar).
/// While alive it is reachable via [current] so pushed routes (plan details,
/// community detail, ...) can call [highlightMyPlan], like `Get.find` did.
class NavbarCubit extends SafeCubit<NavbarState> {
  NavbarCubit({int initialIndex = 0})
      : super(NavbarState(selectedIndex: initialIndex));

  /// The NavBar cubit of the currently mounted NavBar route, if any.
  static final List<NavbarCubit> _alive = [];
  static NavbarCubit? get current => _alive.isEmpty ? null : _alive.last;

  final List<Widget> pages = const [
    HomeScreen(),
    MyPlanScreen(),
    CreatePlanScreen(),
    ChatScreen(),
    ProfileScreen(),
  ];

  void highlightMyPlan() {
    emit(state.copyWith(isMyPlanHighlighted: true));
  }

  void onTabTap(int index) {
    if (index == 2) {
      showCreateOptionsSheet();
      return;
    }
    var highlighted = state.isMyPlanHighlighted;
    if (index == 1) {
      highlighted = false;
    }
    if (index == 0) {
      final home = HomeCubit.current;
      // Re-tapping Home while already on For You scrolls it to the top.
      if (state.selectedIndex == 0 && home?.selectedTab == 0) {
        home?.scrollToTop?.call();
      }
      home?.selectTab(0);
    }
    emit(state.copyWith(selectedIndex: index, isMyPlanHighlighted: highlighted));
  }

  void register() {
    _alive.add(this);
  }

  @override
  Future<void> close() {
    _alive.remove(this);
    return super.close();
  }
}
