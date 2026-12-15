import 'package:get_it/get_it.dart';
import 'package:petriks_flutter_app/core/service/storage/storage_services.dart';

class RealRepositoryDependency {
  static void dependencies() {
    GetIt.I.registerLazySingleton<StorageServices>(
      () => StorageServices.instance,
    );
  }
}
