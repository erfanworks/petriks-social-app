import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/shared/widget/app_snack_bar/app_snack_bar.dart';

class MoodItem {
  final String emoji;
  final String title;
  const MoodItem({required this.emoji, required this.title});
}

class CurrentMoodCubit extends SafeCubit<int> {
  CurrentMoodCubit() : super(0);
  void notify() { if (!isClosed) emit(state + 1); }

  var selectedIndex = (-1);

  var items = const [
    MoodItem(emoji: '🏠', title: 'Get out of the house'),
    MoodItem(emoji: '💬', title: 'Talk to someone'),
    MoodItem(emoji: '🙏', title: 'Do something calm'),
    MoodItem(emoji: '⚡', title: 'Do something active'),
    MoodItem(emoji: '😄', title: 'Laugh more'),
    MoodItem(emoji: '✨', title: 'Try something new'),
    MoodItem(emoji: '🌍', title: 'Meet people in my language'),
  ];

  void select(int i) { selectedIndex = i; notify(); }

  bool isSaving = false;

  Future<void> onSave() async {
    if (isSaving) return;
    if (selectedIndex == -1) {
      AppSnackBar.error('Please select a mood');
      return;
    }
    isSaving = true;
    notify();
    await DemoApi.call(); // TODO(API): save current mood
    if (isClosed) return;
    isSaving = false;
    notify();
    AppSnackBar.success('Mood updated! ✅');
  }
}