#!/bin/zsh
# Release build for Google Play: an App Bundle (Play ships each device only
# its own ABI and screen density) with Dart obfuscation and the debug info
# split out, which takes ~2.7 MB off the Dart code per ABI.
#
# The split debug info is what turns obfuscated stack traces back into
# readable ones: it is uploaded to Crashlytics below and kept under
# build/symbols/<version> (keep a copy of every released version).
set -euo pipefail
cd "$(dirname "$0")/.."

VERSION=$(grep '^version:' pubspec.yaml | awk '{print $2}')
SYMBOLS="build/symbols/$VERSION"
FIREBASE_APP_ID="1:938432914891:android:f0cad9fbdb20c30fee024e"

flutter build appbundle --release \
  --obfuscate \
  --split-debug-info="$SYMBOLS"

if command -v firebase >/dev/null; then
  firebase crashlytics:symbols:upload --app="$FIREBASE_APP_ID" "$SYMBOLS"
else
  echo "firebase CLI not found: upload $SYMBOLS to Crashlytics by hand:"
  echo "  firebase crashlytics:symbols:upload --app=$FIREBASE_APP_ID $SYMBOLS"
fi

echo "Bundle: build/app/outputs/bundle/release/app-release.aab"
