#!/bin/bash
set -euo pipefail

# Usage: bash scripts/check-xcode-versions.sh
# Fails if an Xcode in config/xcode-versions.json is not installed on this
# machine, or if its app reports a different version than the config says.

FAILED=0
while IFS=$'\t' read -r VERSION APP; do
  XCODE_PATH="/Applications/${APP}.app"
  if [ ! -d "$XCODE_PATH" ]; then
    echo "FAIL: Xcode ${VERSION}: ${XCODE_PATH} not found"
    FAILED=1
    continue
  fi
  ACTUAL=$(DEVELOPER_DIR="${XCODE_PATH}/Contents/Developer" xcodebuild -version | head -1)
  if [ "$ACTUAL" != "Xcode ${VERSION}" ]; then
    echo "FAIL: Xcode ${VERSION}: ${XCODE_PATH} is ${ACTUAL}"
    FAILED=1
    continue
  fi
  echo "OK: Xcode ${VERSION}: ${XCODE_PATH}"
done < <(jq -r '.versions[] | [.version, .app] | @tsv' config/xcode-versions.json)

if [ "$FAILED" -ne 0 ]; then
  echo "Installed Xcode apps:"
  for app in /Applications/Xcode*.app; do
    echo "  ${app}: $(DEVELOPER_DIR="${app}/Contents/Developer" xcodebuild -version | head -1)"
  done
  exit 1
fi
