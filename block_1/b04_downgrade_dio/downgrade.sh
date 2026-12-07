#!/usr/bin/env bash
set -e
flutter pub downgrade dio
flutter pub get
grep -A8 "^  dio:" pubspec.lock
