import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';

class HomeCubit extends SafeCubit<int> {
  HomeCubit() : super(0);
  void notify() { if (!isClosed) emit(state + 1); }

  /// The HomeCubit of the mounted NavBar route (GetX `Get.find<HomeController>`).
  static final List<HomeCubit> _alive = [];
  static HomeCubit? get current => _alive.isEmpty ? null : _alive.last;

  HomeCubit register() {
    _alive.add(this);
    return this;
  }

  @override
  Future<void> close() {
    _alive.remove(this);
    return super.close();
  }

  var tabs = ['For You', 'Vibe', 'Feed', 'Community'];
  int selectedTab = 0;

  /// Set by the home screen: scrolls the active tab to the top.
  void Function()? scrollToTop;
  double radiusValue = 40.0;

  void updateRadius(double val) {
    radiusValue = val;
    notify();
  }

  void selectTab(int index) {
    selectedTab = index;
    notify();
  }
}
