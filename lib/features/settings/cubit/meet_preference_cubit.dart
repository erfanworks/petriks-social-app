import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
class MeetOption {
  final String icon;
  final String title;
  final String description;
  final int colorValue;
  const MeetOption({required this.icon, required this.title, required this.description, required this.colorValue});
}

class MeetPreferenceCubit extends SafeCubit<int> {
  MeetPreferenceCubit() : super(0);
  void notify() { if (!isClosed) emit(state + 1); }

  var selectedMeet = 'Both';

  var options = const <MeetOption>[
    MeetOption(icon: 'assets/icons/person_icon.svg', title: '1:1',         description: 'Focused, personal conversations for deeper connection.',              colorValue: 0xFFEDE9FE),
    MeetOption(icon: 'assets/icons/social_icon.svg',      title: 'Small group', description: 'Dynamic interactions with 3-5 like-minded people.',                   colorValue: 0xFFEDE9FE),
    MeetOption(icon: 'assets/icons/both_person_icon.svg',       title: 'Both',        description: 'I\'m open to all types of discovery and social experiences.',          colorValue: 0xFFEDE9FE),
  ];

  void onMeetSelected(String meet) { selectedMeet = meet; notify(); }

  bool isSaving = false;

  Future<void> onSave() async {
    if (isSaving) return;
    isSaving = true;
    notify();
    await DemoApi.call(); // TODO(API): save meet preference
    if (isClosed) return;
    isSaving = false;
    notify();
    appRouter.getBack();
  }
}