import 'package:injectable/injectable.dart';
import 'package:solar_check/core/errors/errors.dart';
import 'package:solar_check/features/projects/domain/entities/project.entity.dart';
import 'package:solar_check/features/projects/domain/entities/project_list_item.dart';
import 'package:solar_check/features/projects/domain/repositories/inspections.repository.dart';
import 'package:solar_check/features/projects/domain/usecases/get_all_project.usecase.dart';

@injectable
class WatchAllProjectsWithProgressUseCase {
  const WatchAllProjectsWithProgressUseCase(
    this._getAllProjects,
    this._inspectionsRepository,
  );

  final GetAllProjectUseCase _getAllProjects;
  final InspectionsRepository _inspectionsRepository;

  Stream<List<ProjectListItem>> call() async* {
    yield await _fetchAll();

    await for (final _ in _inspectionsRepository.watchInspectionsChanges()) {
      yield await _fetchAll();
    }
  }

  Future<List<ProjectListItem>> _fetchAll() async {
    try {
      final projects = await _getAllProjects();
      return await Future.wait(projects.map(_toProjectListItem));
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException(
        AppErrorCode.projectNotFound,
        detail: e.toString(),
      );
    }
  }

  Future<ProjectListItem> _toProjectListItem(ProjectEntity project) async {
    try {
      final inspection = await _inspectionsRepository
          .getLastInspectionByProjectId(project.projectId);

      return ProjectListItem(
        project: project,
        inspection: inspection,
      );
    } catch (e) {
      throw AppException(
        AppErrorCode.projectNotFound,
        detail: e.toString(),
      );
    }
  }
}
