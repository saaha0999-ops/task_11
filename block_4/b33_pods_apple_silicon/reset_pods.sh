#!/usr/bin/env bash
set -e
flutter clean
flutter pub get
cd ios
rm -rf Pods Podfile.lock .symlinks
pod cache clean --all
arch -x86_64 pod install --repo-update
cd ..
echo "Pods пересозданы"
