#!/bin/bash
# Download scrcpy release binaries into src-tauri/resources/scrcpy
# Run this before building the app to bundle scrcpy for all platforms.
#
# Usage: ./scripts/prepare-scrcpy.sh [VERSION]
#   VERSION defaults to 4.0
#
# Supports: macOS Intel (x86_64), macOS Apple Silicon (aarch64), Windows (win64)

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$SCRIPT_DIR/.."
RESOURCES_DIR="$ROOT_DIR/src-tauri/resources/scrcpy"
VERSION="${1:-4.0}"
RELEASE_URL="https://github.com/Genymobile/scrcpy/releases/download/v${VERSION}"

echo "=== Preparing scrcpy v${VERSION} ==="
echo "Target directory: $RESOURCES_DIR"
echo ""

mkdir -p "$RESOURCES_DIR/macos-x86_64"
mkdir -p "$RESOURCES_DIR/macos-aarch64"
mkdir -p "$RESOURCES_DIR/windows"

TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT
curl -fsSL --retry 3 "$RELEASE_URL/SHA256SUMS.txt" -o "$TMP_DIR/SHA256SUMS.txt"
if command -v sha256sum >/dev/null; then
    checksum=(sha256sum)
else
    checksum=(shasum -a 256)
fi

download_and_extract() {
    local url="$1"
    local dest_dir="$2"
    local label="$3"

    local ext="${url##*.}"
    local tmp_file="$TMP_DIR/$(basename "$url")"

    echo "[$label] Downloading..."
    curl -fsSL --retry 3 "$url" -o "$tmp_file"
    local expected actual
    expected=$(awk -v file="$(basename "$tmp_file")" '
        $2 == file { print (NF == 2 ? tolower($1) : "invalid") }
    ' "$TMP_DIR/SHA256SUMS.txt")
    if [[ ! "$expected" =~ ^[0-9a-f]{64}$ ]]; then
        echo "[$label] Expected exactly one SHA-256 digest for $(basename "$tmp_file")" >&2
        return 1
    fi
    actual=$("${checksum[@]}" "$tmp_file" | awk '{print $1}')
    if [[ "$actual" != "$expected" ]]; then
        echo "[$label] SHA-256 mismatch for $(basename "$tmp_file")" >&2
        return 1
    fi

    echo "[$label] Extracting..."
    rm -rf "$dest_dir"/*

    case "$ext" in
        gz|tgz)
            tar -xzf "$tmp_file" -C "$dest_dir" --strip-components=1
            ;;
        zip)
            unzip -oq "$tmp_file" -d "$dest_dir"
            # scrcpy-win64 zip has a top-level folder; flatten if needed
            local inner_dir
            inner_dir=$(find "$dest_dir" -maxdepth 1 -mindepth 1 -type d | head -n1)
            if [[ -n "$inner_dir" && -f "$inner_dir/scrcpy.exe" ]]; then
                mv "$inner_dir"/* "$dest_dir/"
                rmdir "$inner_dir"
            fi
            ;;
        *)
            echo "Unknown archive format: $ext" >&2
            exit 1
            ;;
    esac

    echo "[$label] Done."
    echo ""
}

# macOS Intel (x86_64)
download_and_extract \
    "$RELEASE_URL/scrcpy-macos-x86_64-v${VERSION}.tar.gz" \
    "$RESOURCES_DIR/macos-x86_64" \
    "macOS Intel"

# macOS Apple Silicon (aarch64)
download_and_extract \
    "$RELEASE_URL/scrcpy-macos-aarch64-v${VERSION}.tar.gz" \
    "$RESOURCES_DIR/macos-aarch64" \
    "macOS Apple Silicon"

# Windows (win64)
download_and_extract \
    "$RELEASE_URL/scrcpy-win64-v${VERSION}.zip" \
    "$RESOURCES_DIR/windows" \
    "Windows"

echo "=== All platforms ready ==="
echo ""
echo "Contents:"
find "$RESOURCES_DIR" -type f | sort | while read -r f; do
    size=$(du -h "$f" | cut -f1)
    echo "  $size  ${f#$RESOURCES_DIR/}"
done
