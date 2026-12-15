import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/shared/widget/AppDialog/app_dialog.dart';

class CompetitionExperienceCubit extends SafeCubit<int> {
  CompetitionExperienceCubit({this.args}) : super(0) { onInit(); }

  /// Route args (GetX `arguments: {'teamName': ..., 'leagueName': ...}`).
  final Map<String, dynamic>? args;
  void notify() { if (!isClosed) emit(state + 1); }

  int selectedRating = 0;
  var reviewController = TextEditingController();

  var winningTeamName = ConstString.defaultLeagueName;
  var leagueName = ConstString.defaultLeagueName;

  void onInit() {
    
    final args = this.args;
    if (args != null) {
      winningTeamName = args['teamName']?.toString() ?? 'Group A';
      leagueName = args['leagueName']?.toString() ?? ConstString.defaultLeagueName;
    } else {
      winningTeamName = 'Group A';
      leagueName = ConstString.defaultLeagueName;
    }
  }

  void onStarTap(int index) {
    selectedRating = index + 1;
    notify();
  }

  bool isSubmitting = false;

  Future<void> onSubmitReview() async {
    if (isSubmitting) return;
    isSubmitting = true;
    notify();
    await DemoApi.call(); // TODO(API): submit competition review (rating + text)
    if (isClosed) return;
    isSubmitting = false;
    notify();
    AppDialog.show(
      icon: Icons.thumb_up_alt_rounded,
      iconColor: ConstColor.primaryColor,
      iconBackgroundColor: ConstColor.primaryColor.withAlpha(30),
      title: ConstString.reviewGreatTitle,
      message: ConstString.reviewThankYouMessage,
      primaryButtonText: ConstString.doneLabel,
      onPrimaryTap: () {
        appRouter.getBack();
        appRouter.replaceAll([NavBarRoute()]);
      },
      autoDismissDuration: const Duration(seconds: 4),
      onAutoDismiss: () => appRouter.replaceAll([NavBarRoute()]),
    );
  }

  @override
  Future<void> close() async {
    reviewController.dispose();
    return super.close();
  }
}