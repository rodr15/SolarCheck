import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solar_check/core/di/injection.dart';
import 'package:solar_check/core/router/router.dart';
import 'package:solar_check/core/theme/theme.dart';

import 'package:solar_check/flavors.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: kDebugMode,
      title: F.title,
      theme: AppTheme.lightTheme,
      routerConfig: getIt<AppRouter>().router,
    );
  }
}
