import 'package:solar_check/features/projects/data/models/validation.status.dart';
import 'package:solar_check/features/projects/domain/entities/inspection.entity.dart';
import 'package:solar_check/features/projects/domain/entities/inspection.entity.extension.dart';
import 'package:solar_check/features/projects/domain/entities/inspection_progress.dart';
import 'package:solar_check/features/projects/domain/entities/project.entity.dart';

class ProjectListItem {
  const ProjectListItem(
      {required ProjectEntity project, required Inspection inspection})
      : _project = project,
        _inspection = inspection;

  final ProjectEntity _project;
  final Inspection _inspection;

  DateTime get lastUpdated => _inspection.updatedAt;
  InspectionProgress get progress =>
      InspectionProgress(inspection: _inspection);
  ProjectEntity get project => _project;
  Map<ValidationStatus, int> get inspectionValidation =>
      _inspection.getValidationStatusQty();
}
