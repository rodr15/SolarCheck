import 'package:injectable/injectable.dart';
import 'package:solar_check/features/projects/domain/entities/project.entity.dart';
import 'package:solar_check/features/projects/domain/usecases/create_inspection.usecase.dart';
import 'package:solar_check/features/projects/domain/usecases/save_project.usecase.dart';

@injectable
class CreateProjectWithInspectionUseCase {
  const CreateProjectWithInspectionUseCase(
    this._saveProjectUseCase,
    this._createInspectionUseCase,
  );

  final SaveProjectUseCase _saveProjectUseCase;
  final CreateInspectionUseCase _createInspectionUseCase;

  Future<void> call(Project project) async {
    await _saveProjectUseCase(project);
    await _createInspectionUseCase.call(project.projectId);
  }
}
