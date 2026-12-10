import 'package:injectable/injectable.dart';
import 'package:solar_check/features/projects/domain/entities/project.entity.dart';
import 'package:solar_check/features/projects/domain/repositories/projects.repository.dart';

@injectable
class GetAllProjectUseCase {
  final ProjectRepository _repository;

  GetAllProjectUseCase(this._repository);

  Future<List<Project>> call() {
    return _repository.getAllProjects();
  }
}
