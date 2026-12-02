import 'package:hive_ce/hive_ce.dart';
import 'package:injectable/injectable.dart';
import 'package:solar_check/features/projects/data/models/project.model.dart';

@LazySingleton()
class ProjectLocalDataSource {
  ProjectLocalDataSource({required Box<ProjectModel> projectBox})
      : _projectBox = projectBox;

  final Box<ProjectModel> _projectBox;

  Future<ProjectModel?> getById(String id) async => _projectBox.get(id);
  Future<List<ProjectModel>> getAllProjects() async =>
      _projectBox.values.toList();

  Future<void> save(ProjectModel project) async =>
      _projectBox.put(project.projectId, project);
}
