import 'package:formz/formz.dart';
import 'package:solar_check/features/projects/domain/entities/project_type.dart';

enum ProjectTypeValidationError { required }

class ProjectTypeInput
    extends FormzInput<ProjectType, ProjectTypeValidationError> {
  const ProjectTypeInput.pure([super.value = ProjectType.utilityScale])
      : super.pure();
  const ProjectTypeInput.dirty([super.value = ProjectType.utilityScale])
      : super.dirty();

  @override
  ProjectTypeValidationError? validator(ProjectType? value) {
    return value == null ? ProjectTypeValidationError.required : null;
  }
}
