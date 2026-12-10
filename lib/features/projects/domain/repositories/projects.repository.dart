import 'package:solar_check/features/projects/domain/entities/project.entity.dart';

abstract class ProjectRepository {
  Future<Project> getProjectById(String id);
  Future<List<Project>> getAllProjects();

  Future<void> saveProject(Project project);
}
