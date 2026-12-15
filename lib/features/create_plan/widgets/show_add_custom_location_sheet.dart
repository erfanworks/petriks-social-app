import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/features/create_plan/cubit/create_plan_cubit.dart';
import 'package:petriks_flutter_app/shared/widget/AddCustomLocationSheet/add_custom_location_sheet.dart' as global;

void showAddCustomLocationSheet(CreatePlanCubit c) {
  // GetX passed RxString/RxInt and the sheet rebuilt via Obx; here the sheet
  // is rebuilt from the cubit with a BlocBuilder (same params as
  // global.showAddCustomLocationSheet: isScrollControlled + transparent bg).
  showModalBottomSheet(
    context: appRouter.navigatorKey.currentContext!,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => BlocBuilder<CreatePlanCubit, int>(
      bloc: c,
      builder: (context, _) => global.AddCustomLocationSheet(
        imagePath: c.customLocationImagePath,
        onPickImage: c.pickCustomLocationImage,
        nameController: c.customLocationNameController,
        addressController: c.customLocationAddressController,
        subtitleController: c.customLocationSubtitleController,
        canAdd: () => c.canAddCustomLocation,
        onAdd: c.addCustomLocation,
        formTick: c.customLocationFormTick,
      ),
    ),
  );
}
