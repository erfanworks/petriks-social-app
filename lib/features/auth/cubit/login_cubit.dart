import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';

class LoginCubit extends SafeCubit<void> {
  LoginCubit() : super(null);

  void continueWithGoogle() {}

  void continueWithFacebook() {}

  void continueWithPhone() {
    appRouter.push(const PhoneLoginRoute());
  }

  // Original route '/signup' was never registered (GetX `Get.toNamed('/signup')`),
  // so this stays a no-op exactly like before.
  void goToSignUp() {}

  void openTerms() {
    appRouter.push(const TermsConditionRoute());
  }

  void openPrivacyPolicy() {
    appRouter.push(const PrivacyPolicyRoute());
  }
}
