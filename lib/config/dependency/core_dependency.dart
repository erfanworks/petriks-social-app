import 'package:get_it/get_it.dart';
import 'package:petriks_flutter_app/features/chat/cubit/chat_cubit.dart';

class CoreDependency {
  static void dependencies() {
    // App-wide cubits (GetX `Get.put(..., permanent: true)` equivalents).
    GetIt.I.registerLazySingleton<ChatCubit>(() => ChatCubit());
  }
}
