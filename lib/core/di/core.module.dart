import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

@module
abstract class CoreModule {
  @lazySingleton
  AssetBundle get assetBundle => rootBundle;
}
