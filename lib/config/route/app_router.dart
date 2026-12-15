import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';

final appRouter = AppRouter();

/// GetX `Get.back()` parity: synchronously pops the top-most route of the
/// root navigator (page, dialog or bottom sheet) when it can pop.
///
/// Unlike [StackRouter.maybePop] (async), back-to-back calls each pop one
/// route, e.g. "close dialog, then close screen", exactly like GetX.
///
/// Named `getBack` because [StackRouter.back] already exists (it walks the
/// navigation *history*, which is not `Get.back()`).
extension GetBackParity on StackRouter {
  void getBack<T extends Object?>([T? result]) {
    final navigator = navigatorKey.currentState;
    if (navigator != null && navigator.canPop()) navigator.pop<T>(result);
  }
}

class AuthGuard extends AutoRouteGuard {
  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    resolver.next();
  }
}

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  AppRouter();
  @override
  List<AutoRouteGuard> get guards => [AuthGuard()];
  @override
  // GetX parity: `defaultTransition: Transition.noTransition`.
  RouteType get defaultRouteType => RouteType.custom(
        transitionsBuilder: TransitionsBuilders.noTransition,
        duration: Duration.zero,
        reverseDuration: Duration.zero,
      );
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: AboutUsRoute.page),
    AutoRoute(page: AddMatchResultRoute.page),
    AutoRoute(page: AttendanceTipsRoute.page),
    AutoRoute(page: BlockUserListRoute.page),
    AutoRoute(page: BlockUserRoute.page),
    AutoRoute(page: BoostPlanRoute.page),
    AutoRoute(page: ChatRoute.page),
    AutoRoute(page: ChooseGroupsRoute.page),
    AutoRoute(page: CommentRoute.page),
    AutoRoute(page: CommunityDetailRoute.page),
    AutoRoute(page: CommunityRoute.page),
    AutoRoute(page: CompetitionExperienceRoute.page),
    AutoRoute(page: ConnectionRoute.page),
    AutoRoute(page: CreateCommunityRoute.page),
    AutoRoute(page: CreateGroupRoute.page),
    AutoRoute(page: CreatePlanRoute.page),
    AutoRoute(page: CreatePostRoute.page),
    AutoRoute(page: CreatedPlanDetailsRoute.page),
    AutoRoute(page: CreateProfileRoute.page),
    AutoRoute(page: CurrentMoodRoute.page),
    AutoRoute(page: DirectChatRoute.page),
    AutoRoute(page: EditCommunityRoute.page),
    AutoRoute(page: EditGroupRoute.page),
    AutoRoute(page: EditPlanRoute.page),
    AutoRoute(page: EditProfileRoute.page),
    AutoRoute(page: FAQRoute.page),
    AutoRoute(page: FeedBackRoute.page),
    AutoRoute(page: FeedRoute.page),
    AutoRoute(page: FinalReviewRoute.page),
    AutoRoute(page: FinalScoreRoute.page),
    AutoRoute(page: ForYouRoute.page),
    AutoRoute(page: FreeTrialEndedRoute.page),
    AutoRoute(page: GroupDetailRoute.page),
    AutoRoute(page: GroupPlanChatRoute.page),
    AutoRoute(page: HelpCenterRoute.page),
    AutoRoute(page: HomeRoute.page),
    AutoRoute(page: HostProfileRoute.page),
    AutoRoute(page: HowDidItGoRoute.page),
    AutoRoute(page: InviteFriendsListRoute.page),
    AutoRoute(page: JoinGroupRoute.page),
    AutoRoute(page: JoinedPlanDetailsRoute.page),
    AutoRoute(page: JoinedPlanUserReportRoute.page),
    AutoRoute(page: LanguagePreferenceRoute.page),
    AutoRoute(page: LoginRoute.page),
    AutoRoute(page: MeetPreferenceRoute.page),
    AutoRoute(page: MyCommunityDetailRoute.page),
    AutoRoute(page: MyCommunityRoute.page),
    AutoRoute(page: MyGroupDetailRoute.page),
    AutoRoute(page: MyPlanRoute.page),
    AutoRoute(page: NavBarRoute.page),
    AutoRoute(page: NotificationRoute.page),
    AutoRoute(page: OnboardingRoute.page),
    AutoRoute(page: OneToOneMeetupDetailsRoute.page),
    AutoRoute(page: OneToOneMeetupRoute.page),
    AutoRoute(page: PhoneLoginRoute.page),
    AutoRoute(page: PhoneNumberVerifyOtpRoute.page),
    AutoRoute(page: PlanChatRoute.page),
    AutoRoute(page: PlanDetailsRoute.page),
    AutoRoute(page: PlanMapRoute.page),
    AutoRoute(page: PrivacyPolicyRoute.page),
    AutoRoute(page: ProfilePhotoRoute.page),
    AutoRoute(page: ProfileRoute.page),
    AutoRoute(page: ReportProblemRoute.page),
    AutoRoute(page: SelectActivityRoute.page),
    AutoRoute(page: SetMatchDetailsRoute.page),
    AutoRoute(page: SettingsRoute.page),
    AutoRoute(page: SplashRoute.page, initial: true),
    AutoRoute(page: SubscriptionRoute.page),
    AutoRoute(page: SupportContactRoute.page),
    AutoRoute(page: SupportHelpRoute.page),
    AutoRoute(page: SupportHistoryRoute.page),
    AutoRoute(page: TermsConditionRoute.page),
    AutoRoute(page: TravelTimeRoute.page),
    AutoRoute(page: VerifyIdRoute.page),
    AutoRoute(page: VibeRoute.page),
    AutoRoute(page: VibeSocialEnergyRoute.page),
    AutoRoute(page: ViewCompetitionRoute.page),
    AutoRoute(page: WeeklyAvailabilityRoute.page),
  ];
}
