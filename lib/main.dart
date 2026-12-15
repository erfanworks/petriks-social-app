import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/config/bloc/app_bloc_observer.dart';
import 'package:petriks_flutter_app/config/dependency/dependency_injection.dart';
import 'package:petriks_flutter_app/my_app.dart';

void main() async {
  Bloc.observer = AppBlocObserver();

  if (kDebugMode) {
    ErrorWidget.builder = (FlutterErrorDetails details) {
      debugPrint('Flutter error: ${details.exception}');
      return const Center(child: Text('Oops, something went wrong'));
    };
  }

  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  await init();
  runApp(const MyApp());
}

Future<void> init() async {
  DependencyInjection().dependencies();
}
