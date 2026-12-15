import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
class VibeOption {
  final String icon;
  final String title;
  final String description;
  const VibeOption({required this.icon, required this.title, required this.description});
}

class VibeSocialEnergyCubit extends SafeCubit<int> {
  VibeSocialEnergyCubit() : super(0);
  void notify() { if (!isClosed) emit(state + 1); }

  var selectedVibe = 'Social';

  var options = const <VibeOption>[
    VibeOption(icon: 'assets/icons/quit_icon.svg',      title: 'Quiet',     description: 'You prefer low-key, intimate settings and deep one-on-one conversations.'),
    VibeOption(icon: 'assets/icons/easygoing_icon.svg',      title: 'Easygoing', description: 'A balanced mix—you\'re comfortable in groups but also enjoy calm moments.'),
    VibeOption(icon: 'assets/icons/person_group_icon.svg',    title: 'Social',    description: 'You thrive in active environments and love meeting new groups of people.'),
    VibeOption(icon: 'assets/icons/lively_icon.svg',    title: 'Lively',    description: 'High energy! You enjoy loud music, big crowds, and vibrant social scenes.'),
  ];

  void onVibeSelected(String vibe) { selectedVibe = vibe; notify(); }

  bool isSaving = false;

  Future<void> onSave() async {
    if (isSaving) return;
    isSaving = true;
    notify();
    await DemoApi.call(); // TODO(API): save vibe / social energy
    if (isClosed) return;
    isSaving = false;
    notify();
    appRouter.getBack();
  }
}

