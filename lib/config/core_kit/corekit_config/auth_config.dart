import 'package:core_kit/auth/ck_auth_config.dart';
import 'package:core_kit/auth/ck_auth_endpoints.dart';
import 'package:core_kit/auth/ck_auth_extractors.dart';
import 'package:core_kit/auth/ck_auth_flow_handlers.dart';
import 'package:core_kit/auth/otp/otp_config.dart';
import 'package:core_kit/initializer.dart';
import 'package:core_kit/utils/ck_logger.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';

mixin AuthConfig on CoreKitConfig {
  @override
  CkAuthConfig get authConfig => CkAuthConfig(
        mockAuth: true,
        endpoints: _endpoints(),
        loginRequestBuilder: (LoginCallback loginCallBack) {
          return CkLoginRequest(
            body: {
              'email': loginCallBack.account,
              'password': loginCallBack.password,
            },
          );
        },
        extractors: _extractors(),
        otpConfig: _otpConfig(),
        handlers: _authFlowHandlers(),
      );

  CkAuthEndpoints _endpoints() {
    return CkAuthEndpoints(
      resetPassword: '',
      changePassword: '',
      forgotPassword: '',
      signup: '',
      signin: '',
      sendOtp: '',
      verifyOtp: '',
      getProfile: '',
      updateProfile: '',
      verifyForgetOtp: '',
      logout: '',
      resetPasswordMethod: .PATCH,
      verifyForgotOtpMethod: .PATCH,
      sendOtpMethod: .PATCH,
    );
  }

  CkAuthExtractors _extractors() {
    return CkAuthExtractors(
      accessToken: (data) => data['accessToken']?.toString(),
      refreshToken: (data) => data['refreshToken']?.toString(),
      resetPasswordToken: (data) => data['forgetOtpMatchToken']?.toString(),
      profile: (data) => data,
      message: (data) => data['message']?.toString(),
      verificationTokens: {
        CkOtpTrigger.signup: (data) =>
            data['createUserToken']?.toString() ?? data['token']?.toString(),
        CkOtpTrigger.login: (data) => data['loginUserToken']?.toString(),
        CkOtpTrigger.forgetPassword: (data) => data['forgetToken']?.toString(),
      },
    );
  }

  /// CoreKit auto-navigates right after start-up; while the splash is
  /// showing, [AppSession.launchRoute] owns that decision instead.
  bool get _isOnSplash =>
      appRouter.stack.any((r) => r.name == SplashRoute.name);

  CkAuthFlowHandlers _authFlowHandlers() {
    return CkAuthFlowHandlers(
      showResetPassword: () {
        appRouter.replaceAll([const LoginRoute()]);
      },
      showOtpVerification: () {
        appRouter.push(PhoneNumberVerifyOtpRoute());
      },
      onAuthenticated: () {
        ckApiDebug('authenticated');
        if (_isOnSplash) return; // splash decides the launch route (AppSession)
        appRouter.replaceAll([NavBarRoute()]);
      },
      showLogin: () {
        ckApiDebug('showLogin');
        if (_isOnSplash) return; // splash decides the launch route (AppSession)
        appRouter.replaceAll([const LoginRoute()]);
      },
    );
  }

  CkOtpConfig _otpConfig() {
    return CkOtpConfig(
      autoTriggers: {CkOtpTrigger.signup, CkOtpTrigger.forgetPassword},
      resendCooldown: const Duration(seconds: 60),
      verificationStrategy: CkOtpVerificationStrategy.tokenBased,
      verificationTokenHeaderKey: 'token',
      sendVerificationTokenInHeader: true,
      verifyBodyBuilder: (ctx) async => {'otp': ctx.otp},
      resendBodyBuilder: (ctx) => {'email': ctx.recipient},
    );
  }
}
