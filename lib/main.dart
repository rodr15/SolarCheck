import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solar_check/core/di/injection.dart';

import 'app.dart';
import 'flavors.dart';

void main() async {
  F.appFlavor = Flavor.values.firstWhere(
    (element) => element.name == appFlavor,
  );

  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();

  runApp(const App());
}
