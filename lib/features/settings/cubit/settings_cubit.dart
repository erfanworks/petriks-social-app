import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/shared/widget/AppLoader/app_loader.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';

class SettingsCubit extends SafeCubit<int> {
  SettingsCubit() : super(0);
  void notify() { if (!isClosed) emit(state + 1); }

  var pushNotificationsEnabled = true;

  void onEditProfileTap() => appRouter.push(const EditProfileRoute());

  void onPersonalInformationTap() => appRouter.push(const EditProfileRoute());

  // void onIdentityVerificationTap() => appRouter.pushPath('/identity-verification');
  void onLanguagePreferencesTap() =>
      appRouter.push(const LanguagePreferenceRoute());

  void onTravelTimeTap() => appRouter.push(const TravelTimeRoute());

  void onVibeSocialEnergyTap() => appRouter.push(const VibeSocialEnergyRoute());

  void onWeeklyAvailability() =>
      appRouter.push(const WeeklyAvailabilityRoute());

  void onCurrentMood() => appRouter.push(const CurrentMoodRoute());

  void onMeetPreferenceTap() => appRouter.push(const MeetPreferenceRoute());

  void onHelpAndAttendanceTap() => appRouter.push(const SupportContactRoute());

  void onBlockListTap() => appRouter.push(const BlockUserListRoute());

  void onTermsConditionTap() => appRouter.push(const TermsConditionRoute());

  void onPrivacyPolicyTap() => appRouter.push(const PrivacyPolicyRoute());

  void onFAQTap() => appRouter.push(const FAQRoute());

  void onAboutUsTap() => appRouter.push(const AboutUsRoute());

  Future<void> onPushNotificationToggle(bool value) async {
    await AppLoadingOverlay.run(() => DemoApi.call()); // TODO(API): update push notification preference
    if (isClosed) return;
    pushNotificationsEnabled = value;
    notify();
  }
}
