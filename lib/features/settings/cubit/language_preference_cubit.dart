import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
class LanguagePreferenceCubit extends SafeCubit<int> {
  LanguagePreferenceCubit() : super(0);
  void notify() { if (!isClosed) emit(state + 1); }

  var allLanguages = const [
    'English', 'Spanish', 'French', 'German',
    'Mandarin', 'Japanese', 'Hindi', 'Arabic',
    'Portuguese', 'Italian',
  ];

  var selectedLanguages = <String>['English', 'Spanish'];

  var selectedChatLanguage = '';

  var isDropdownOpen = false;

  void onLanguageToggle(String lang) {
    if (selectedLanguages.contains(lang)) {
      if (selectedLanguages.length > 1) selectedLanguages.remove(lang);
    } else {
      selectedLanguages.add(lang);
    }
    notify();
  }

  void onChatLanguageSelected(String lang) {
    selectedChatLanguage = lang;
    isDropdownOpen = false;
    notify();
  }

  bool isSaving = false;

  Future<void> onSave() async {
    if (isSaving) return;
    isSaving = true;
    notify();
    await DemoApi.call(); // TODO(API): save language preferences
    if (isClosed) return;
    isSaving = false;
    notify();
    appRouter.getBack();
  }
}