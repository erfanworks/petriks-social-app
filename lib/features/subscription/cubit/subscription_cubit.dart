import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'dart:ui';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/core/service/session/app_session.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';

class PlanFeature {
  final String label;
  const PlanFeature(this.label);
}

class SubscriptionCubit extends SafeCubit<int> {
  SubscriptionCubit({this.onConfirm, this.showFreePlanArg = false}) : super(0) { onInit(); }

  /// Route args (GetX `Get.arguments['onConfirm' / 'showFreePlan']`).
  final VoidCallback? onConfirm;
  final bool showFreePlanArg;
  void notify() { if (!isClosed) emit(state + 1); }

  var selectedTab = 0; // 0 = Monthly, 1 = Yearly
  var showFreePlan = false;
  VoidCallback? onConfirmCallback;

  void onInit() {
    onConfirmCallback = onConfirm;
    showFreePlan = showFreePlanArg;
  }

  var freeFeatures = const <PlanFeature>[
    PlanFeature(ConstString.freeFeature1),
    PlanFeature(ConstString.freeFeature2),
    PlanFeature(ConstString.freeFeature3),
    PlanFeature(ConstString.freeFeature4),
    PlanFeature(ConstString.freeFeature5),
    PlanFeature(ConstString.freeFeature6),
    PlanFeature(ConstString.freeFeature7),
    PlanFeature(ConstString.freeFeature8),
    PlanFeature(ConstString.freeFeature9),
    PlanFeature(ConstString.freeFeature10),
    PlanFeature(ConstString.freeFeature11),
  ];

  var premiumFeatures = const <PlanFeature>[
    PlanFeature(ConstString.premiumFeature1),
    PlanFeature(ConstString.premiumFeature2),
    PlanFeature(ConstString.premiumFeature3),
    PlanFeature(ConstString.premiumFeature4),
    PlanFeature(ConstString.premiumFeature5),
    PlanFeature(ConstString.premiumFeature6),
    PlanFeature(ConstString.premiumFeature7),
    PlanFeature(ConstString.premiumFeature8),
    PlanFeature(ConstString.premiumFeature9),
    PlanFeature(ConstString.premiumFeature10),
    PlanFeature(ConstString.premiumFeature11),
    PlanFeature(ConstString.premiumFeature12),
    PlanFeature(ConstString.premiumFeature13),
    PlanFeature(ConstString.premiumFeature14),
    PlanFeature(ConstString.premiumFeature15),
    PlanFeature(ConstString.premiumFeature16),
    PlanFeature(ConstString.premiumFeature17),
    PlanFeature(ConstString.premiumFeature18),
    PlanFeature(ConstString.premiumFeature19),
  ];

  String get priceLabel  => selectedTab == 0 ? ConstString.monthlyPrice  : ConstString.yearlyPrice;
  String get periodLabel => selectedTab == 0 ? ConstString.perMonth : ConstString.perYear;

  void onTabChanged(int index) { selectedTab = index; notify(); }
  bool isJoiningFree = false;
  bool isUpgrading = false;

  Future<void> onJoinFree() async {
    if (isJoiningFree) return;
    isJoiningFree = true;
    notify();
    await DemoApi.call(); // TODO(API): activate free plan
    if (isClosed) return;
    isJoiningFree = false;
    notify();
    if (onConfirmCallback != null) {
      appRouter.getBack();
      onConfirmCallback?.call();
    } else {
      // End of the sign-up flow → next launches open Home directly.
      await AppSession.completeProfile();
      if (isClosed) return;
      appRouter.replaceAll([NavBarRoute()]);
    }
  }


  Future<void> onUpgradePremium() async {
    if (isUpgrading) return;
    isUpgrading = true;
    notify();
    await DemoApi.call(); // TODO(API): purchase / confirm premium subscription
    if (isClosed) return;
    isUpgrading = false;
    notify();
    appRouter.getBack();
    onConfirmCallback?.call();
  }
}