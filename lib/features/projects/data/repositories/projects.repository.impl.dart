import 'package:injectable/injectable.dart';
import 'package:solar_check/core/errors/errors.dart';
import 'package:solar_check/features/projects/data/datasources/local/projects.local.datasource.dart';
import 'package:solar_check/features/projects/domain/entities/project.entity.dart';
import 'package:solar_check/features/projects/domain/repositories/projects.repository.dart';

@LazySingleton(as: ProjectRepository)
class ProjectRepositoryImpl implements ProjectRepository {
  ProjectRepositoryImpl(this._localDataSource);

  final ProjectLocalDataSource _localDataSource;

  @override
  Future<ProjectEntity> getProjectById(String projectId) async {
    try {
      final model = await _localDataSource.getById(projectId);
      if (model == null) {
        throw const AppException(AppErrorCode.projectNotFound);
      }
      return model.toEntity();
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException(AppErrorCode.storageFailure, detail: e.toString());
    }
  }

  @override
  Future<List<ProjectEntity>> getAllProjects() async {
    try {
      final list = await _localDataSource.getAllProjects();
      return list.map((p) => p.toEntity()).toList();
    } catch (e) {
      throw AppException(AppErrorCode.storageFailure, detail: e.toString());
    }
  }
}
