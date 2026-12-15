import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:material_ui/material_ui.dart';
// Terms Controller
class TermsCubit extends SafeCubit<int> {
  TermsCubit() : super(0);
  void notify() { if (!isClosed) emit(state + 1); }

  var hasReadAll = false;
  void onScrollEnd() { hasReadAll = true; notify(); }
}



