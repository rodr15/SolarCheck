#!/usr/bin/env bash
set -e

# 1. Clean the cache
fvm dart run build_runner clean

# 2. Remove the generated files by build_runner/ slang / flutter_gen
find lib test -type f \( \
  -name "*.g.dart" -o \
  -name "*.freezed.dart" -o \
  -name "*.config.dart" -o \
  -name "strings*.g.dart" -o \
  -name "*.i18n.g.dart" \
\) -delete

# When flutter_gen is used
rm -rf lib/gen

# Generate files from 0
fvm dart run build_runner build --delete-conflicting-outputs

# 4. Format all the code
fvm dart format lib test