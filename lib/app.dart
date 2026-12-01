import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solar_check/core/di/injection.dart';
import 'package:solar_check/core/router/router.dart';
import 'package:solar_check/features/auth/presentation/auth_bloc/auth.bloc.dart';

import 'flavors.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AuthBloc>(),
      child: MaterialApp.router(
        title: F.title,
        theme: ThemeData(primarySwatch: Colors.blue),
        routerConfig: createRouter(),
      ),
    );
  }
}
