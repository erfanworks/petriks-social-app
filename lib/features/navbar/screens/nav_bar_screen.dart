import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:petriks_flutter_app/features/navbar/cubit/navbar_cubit.dart';
import 'package:petriks_flutter_app/features/navbar/cubit/navbar_state.dart';
import 'package:petriks_flutter_app/features/navbar/widgets/nav_bar_bottom.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';

@RoutePage()
class NavBarScreen extends StatelessWidget {
  const NavBarScreen({super.key, this.initialIndex = 0});

  /// Replaces GetX `Get.toNamed(AppRoutes.navBar, arguments: index)`.
  final int initialIndex;

  @override
  Widget build(BuildContext context) {
    return CubitScope<NavbarCubit, NavbarState>(
      create: () => NavbarCubit(initialIndex: initialIndex)..register(),
      builder: (context, cubit, state) {
        return Scaffold(
          backgroundColor: ConstColor.backgroundColor,
          body: IndexedStack(
            index: state.selectedIndex,
            children: cubit.pages,
          ),
          bottomNavigationBar: NavBarBottom(
            selectedIndex: state.selectedIndex,
            isMyPlanHighlighted: state.isMyPlanHighlighted,
            onTap: cubit.onTabTap,
          ),
        );
      },
    );
  }
}
