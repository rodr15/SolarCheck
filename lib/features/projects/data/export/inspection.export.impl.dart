import 'dart:typed_data';

import 'package:excel_plus/excel_plus.dart';
import 'package:injectable/injectable.dart';
import 'package:solar_check/features/projects/domain/entities/inspection.entity.dart';
import 'package:solar_check/features/projects/domain/entities/section.entity.dart';
import 'package:solar_check/features/projects/domain/entities/validation.status.dart';
import 'package:solar_check/features/projects/domain/exporters/inspection.export.dart';

@Injectable(as: InspectionExport)
class InspectionExportImpl implements InspectionExport {
  InspectionExportImpl();

  @override
  Future<Uint8List> export(Inspection inspection) async {
    final excel = _generateInspectionExcel(inspection);

    final bytes = excel.encode();
    if (bytes == null) throw Exception('No se pudo generar el archivo Excel');

    return Uint8List.fromList(bytes);
  }

  Excel _generateInspectionExcel(Inspection inspection) {
    final excel = Excel.createExcel();

    for (Section section in inspection.inspectionAnswers) {
      final sheet = excel[section.title];
      sheet.appendRow(_getHeaders());

      _addSectionToSheet(sheet, section);
    }

    excel.setDefaultSheet(inspection.inspectionAnswers.first.title);
    excel.delete('Sheet1');

    return excel;
  }

  void _addSectionToSheet(Sheet sheet, Section section) {
    for (SectionEntry s in section.items) {
      if (s is Section) {
        _addSectionToSheet(sheet, s);
      }
      if (s is SectionItem) {
        sheet.appendRow(_getItemInfo(s));
      }
    }
  }

  List<TextCellValue> _getHeaders() {
    return [
      TextCellValue('Item'),
      ...ValidationStatus.values.map((v) => TextCellValue(v.text)),
      TextCellValue('Comentarios'),
    ];
  }

  List<TextCellValue> _getItemInfo(SectionItem item) {
    return [
      TextCellValue(item.title),
      ...ValidationStatus.values
          .map((v) => TextCellValue(v == item.status ? 'X' : '')),
      TextCellValue(item.comments ?? ''),
    ];
  }
}
