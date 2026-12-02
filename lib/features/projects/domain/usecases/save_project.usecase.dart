import 'package:injectable/injectable.dart';
import '../entities/project.entity.dart';
import '../repositories/projects.repository.dart';

@injectable
class SaveProjectUseCase {
  final ProjectRepository _repository;

  SaveProjectUseCase(this._repository);

  Future<void> call(Project project) async {
    return await _repository.saveProject(project);
  }
}
