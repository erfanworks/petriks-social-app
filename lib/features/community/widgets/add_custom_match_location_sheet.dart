import 'package:petriks_flutter_app/features/community/cubit/create_competition_cubit.dart';
import 'package:petriks_flutter_app/shared/widget/AddCustomLocationSheet/add_custom_location_sheet.dart' as global;

void showAddCustomMatchLocationSheet(CreateCompetitionCubit c) {
  global.showAddCustomLocationSheet(
    imagePath: c.customMatchLocationImagePath,
    onPickImage: c.pickCustomMatchLocationImage,
    nameController: c.customMatchLocationNameController,
    addressController: c.customMatchLocationAddressController,
    subtitleController: c.customMatchLocationSubtitleController,
    canAdd: () => c.canAddCustomMatchLocation,
    onAdd: c.addCustomMatchLocation,
    formTick: c.customMatchLocationFormTick,
    listenTo: c,
    imagePathOf: () => c.customMatchLocationImagePath,
  );
}
