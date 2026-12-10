import 'package:injectable/injectable.dart';
import 'package:solar_check/core/services/file_delivery.service.dart';
import 'package:solar_check/features/projects/domain/entities/inspection.entity.dart';
import 'package:solar_check/features/projects/domain/repositories/inspections.repository.dart';
import 'package:solar_check/features/projects/domain/usecases/get_project.usecase.dart';

@injectable
class DownloadInspectionUseCase {
  DownloadInspectionUseCase(
      {required InspectionsRepository repository,
      required FileDeliveryService fileDelivery,
      required GetProjectUseCase getProject})
      : _fileDelivery = fileDelivery,
        _getProject = getProject,
        _repository = repository;
  final InspectionsRepository _repository;
  final FileDeliveryService _fileDelivery;
  final GetProjectUseCase _getProject;
  Future<void> call(Inspection inspection) async {
    final project = await _getProject.call(inspection.projectId);
    final exportData = await _repository.export(inspection);
    _fileDelivery.saveBytes(
      bytes: exportData,
      fileName: '${project.name}.xlsx',
    );
  }
}
