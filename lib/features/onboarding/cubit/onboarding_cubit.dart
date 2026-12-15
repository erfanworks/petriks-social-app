import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';

class OnboardingCubit extends SafeCubit<int> {
  OnboardingCubit() : super(0);

  void onGetStarted() {
    appRouter.push(const LoginRoute());
  }
}
