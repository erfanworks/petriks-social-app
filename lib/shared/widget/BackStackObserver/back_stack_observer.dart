// import 'package:material_ui/material_ui.dart';
// //
// import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
// import '../../screens/UserScreen/HomeTabAllScreen/HomeScreen/Controller/home_controller.dart';
//
// class BackStackObserver extends NavigatorObserver {
//   int _pushCount = 0;
//   static const int _maxDepth = 3;
//
//   @override
//   void didPush(Route route, Route? previousRoute) {
//     super.didPush(route, previousRoute);
//     _pushCount++;
//   }
//
//   @override
//   void didPop(Route route, Route? previousRoute) {
//     super.didPop(route, previousRoute);
//     _pushCount = (_pushCount - 1).clamp(0, 999);
//
//     if (_pushCount >= _maxDepth) {
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         appRouter.replaceAll([NavBarRoute()]);
//         try {
//           Get.find<HomeController>().selectedTab.value = 0;
//         } catch (_) {}
//       });
//     }
//   }
// }