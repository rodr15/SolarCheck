import 'dart:typed_data';

import 'package:injectable/injectable.dart';
import 'package:solar_check/core/errors/errors.dart';
import 'package:solar_check/features/projects/data/datasources/local/inspections.local.datasource.dart';
import 'package:solar_check/features/projects/data/models/inspection.model.dart';
import 'package:solar_check/features/projects/domain/entities/inspection.entity.dart';
import 'package:solar_check/features/projects/domain/exporters/inspection.export.dart';
import 'package:solar_check/features/projects/domain/repositories/inspections.repository.dart';

@Injectable(as: InspectionsRepository)
class InspectionsRepositoryImpl implements InspectionsRepository {
  final InspectionLocalDataSource _dataSource;
  final InspectionExport _exporter;

  InspectionsRepositoryImpl({
    required InspectionLocalDataSource dataSource,
    required InspectionExport exporter,
  })  : _exporter = exporter,
        _dataSource = dataSource;

  @override
  Future<Inspection> getById(String id) async {
    try {
      return (await _dataSource.getById(id))!.toEntity();
    } catch (e) {
      throw AppException(AppErrorCode.inspectionNotFound, detail: e.toString());
    }
  }

  @override
  Future<List<Inspection>> getByProjectId(String projectId) async {
    try {
      final list = await _dataSource.getByProjectId(projectId);
      return list.map((i) => i.toEntity()).toList();
    } catch (e) {
      throw AppException(AppErrorCode.inspectionNotFound, detail: e.toString());
    }
  }

  @override
  Future<Inspection> getLastInspectionByProjectId(String projectId) async {
    try {
      return (await _dataSource.getLastInspectionByProjectId(projectId))!
          .toEntity();
    } catch (e) {
      throw AppException(AppErrorCode.inspectionNotFound, detail: e.toString());
    }
  }

  @override
  Stream<void> watchInspectionsChanges() {
    return _dataSource.watchInspectionsChanges();
  }

  @override
  Future<void> saveInspection(Inspection inspection) async {
    await _dataSource.save(InspectionModel.fromEntity(inspection));
  }

  @override
  Stream<Inspection> watchInspection(String inspectionId) {
    return _dataSource
        .watchInspection(inspectionId)
        .map((model) => model.toEntity())
        .handleError((Object error, StackTrace stackTrace) {
      if (error is AppException) {
        throw error;
      }
      throw AppException(
        AppErrorCode.storageFailure,
        detail: error.toString(),
      );
    });
  }

  @override
  Future<Uint8List> export(Inspection inspection) =>
      _exporter.export(inspection);
}
