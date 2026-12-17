import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/core/service/session/app_session.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';

class OnboardingCubit extends SafeCubit<int> {
  OnboardingCubit() : super(0);

  void onGetStarted() {
    AppSession.markOnboardingSeen(); // never show onboarding again
    appRouter.push(const LoginRoute());
  }
}
