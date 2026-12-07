#!/usr/bin/env bash
set -e
dart pub cache clean --force
flutter pub get
echo "Кэш очищен, зависимости восстановлены"
