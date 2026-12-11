import 'package:hive_ce/hive_ce.dart';
import 'package:injectable/injectable.dart';
import 'package:solar_check/core/errors/errors.dart';
import 'package:solar_check/features/projects/data/models/inspection.model.dart';

@LazySingleton()
class InspectionLocalDataSource {
  InspectionLocalDataSource({required Box<InspectionModel> inspectionBox})
      : _inspectionsBox = inspectionBox;

  final Box<InspectionModel> _inspectionsBox;

  Future<InspectionModel?> getById(String id) async => _inspectionsBox.get(id);
  Future<List<InspectionModel>> getByProjectId(String projectId) async =>
      _inspectionsBox.values.where((i) => i.projectId == projectId).toList();
  Future<InspectionModel?> getLastInspectionByProjectId(
    String projectId,
  ) async {
    final inspections = await getByProjectId(projectId);

    if (inspections.isEmpty) return null;

    inspections.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

    return inspections.first;
  }

  Stream<void> watchInspectionsChanges() => _inspectionsBox.watch().map((_) {});

  Future<void> save(InspectionModel inspection) =>
      _inspectionsBox.put(inspection.inspectionId, inspection);

  Stream<InspectionModel> watchInspection(String inspectionId) async* {
    final initial = _inspectionsBox.get(inspectionId);
    if (initial == null) {      
      throw const AppException(AppErrorCode.inspectionNotFound);
    }
    yield initial;

    await for (final event in _inspectionsBox.watch(key: inspectionId)) {
      final updated = event.value as InspectionModel?;
      if (updated == null) {
        throw const AppException(AppErrorCode.inspectionNotFound);
      }
      yield updated;
    }
  }
}
