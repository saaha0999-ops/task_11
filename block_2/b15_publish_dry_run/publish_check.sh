#!/usr/bin/env bash
set -e
dart pub publish --dry-run
echo "Пакет готов к публикации, если предупреждений и ошибок нет"
