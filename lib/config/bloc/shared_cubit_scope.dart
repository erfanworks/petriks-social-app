import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit_scope.dart';
import 'cubit_scope_value.dart';
import 'safe_cubit.dart';

/// Provides a cubit that may be shared across routes.
///
/// Mirrors GetX `Get.find` semantics: when a parent route already owns the
/// cubit it passes it in via [cubit] and this screen reuses it (without
/// closing it). Otherwise a new cubit is created and owned by this screen.
///
/// The reuse-or-create decision is taken once, when the scope is first
/// mounted, so a later rebuild can never swap (and close) the owned cubit.
class SharedCubitScope<T extends SafeCubit<S>, S> extends StatefulWidget {
  const SharedCubitScope({
    required this.create,
    required this.builder,
    this.cubit,
    super.key,
  });

  final T? cubit;
  final T Function() create;
  final Widget Function(BuildContext context, T cubit, S state) builder;

  @override
  State<SharedCubitScope<T, S>> createState() => _SharedCubitScopeState<T, S>();
}

class _SharedCubitScopeState<T extends SafeCubit<S>, S>
    extends State<SharedCubitScope<T, S>> {
  late final T? _existing = widget.cubit;

  @override
  Widget build(BuildContext context) {
    final existing = _existing;
    if (existing != null) {
      return CubitScopeValue<T, S>(cubit: existing, builder: widget.builder);
    }
    return CubitScope<T, S>(create: widget.create, builder: widget.builder);
  }
}

/// Rebuilds on every state change of an already provided cubit [T]
/// (the replacement for a GetX `Obx` that read a `Get.find` controller).
class CubitBuilder<T extends Cubit<S>, S> extends StatelessWidget {
  const CubitBuilder({required this.builder, super.key});

  final Widget Function(BuildContext context, T cubit, S state) builder;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<T, S>(
      builder: (context, state) => builder(context, context.read<T>(), state),
    );
  }
}
