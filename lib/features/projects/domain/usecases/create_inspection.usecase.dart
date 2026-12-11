import 'package:injectable/injectable.dart';
import 'package:solar_check/core/errors/errors.dart';
import 'package:solar_check/features/projects/domain/entities/inspection.entity.dart';
import 'package:solar_check/features/projects/domain/repositories/catalog.repository.dart';

import 'package:solar_check/features/projects/domain/repositories/inspections.repository.dart';

@injectable
class CreateInspectionUseCase {
  const CreateInspectionUseCase({
    required InspectionsRepository repository,
    required CatalogRepository catalogRepository,
  })  : _repository = repository,
        _catalogRepository = catalogRepository;

  final InspectionsRepository _repository;
  final CatalogRepository _catalogRepository;

  Future<void> call(String projectId) async {
    try {
      final catalog = await _catalogRepository.getCatalog();
      final inspection = Inspection(
        projectId: projectId,
        updatedAt: DateTime.now(),
        inspectionAnswers: catalog,
      );
      await _repository.saveInspection(inspection);
    } catch (e) {
      throw AppException(
        AppErrorCode.inspectionNotCreated,
        detail: e.toString(),
      );
    }
  }
}
