import 'dart:typed_data';
import 'dart:ui';

import 'package:file_picker/file_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:share_plus/share_plus.dart';
import 'package:solar_check/core/services/file_delivery.service.dart';

@Injectable(as: FileDeliveryService)
class FileDeliveryServiceImpl implements FileDeliveryService {
  static const _xlsxMimeType =
      'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

  @override
  Future<FileShareOutcome> shareBytes({
    required Uint8List bytes,
    required String fileName,
    String? mimeType,
    String? text,
    String? subject,
    Rect? sharePositionOrigin,
  }) async {
    final result = await SharePlus.instance.share(
      ShareParams(
        files: [
          XFile.fromData(
            bytes,
            mimeType: mimeType ?? _xlsxMimeType,
          ),
        ],
        fileNameOverrides: [fileName],
        text: text,
        subject: subject,
        sharePositionOrigin: sharePositionOrigin,
      ),
    );

    return switch (result.status) {
      ShareResultStatus.success => FileShareOutcome.shared,
      ShareResultStatus.dismissed => FileShareOutcome.dismissed,
      ShareResultStatus.unavailable => FileShareOutcome.unavailable,
    };
  }

  @override
  Future<String?> saveBytes({
    required Uint8List bytes,
    required String fileName,
    String? dialogTitle,
    List<String>? allowedExtensions,
  }) async {
    final Uri? savedUri = await FilePicker.saveFile(
      dialogTitle: dialogTitle,
      fileName: fileName,
      bytes: bytes,
    );

    if (savedUri == null) return null;
    return savedUri.path.isNotEmpty ? savedUri.path : savedUri.toString();
  }
}
