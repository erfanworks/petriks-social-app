import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/core/service/session/app_session.dart';
import 'package:petriks_flutter_app/shared/widget/AppLoader/app_loader.dart';

class PhoneNumberVerifyOtpCubit extends SafeCubit<int> {
  PhoneNumberVerifyOtpCubit() : super(0) { onInit(); }
  void notify() { if (!isClosed) emit(state + 1); }

  // ---- OTP Controllers & FocusNodes ----
  List<TextEditingController> otpControllers =
  List.generate(4, (_) => TextEditingController());
  List<FocusNode> otpFocusNodes =
  List.generate(4, (_) => FocusNode());

  // ---- Timer ----
  int timerSeconds = 60;
  bool canResend = false;
  Timer? _timer;

  // ---- Loading ----
  bool isLoading = false;

  void onInit() {
    
    startOtpTimer();
  }

  // ---- Start Timer ----
  void startOtpTimer() {
    timerSeconds = 60;
    canResend = false;
    notify();
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timerSeconds > 0) {
        timerSeconds--;
        notify();
      } else {
        canResend = true;
        notify();
        timer.cancel();
      }
    });
  }

  // ---- Format Timer ----
  String get formattedTimer {
    final minutes = (timerSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (timerSeconds % 60).toString().padLeft(2, '0');
    return '$minutes.$seconds';
  }

  // ---- OTP auto-jump logic ----
  void onOtpChanged(String value, int index) {
    if (value.length == 1 && index < 3) {
      otpFocusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      otpFocusNodes[index - 1].requestFocus();
    }
  }

  // ---- Get entered OTP ----
  String get enteredOtp =>
      otpControllers.map((c) => c.text).join();

  // ---- Verify OTP ----
  Future<void> verifyOtp() async {
    if (isLoading) return;
    if (enteredOtp.length < 4) return;
    isLoading = true;
    notify();
    await DemoApi.call(); // TODO(API): verify OTP
    if (isClosed) return;
    isLoading = false;
    notify();
    await AppSession.signIn();
    if (isClosed) return;
    appRouter.push(const CreateProfileRoute());
  }

  // ---- Resend OTP ----
  Future<void> resendOtp() async {
    if (!canResend) return;
    await AppLoadingOverlay.run(() => DemoApi.call()); // TODO(API): resend OTP
    if (isClosed) return;
    startOtpTimer();
  }

  void goBackSignUp() {
    appRouter.push(const LoginRoute());
  }

  @override
  Future<void> close() async {
    _timer?.cancel();
    for (final c in otpControllers) {
      c.dispose();
    }
    for (final f in otpFocusNodes) {
      f.dispose();
    }
    return super.close();
  }
}