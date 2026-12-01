import 'package:hive_ce/hive.dart';
import 'package:solar_check/features/auth/data/models/user.model.dart';

part 'hive.adapters.g.dart';

@GenerateAdapters([
  // AdapterSpec<InspectionModel>(),
  // AdapterSpec<SectionModel>(),
  // AdapterSpec<SectionItemModel>(),
  AdapterSpec<UserModel>(),
  // AdapterSpec<ProjectModel>(),
])
class HiveAdapters {}
