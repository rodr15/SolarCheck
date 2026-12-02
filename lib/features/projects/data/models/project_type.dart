import 'package:solar_check/i18n/strings.g.dart';

enum ProjectType {
  utilityScale,
  distributedGeneration,
  selfConsumption,
}

extension ProjectTypeExtension on ProjectType {
  static ProjectType fromText(String text) {
    for (var status in ProjectType.values) {
      if (status.toString().toLowerCase() == text.toLowerCase()) {
        return status;
      }
    }
    return ProjectType.utilityScale;
  }

  String get text {
    switch (this) {
      case ProjectType.utilityScale:
        return t.projectType.utilityScale;
      case ProjectType.distributedGeneration:
        return t.projectType.distributedGeneration;
      case ProjectType.selfConsumption:
        return t.projectType.selfConsumption;
    }
  }
}
