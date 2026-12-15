import 'package:core_kit/core_kit_internal.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/config/core_kit/core_kit_config.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router_observer.dart';
import 'package:petriks_flutter_app/config/theme/cubit/theme_cubit.dart';
import 'package:petriks_flutter_app/features/chat/cubit/chat_cubit.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/widget/KeyboardDoneBar/keyboard_done_bar.dart';

final scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

/// Root widget. Look & feel is kept 1:1 with the original GetX app:
/// same ScreenUtil setup, plain `ThemeData`, KeyboardDoneBar builder,
/// no page transitions (see `AppRouter.defaultRouteType`).
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit(), lazy: false),
        BlocProvider<ChatCubit>.value(value: GetIt.I<ChatCubit>()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, _) => CoreKit.builder(
          config: AppCoreKitConfig(),
          navigatorKey: appRouter.navigatorKey,
          app: (coreKitGate) => MaterialApp.router(
            debugShowCheckedModeBanner: false,
            themeMode: ThemeMode.light,
            theme: ThemeData(
              scaffoldBackgroundColor: ConstColor.backgroundColor,
            ),
            routerConfig: appRouter.config(
              navigatorObservers: () => [AppRouterObserver()],
            ),
            builder: (context, child) => coreKitGate(
              context,
              KeyboardDoneBar(child: child ?? const SizedBox.shrink()),
            ),
          ),
        ),
      ),
    );
  }
}
