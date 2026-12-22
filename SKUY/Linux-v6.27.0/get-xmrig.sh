#!/usr/bin/env bash
# Download the official XMRig 6.27.0 static Linux x86_64 release.
set -euo pipefail

VERSION="6.27.0"
ARCHIVE="xmrig-${VERSION}-linux-static-x64.tar.gz"
URL="https://github.com/xmrig/xmrig/releases/download/v${VERSION}/${ARCHIVE}"
DEST="${1:-$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/xmrig}"

case "$(uname -m)" in
  x86_64|amd64) ;;
  *) echo "This release is for Linux x86_64; detected: $(uname -m)" >&2; exit 1 ;;
esac

for cmd in tar; do
  command -v "$cmd" >/dev/null 2>&1 || { echo "Missing required command: $cmd" >&2; exit 1; }
done

DOWNLOADER=""
if command -v curl >/dev/null 2>&1; then
  DOWNLOADER="curl"
elif command -v wget >/dev/null 2>&1; then
  DOWNLOADER="wget"
else
  echo "Install curl or wget first." >&2
  exit 1
fi

TMP_DIR="$(mktemp -d)"
cleanup() { rm -rf "$TMP_DIR"; }
trap cleanup EXIT

printf 'Downloading official XMRig %s static Linux x64 release...\n' "$VERSION"
if [[ "$DOWNLOADER" == "curl" ]]; then
  curl --fail --location --retry 3 --output "$TMP_DIR/$ARCHIVE" "$URL"
else
  wget --tries=3 --output-document="$TMP_DIR/$ARCHIVE" "$URL"
fi

tar -xzf "$TMP_DIR/$ARCHIVE" -C "$TMP_DIR"
SOURCE="$(find "$TMP_DIR" -type f -name xmrig -perm /111 -print -quit)"
if [[ -z "$SOURCE" ]]; then
  echo "Archive downloaded, but executable 'xmrig' was not found." >&2
  exit 1
fi

install -D -m 0755 "$SOURCE" "$DEST"
printf 'Installed XMRig to: %s\n' "$DEST"
"$DEST" --version
