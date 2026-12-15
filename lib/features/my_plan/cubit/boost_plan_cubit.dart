import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/shared/widget/app_snack_bar/app_snack_bar.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';

class BoostPackage {
  final String title;
  final String subtitle;
  final String price;
  const BoostPackage({required this.title, required this.subtitle, required this.price});
}

class BoostPlanCubit extends SafeCubit<int> {
  BoostPlanCubit() : super(0);
  void notify() { if (!isClosed) emit(state + 1); }

  var selectedPackage = 1; // default: 3 Days selected (matches SS)

  final features = const [
    'Appear higher in Feed',
    'Show in Discovery',
    'Increase engagement',
    'Reach nearby users',
  ];

  // final packages = const [
  //   BoostPackage(title: '24 Hours', subtitle: 'Essential for short-term visibility', price: '£2.99'),
  //   BoostPackage(title: '3 Days',   subtitle: 'Optimal balance for events',          price: '£4.99'),
  //   BoostPackage(title: '7 days',   subtitle: 'Optimal balance for events',          price: '£9.99'),
  // ];

  void selectPackage(int index) {
    selectedPackage = index;
    notify();
  }

  bool isBoosting = false;

  Future<void> onConfirm() async {
    if (isBoosting) return;
    isBoosting = true;
    notify();
    await DemoApi.call(); // TODO(API): purchase boost package (selectedPackage)
    if (isClosed) return;
    isBoosting = false;
    notify();
    appRouter.getBack();
    AppSnackBar.success("Your plan has been boosted! 🚀", seconds: 2);
  }
}