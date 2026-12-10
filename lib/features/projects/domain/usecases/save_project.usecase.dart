import 'package:injectable/injectable.dart';
import 'package:solar_check/features/projects/domain/entities/project.entity.dart';
import 'package:solar_check/features/projects/domain/repositories/projects.repository.dart';

@injectable
class SaveProjectUseCase {
  final ProjectRepository _repository;

  SaveProjectUseCase(this._repository);

  Future<void> call(Project project) async {
    return await _repository.saveProject(project);
  }
}
