import 'package:material_ui/material_ui.dart';
import 'package:solar_check/core/di/injection.dart';
import 'package:solar_check/core/router/router.dart';

import 'flavors.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: F.title,
      theme: ThemeData(primarySwatch: Colors.blue),
      routerConfig: getIt<AppRouter>().router,
    );
  }
}
