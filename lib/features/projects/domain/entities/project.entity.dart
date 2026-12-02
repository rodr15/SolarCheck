import 'package:freezed_annotation/freezed_annotation.dart';

part 'project.entity.freezed.dart';

@freezed
abstract class ProjectEntity with _$ProjectEntity {
  const factory ProjectEntity({
    required String projectId,
    required String name,
    required String type,
    required List<String> inspectionIds,
  }) = _ProjectEntity;
}
