import 'package:petriks_flutter_app/shared/utils/list_extensions.dart';

extension FirstWhereOrNullExt<E> on List<E> {
  E? firstWhereOrNull(bool Function(E element) test) {
    for (final e in this) {
      if (test(e)) return e;
    }
    return null;
  }
}
