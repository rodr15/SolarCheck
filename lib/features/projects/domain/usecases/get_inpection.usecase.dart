import 'package:injectable/injectable.dart';
import 'package:solar_check/features/projects/domain/entities/inspection.entity.dart';
import 'package:solar_check/features/projects/domain/repositories/inspections.repository.dart';

@injectable
class GetInspectionUseCase {
  GetInspectionUseCase({required InspectionsRepository repository})
      : _repository = repository;
  final InspectionsRepository _repository;
  Future<Inspection> call(String id) {
    return _repository.getById(id);
  }
}
