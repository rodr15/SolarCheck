import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:solar_check/core/hive/hive_registrar.g.dart';
import 'package:solar_check/features/auth/data/models/user.model.dart';
import 'package:solar_check/features/projects/data/models/inspection.model.dart';
import 'package:solar_check/features/projects/data/models/project.model.dart';

@module
abstract class HiveModule {
  @preResolve
  @singleton
  Future<HiveInterface> hive() async {
    await Hive.initFlutter();
    Hive.registerAdapters();
    return Hive;
  }

  @preResolve
  @lazySingleton
  Future<Box<UserModel>> userBox(HiveInterface hive) {
    return hive.openBox<UserModel>('user_box');
  }

  @preResolve
  @lazySingleton
  Future<Box<ProjectModel>> projectsBox(HiveInterface hive) {
    return hive.openBox<ProjectModel>('projects_box');
  }

  @preResolve
  @lazySingleton
  Future<Box<InspectionModel>> inspectionsBox(HiveInterface hive) {
    return hive.openBox<InspectionModel>('inspections_box');
  }
}
