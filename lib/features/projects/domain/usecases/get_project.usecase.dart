import 'package:injectable/injectable.dart';
import '../entities/project.entity.dart';
import '../repositories/projects.repository.dart';

@injectable
class GetProjectUseCase {
  final ProjectRepository _repository;

  GetProjectUseCase(this._repository);

  Future<ProjectEntity> call(String id) {
    return _repository.getProjectById(id);
  }
}
