import 'package:auto_route/auto_route.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persistent launch/session state (survives app restarts, cleared on
/// uninstall) — decides where the splash screen sends the user:
///
/// | onboarding seen | signed in | profile complete | → destination   |
/// |-----------------|-----------|------------------|-----------------|
/// | no              | –         | –                | Onboarding      |
/// | yes             | no        | –                | Login           |
/// | yes             | yes       | no               | Create profile  |
/// | yes             | yes       | yes              | Home (NavBar)   |
///
/// Frontend phase: "signed in" is a local flag. When the API is integrated,
/// store the real token in [signIn] and validate/refresh it in
/// [launchRoute] (TODO(API) markers).
class AppSession {
  AppSession._();

  static const _kOnboardingSeen = 'session.onboarding_seen';
  static const _kSignedIn = 'session.signed_in';
  static const _kProfileComplete = 'session.profile_complete';

  static Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  /// The first route to show after the splash screen.
  static Future<PageRouteInfo> launchRoute() async {
    try {
      final p = await _prefs;
      if (!(p.getBool(_kOnboardingSeen) ?? false)) {
        return const OnboardingRoute();
      }
      // TODO(API): check the stored token is still valid (refresh / /me).
      if (!(p.getBool(_kSignedIn) ?? false)) return const LoginRoute();
      if (!(p.getBool(_kProfileComplete) ?? false)) {
        return const CreateProfileRoute();
      }
      return NavBarRoute();
    } catch (_) {
      return const OnboardingRoute();
    }
  }

  /// The user finished onboarding ("Get Started").
  static Future<void> markOnboardingSeen() async =>
      (await _prefs).setBool(_kOnboardingSeen, true);

  /// OTP verified — the user is authenticated.
  static Future<void> signIn() async {
    // TODO(API): persist the access/refresh token returned by verify-OTP.
    await (await _prefs).setBool(_kSignedIn, true);
  }

  /// Profile setup finished — next launches open Home directly.
  static Future<void> completeProfile() async =>
      (await _prefs).setBool(_kProfileComplete, true);

  /// Sign out: clears the session (onboarding stays seen) and returns to
  /// Login. Ready for a future "Log out" / "Delete account" action.
  static Future<void> signOut() async {
    final p = await _prefs;
    // TODO(API): revoke the token on the server.
    await p.remove(_kSignedIn);
    await p.remove(_kProfileComplete);
    appRouter.replaceAll([const LoginRoute()]);
  }
}
