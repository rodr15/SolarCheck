#!/usr/bin/env bash
set -e

# 1. Limpiar caché de build_runner
fvm dart run build_runner clean

# 2. Borrar archivos generados por build_runner / slang / flutter_gen
find lib test -type f \( \
  -name "*.g.dart" -o \
  -name "*.freezed.dart" -o \
  -name "*.config.dart" -o \
  -name "strings*.g.dart" -o \
  -name "*.i18n.g.dart" \
\) -delete

# Si usas flutter_gen y genera carpeta de salida en lib/gen (ajusta si usas otra ruta)
rm -rf lib/gen

# 3. Regenerar todo desde cero
fvm dart run build_runner build --delete-conflicting-outputs

# 4. Formatear código generado y de trabajo
fvm dart format lib test