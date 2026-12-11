import 'package:solar_check/features/projects/domain/entities/inspection.entity.dart';
import 'package:solar_check/features/projects/domain/entities/inspection.entity.extension.dart';
import 'package:solar_check/features/projects/domain/entities/inspection_progress.dart';
import 'package:solar_check/features/projects/domain/entities/project.entity.dart';
import 'package:solar_check/features/projects/domain/entities/validation.status.dart';

class ProjectListItem {
  const ProjectListItem({
    required Project project,
    required Inspection inspection,
  })  : _project = project,
        _inspection = inspection;

  final Project _project;
  final Inspection _inspection;

  DateTime get lastUpdated => _inspection.updatedAt;
  InspectionProgress get progress =>
      InspectionProgress(inspection: _inspection);
  Project get project => _project;
  Map<ValidationStatus, int> get inspectionValidation =>
      _inspection.getValidationStatusQty();
}
