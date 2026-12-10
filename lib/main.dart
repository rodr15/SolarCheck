import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solar_check/core/di/injection.dart';
import 'package:solar_check/core/observers/bloc.observer.dart';
import 'package:solar_check/features/auth/presentation/bloc/auth/auth.bloc.dart';

import 'app.dart';
import 'flavors.dart';

void main() async {
  F.appFlavor = Flavor.values.firstWhere(
    (element) => element.name == appFlavor,
    orElse: () => Flavor.dev,
  );

  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  Bloc.observer = getIt<AppBlocObserver>();

  final authBloc = getIt<AuthBloc>();
  authBloc.add(AuthEvent.load());

  runApp(
    BlocProvider.value(
      value: authBloc,
      child: const App(),
    ),
  );
}
