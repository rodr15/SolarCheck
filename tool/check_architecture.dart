import 'dart:io';

void main() {
  final featuresDir = Directory('lib/features');
  if (!featuresDir.existsSync()) {
    stdout.writeln('No se encontró lib/features. Nada que validar.');
    exit(0);
  }

  final violations = <String>[];

  for (final featureEntity in featuresDir.listSync()) {
    if (featureEntity is! Directory) continue;
    final featureName = _basename(featureEntity.path);

    final uiDir = Directory('${featureEntity.path}/ui');
    if (uiDir.existsSync()) {
      _scanDirectory(
        dir: uiDir,
        featureName: featureName,
        layer: 'ui',
        forbiddenSubstrings: ['/data/'],
        violations: violations,
      );
    }

    final domainDir = Directory('${featureEntity.path}/domain');
    if (domainDir.existsSync()) {
      _scanDirectory(
        dir: domainDir,
        featureName: featureName,
        layer: 'domain',
        forbiddenSubstrings: ['/data/', '/ui/', 'package:flutter/'],
        violations: violations,
      );
    }
  }

  if (violations.isNotEmpty) {
    stderr.writeln('Violaciones de arquitectura detectadas:');
    for (final v in violations) {
      stderr.writeln('  - $v');
    }
    exit(1);
  }

  stdout.writeln('Arquitectura válida (Data -> Domain -> UI).');
}

void _scanDirectory({
  required Directory dir,
  required String featureName,
  required String layer,
  required List<String> forbiddenSubstrings,
  required List<String> violations,
}) {
  for (final entity in dir.listSync(recursive: true)) {
    if (entity is! File || !entity.path.endsWith('.dart')) continue;
    // Ignorar archivos generados por build_runner
    if (entity.path.endsWith('.g.dart') ||
        entity.path.endsWith('.freezed.dart') ||
        entity.path.endsWith('.gr.dart')) {
      continue;
    }

    final normalizedPath = entity.path.replaceAll('\\', '/');
    final lines = entity.readAsLinesSync();

    for (var i = 0; i < lines.length; i++) {
      final line = lines[i].trim();
      if (!line.startsWith('import ')) continue;

      for (final forbidden in forbiddenSubstrings) {
        if (line.contains(forbidden)) {
          violations.add(
            '[$featureName/$layer] $normalizedPath:${i + 1} importa "$forbidden" -> $line',
          );
        }
      }
    }
  }
}

String _basename(String path) {
  final parts = path.replaceAll('\\', '/').split('/');
  return parts.isNotEmpty ? parts.last : path;
}
