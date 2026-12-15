import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/shared/widget/SupportReportService/support_report_service.dart';
import 'package:petriks_flutter_app/shared/widget/app_snack_bar/app_snack_bar.dart';

class SupportContactCubit extends SafeCubit<int> {
  SupportContactCubit() : super(0) { onInit(); }
  void notify() { if (!isClosed) emit(state + 1); }

  var subjectController = TextEditingController();
  var descriptionController = TextEditingController();
  var isSubmitting = false;
  var isFormValid = false;

  void onInit() {
    subjectController.addListener(_validate);
    descriptionController.addListener(_validate);
  }

  void _validate() {
    isFormValid = subjectController.text.trim().isNotEmpty && 
                        descriptionController.text.trim().isNotEmpty;
    notify();
  }

  Future<void> onSubmit() async {
    if (isSubmitting) return;
    if (!isFormValid) {
      AppSnackBar.error("Please fill in both subject and description.");
      return;
    }
    final subject = subjectController.text.trim();
    final description = descriptionController.text.trim();
    isSubmitting = true;
    notify();
    await DemoApi.call(); // TODO(API): submit support request
    if (isClosed) return;
    isSubmitting = false;
    notify();
    SupportReportService.to.addReport(subject: subject, description: description);
    appRouter.getBack();
    AppSnackBar.success("Your request has been submitted successfully.");
  }

  @override
  Future<void> close() async {
    subjectController.dispose();
    descriptionController.dispose();
    return super.close();
  }
}
