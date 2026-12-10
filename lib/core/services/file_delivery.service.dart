import 'dart:typed_data';
import 'dart:ui';

enum FileShareOutcome {
  shared,
  dismissed,
  unavailable,
}

abstract interface class FileDeliveryService {
  Future<FileShareOutcome> shareBytes({
    required Uint8List bytes,
    required String fileName,
    String? mimeType,
    String? text,
    String? subject,
    Rect? sharePositionOrigin,
  });

  /// Returns the name returned by the save dialog  or null if the user canceled
  /// the operation
  Future<String?> saveBytes({
    required Uint8List bytes,
    required String fileName,
    String? dialogTitle,
    List<String>? allowedExtensions,
  });
}
