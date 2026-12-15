import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/shared/widget/BlockService/block_service.dart';
import 'package:petriks_flutter_app/shared/widget/JoinedParticipantsSheet/joined_participants_sheet.dart';
import 'package:petriks_flutter_app/features/my_plan/cubit/my_plan_cubit.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';

class CreatedPlanDetailsCubit extends SafeCubit<int> {
  CreatedPlanDetailsCubit({this.planArg}) : super(0) { onInit(); }

  /// Route arg (GetX `Get.arguments is PlanModel`).
  final PlanModel? planArg;
  void notify() { if (!isClosed) emit(state + 1); }

  PlanModel? plan;

  // TODO(API): API থেকে joined user আসলে এই list বদলে দেবেন
  final List<JoinedParticipant> joinedParticipants = const [
    JoinedParticipant(name: 'Sarah Lee', image: 'assets/images/person1_img.jpg'),
    JoinedParticipant(name: 'James Carter', image: 'assets/images/onboarding5_img.jpg'),
    JoinedParticipant(name: 'Priya Patel', image: 'assets/images/onboarding3_img.jpg'),
  ];

  void showJoinedParticipants() {
    JoinedParticipantsSheet.show(
      participants: joinedParticipants
          .where((p) => !BlockService.to.isBlocked(p.name))
          .toList(),
      maxCount: 6,
    );
  }

  bool isLoading = true;

  void onInit() {
    if (planArg != null) {
      plan = planArg;
    }
    _load();
  }

  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch created plan details + participants
    if (isClosed) return;
    isLoading = false;
    notify();
  }
}
