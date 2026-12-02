// domain/usecases/watch_inspection.usecase.dart
import 'package:injectable/injectable.dart';
import 'package:solar_check/features/projects/domain/entities/inspection.entity.dart';
import 'package:solar_check/features/projects/domain/repositories/inspections.repository.dart';

@injectable
class WatchInspectionUseCase {
  const WatchInspectionUseCase(this._repository);

  final InspectionsRepository _repository;

  Stream<Inspection> call(String inspectionId) {
    return _repository.watchInspection(inspectionId);
  }
}
