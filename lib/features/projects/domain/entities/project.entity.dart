import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:solar_check/features/projects/domain/entities/project_type.dart';
import 'package:uuid/uuid.dart';

part 'project.entity.freezed.dart';

@freezed
class Project with _$Project {
  final String projectId;
  final String name;
  final ProjectType type;

  Project({
    String? projectId,
    required this.name,
    required this.type,
  }) : projectId = projectId ?? const Uuid().v4();
}
