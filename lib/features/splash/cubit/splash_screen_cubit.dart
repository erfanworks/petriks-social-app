import 'package:auto_route/auto_route.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/core/service/session/app_session.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';

class SplashScreenCubit extends SafeCubit<int> {
  SplashScreenCubit() : super(0) {
    onInit();
  }
  void notify() {
    if (!isClosed) emit(state + 1);
  }

  double animation = 0.0;

  Future<void> onAppInitialDataLoad() async {
    try {
      animation = 0;
      notify();
      await Future.delayed(const Duration(milliseconds: 500));
      animation = 1;
      notify();

      // Resolve the destination while the splash animation plays.
      final results = await Future.wait([
        Future.delayed(const Duration(seconds: 3)),
        AppSession.launchRoute(),
      ]);

      appRouter.replaceAll([results[1] as PageRouteInfo]);
    } catch (e) {
      appRouter.replaceAll([const OnboardingRoute()]);
    }
  }

  void onInit() {
    onAppInitialDataLoad();
  }
}
