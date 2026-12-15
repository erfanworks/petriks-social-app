import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'dart:ui';

import 'package:petriks_flutter_app/shared/widget/app_snack_bar/app_snack_bar.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';

class TrialPlan {
  final String title;
  final String subtitle;
  final String price;
  final String period;
  const TrialPlan({required this.title, required this.subtitle, required this.price, required this.period});
}

class FreeTrialEndedCubit extends SafeCubit<int> {
  FreeTrialEndedCubit({this.onConfirmArg}) : super(0) { onInit(); }

  /// Route arg (GetX `Get.arguments?['onConfirm']`).
  final VoidCallback? onConfirmArg;
  void notify() { if (!isClosed) emit(state + 1); }

  int? selectedPlan;
  VoidCallback? onConfirmCallback;

  final plans = const [
    TrialPlan(title: 'GoodNiva Plus', subtitle: 'Full plus access',      price: 'GBP  £15',   period: '/ month'),
    TrialPlan(title: 'Create 1 Plan', subtitle: 'Allows user to create 1 plan', price: 'GBP  £1.49', period: ''),
  ];

  final features = const [
    'Unlimited Plan Joins',     'Create Plans',
    'Join Communities',         'Create Communities',
    'Join Competitions',        'Create Competitions',
    'Manage Teams',             'Create Recurring Activities',
    'Community Admin Tools',    'Advanced Filters',
    'Saved Vibe Preferences',   'Better Reminders',
    'Safety Tools',             'Block/reports',
    'Optional Partner Venue Suggestions',
  ];

  bool get canConfirm => selectedPlan != null;

  void selectPlan(int index) {
    selectedPlan = index;
    notify();
  }

  void onInit() {
    onConfirmCallback = onConfirmArg;
  }

  bool isConfirming = false;

  Future<void> onConfirm() async {
    if (!canConfirm) return;
    if (isConfirming) return;
    isConfirming = true;
    notify();
    await DemoApi.call(); // TODO(API): purchase selected plan (selectedPlan)
    if (isClosed) return;
    isConfirming = false;
    notify();
    appRouter.getBack();
    onConfirmCallback?.call();
  }

  void onMaybeLater() => appRouter.getBack();
}