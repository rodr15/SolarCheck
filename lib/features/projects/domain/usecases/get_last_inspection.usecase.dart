import 'package:injectable/injectable.dart';
import 'package:solar_check/features/projects/domain/entities/inspection.entity.dart';
import 'package:solar_check/features/projects/domain/repositories/inspections.repository.dart';

@injectable
class GetLastInspectionUseCase {
  final InspectionsRepository _repository;

  GetLastInspectionUseCase({required InspectionsRepository repository})
      : _repository = repository;

  Future<Inspection> call(String projectId) {
    return _repository.getLastInspectionByProjectId(projectId);
  }
}
