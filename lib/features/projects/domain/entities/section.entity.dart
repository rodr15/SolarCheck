import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:solar_check/features/projects/domain/entities/validation.status.dart';

part 'section.entity.freezed.dart';

@freezed
class SectionEntry with _$SectionEntry {
  const SectionEntry();
}

@freezed
abstract class Section extends SectionEntry with _$Section {
  const Section._();
  const factory Section({
    required String title,
    required List<SectionEntry> items,
  }) = _Section;

  Section replaceItem(SectionItem updatedItem, {String currentParent = ''}) {
    return copyWith(
      items: items.map((entry) {
        if (entry is SectionItem &&
            entry.title == updatedItem.title &&
            currentParent == updatedItem.parentTitle) {
          return updatedItem;
        }
        if (entry is Section) {
          return entry.replaceItem(updatedItem, currentParent: entry.title);
        }
        return entry;
      }).toList(),
    );
  }

  List<SectionItem> getFlattenItems({String? parent}) {
    final List<SectionItem> flattenItems = [];

    for (SectionEntry i in items) {
      if (i is Section) {
        flattenItems.addAll(i.getFlattenItems(parent: i.title));
        continue;
      }
      if (i is SectionItem) {
        final item = i.copyWith(parentTitle: parent ?? '');
        flattenItems.add(item);
        continue;
      }
    }

    return flattenItems;
  }
}

@freezed
abstract class SectionItem extends SectionEntry with _$SectionItem {
  const SectionItem._();
  const factory SectionItem({
    required String title,
    @Default(false) bool couldHaveComments,
    String? comments,
    @Default(ValidationStatus.withoutValidation) ValidationStatus status,
    @Default('') String parentTitle,
  }) = _SectionItem;
}
