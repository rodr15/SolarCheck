import 'package:injectable/injectable.dart';
import 'package:solar_check/features/projects/domain/entities/inspection.entity.dart';
import 'package:solar_check/features/projects/domain/repositories/inspections.repository.dart';

@injectable
class SaveInspectionUseCase {
  SaveInspectionUseCase({required InspectionsRepository repository})
      : _repository = repository;
  final InspectionsRepository _repository;
  Future<void> call(Inspection inspection) =>
      _repository.saveInspection(inspection);
}
