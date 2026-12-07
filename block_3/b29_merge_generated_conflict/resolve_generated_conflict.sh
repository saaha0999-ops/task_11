#!/usr/bin/env bash
set -e
for file in $(git diff --name-only --diff-filter=U | grep -E '\.(g|freezed|gr)\.dart$'); do
git rm -f --cached "$file" 2>/dev/null || true
rm -f "$file"
echo "Удалён конфликтный файл $file"
done
dart run build_runner build --delete-conflicting-outputs
git add -A
echo "Файлы сгенерированы заново, конфликт устранён"
