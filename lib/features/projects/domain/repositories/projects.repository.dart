import '../entities/project.entity.dart';

abstract class ProjectRepository {
  Future<ProjectEntity> getProjectById(String id);
  Future<List<ProjectEntity>> getAllProjects();
}
