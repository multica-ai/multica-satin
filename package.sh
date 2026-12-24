#!/bin/sh
# Keep timestamps, metadata and file order stable across release builds.
set -eu
cd "$(dirname "$0")"
export TZ=UTC
stage=$(mktemp -d)
trap 'rm -f "$stage/manifest.json" "$stage/theme.css" "$stage/theme.zip"; rmdir "$stage"' EXIT
cp manifest.json theme.css "$stage/"
(
  cd "$stage"
  chmod 644 manifest.json theme.css
  touch -t 200001010000 manifest.json theme.css
  zip -Xq theme.zip manifest.json theme.css
)
mv "$stage/theme.zip" theme.zip
