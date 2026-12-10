import 'dart:typed_data';

import 'package:solar_check/features/projects/domain/entities/inspection.entity.dart';

abstract interface class InspectionsRepository {
  Future<void> saveInspection(Inspection inspection);
  Future<Inspection> getById(String id);
  Future<List<Inspection>> getByProjectId(String projectId);
  Future<Inspection> getLastInspectionByProjectId(String projectId);
  Stream<void> watchInspectionsChanges();
  Stream<Inspection> watchInspection(String inspectionId);

  Future<Uint8List> export(Inspection inspection);
}
