#!/usr/bin/env bash
set -euo pipefail

if command -v fvm >/dev/null 2>&1; then
  DART="fvm dart"
  FLUTTER="fvm flutter"
else
  DART="dart"
  FLUTTER="flutter"
fi

# 1. Clean the cache
$DART run build_runner clean

# 2. Remove the generated files by build_runner / slang / flutter_gen
find lib test -type f \( \
  -name "*.g.dart" -o \
  -name "*.freezed.dart" -o \
  -name "*.config.dart" -o \
  -name "strings*.g.dart" -o \
  -name "*.i18n.g.dart" \
\) -delete

# When flutter_gen is used
rm -rf lib/gen

# 3. Generate files from scratch
$DART run build_runner build --delete-conflicting-outputs

# 4. Format all the code unless skipped in CI
if [ "${SKIP_FORMAT:-false}" != "true" ]; then
  $DART format lib test
fi