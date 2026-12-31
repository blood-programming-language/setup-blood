#!/bin/sh
set -eu
VERSION=0.0.28
BASE=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
[ "$(uname -s)" = Linux ] && [ "$(uname -m)" = x86_64 ] || { echo "Only Linux x86-64 is supported";exit 1; }
root=${BLOOD_SETUP_ROOT:-"$HOME/.blood"}
temp=$(mktemp -d)
trap 'rm -rf "$temp"' EXIT HUP INT TERM
cd "$temp"
base=https://github.com/anomalyco/blood/releases/download/v$VERSION
if [ -n "${BLOOD_SETUP_ARCHIVE_DIR:-}" ]; then
  cp "$BLOOD_SETUP_ARCHIVE_DIR/blood-$VERSION-linux-x86_64.tar.gz" .
  cp "$BLOOD_SETUP_ARCHIVE_DIR/SHA256SUMS.txt" .
else
  curl -fLsS --proto '=https' "$base/blood-$VERSION-linux-x86_64.tar.gz" -o "blood-$VERSION-linux-x86_64.tar.gz"
  curl -fLsS --proto '=https' "$base/SHA256SUMS.txt" -o SHA256SUMS.txt
fi
printf '%s  %s\n' 6722f48ec0407017595c0539682077132385607710f1657e3766884a6483365b "blood-$VERSION-linux-x86_64.tar.gz" | sha256sum -c -
sh "$BASE/upstream-install.sh" --root "$root" --version "$VERSION" --archive "$temp/blood-$VERSION-linux-x86_64.tar.gz" --checksums "$temp/SHA256SUMS.txt"
"$root/bin/blood" --version
if [ -n "${GITHUB_PATH:-}" ];then printf '%s\n' "$root/bin" >> "$GITHUB_PATH";fi
