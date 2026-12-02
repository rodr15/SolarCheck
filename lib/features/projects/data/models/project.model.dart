import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:solar_check/features/projects/domain/entities/project.entity.dart';

part 'project.model.freezed.dart';
part 'project.model.g.dart';

@freezed
abstract class ProjectModel with _$ProjectModel {
  const ProjectModel._();

  const factory ProjectModel({
    @JsonKey(name: 'projectId') required String projectId,
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'type') required String type,
    @Default([]) List<String> inspectionIds,
  }) = _ProjectModel;

  factory ProjectModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectModelFromJson(json);

  ProjectEntity toEntity() => ProjectEntity(
        projectId: projectId,
        name: name,
        type: type,
        inspectionIds: inspectionIds,
      );

  factory ProjectModel.fromEntity(ProjectEntity entity) => ProjectModel(
        projectId: entity.projectId,
        name: entity.name,
        type: entity.type,
        inspectionIds: entity.inspectionIds,
      );
}
