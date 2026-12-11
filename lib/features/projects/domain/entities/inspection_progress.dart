import 'package:solar_check/features/projects/domain/entities/inspection.entity.dart';
import 'package:solar_check/features/projects/domain/entities/inspection.entity.extension.dart';
import 'package:solar_check/features/projects/domain/entities/section.entity.dart';
import 'package:solar_check/features/projects/domain/entities/validation.status.dart';

class InspectionProgress {
  InspectionProgress({required this.inspection})
      : _items = inspection.getAllFlattenItems();

  final Inspection inspection;
  final List<SectionItem> _items;

  int get completed =>
      _items.where((i) => i.status == ValidationStatus.approved).length;

  int get total => _items.length;

  double get fraction => total == 0 ? 0.0 : completed / total;

  int get percentage => (fraction * 100).round();
}
