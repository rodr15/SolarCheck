import 'package:injectable/injectable.dart';
import '../entities/project.entity.dart';
import '../repositories/projects.repository.dart';

@injectable
class GetAllProjectUseCase {
  final ProjectRepository _repository;

  GetAllProjectUseCase(this._repository);

  Future<List<Project>> call() {
    return _repository.getAllProjects();
  }
}
