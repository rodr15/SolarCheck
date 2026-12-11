import 'package:solar_check/features/projects/domain/entities/inspection.entity.dart';
import 'package:solar_check/features/projects/domain/entities/section.entity.dart';
import 'package:solar_check/features/projects/domain/entities/validation.status.dart';

extension InspectionUpdateX on Inspection {
  Inspection updateSectionItem({
    required SectionItem updatedItem,
  }) {
    return copyWith(
      inspectionAnswers: inspectionAnswers
          .map((section) => section.replaceItem(updatedItem))
          .toList(),
    );
  }

  List<SectionItem> getAllFlattenItems() {
    return inspectionAnswers
        .expand((section) => section.getFlattenItems())
        .toList();
  }

  Map<ValidationStatus, int> getValidationStatusQty() {
    final statusQty = {
      for (final status in ValidationStatus.values) status: 0,
    };

    for (final item in getAllFlattenItems()) {
      statusQty[item.status] = (statusQty[item.status] ?? 0) + 1;
    }

    return statusQty;
  }
}
