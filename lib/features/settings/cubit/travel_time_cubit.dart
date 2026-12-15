import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
class TravelTimeCubit extends SafeCubit<int> {
  TravelTimeCubit() : super(0);
  void notify() { if (!isClosed) emit(state + 1); }

  var currentLocation = 'City/Town: London';

  var commuteMinutes = 15.0;
  var selectedTransport = 'Walking';

  var transportOptions = ['Walking', 'Driving'];

  String get commuteLabel {
    if (commuteMinutes >= 60) return 'Flexible';
    return commuteMinutes.toInt().toString();
  }

  bool get isFlexible => commuteMinutes >= 60;

  void onSliderChanged(double value) { commuteMinutes = value; notify(); }

  void selectTransport(String t) { selectedTransport = t; notify(); }

  void editLocation() {
    // TODO: open location picker
  }

  bool isSaving = false;

  Future<void> onSave() async {
    if (isSaving) return;
    isSaving = true;
    notify();
    await DemoApi.call(); // TODO(API): save travel time & transport
    if (isClosed) return;
    isSaving = false;
    notify();
    appRouter.getBack();
  }
}
