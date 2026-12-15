#!/usr/bin/env bash
set -euo pipefail

UPSTREAM_TAG="v0.24.2"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
OUTPUT_DIR="${1:-$SCRIPT_DIR/dist/zorin}"
mkdir -p "$OUTPUT_DIR"
OUTPUT_DIR="$(cd -- "$OUTPUT_DIR" && pwd)"
BUILD_DIR="$(mktemp -d)"
trap 'rm -rf -- "$BUILD_DIR"' EXIT

for command in git node pnpm cargo; do
  if ! command -v "$command" >/dev/null 2>&1; then
    printf 'Missing build tool: %s\n' "$command" >&2
    exit 1
  fi
done

git clone --depth 1 --branch "$UPSTREAM_TAG" https://github.com/modrinth/code.git "$BUILD_DIR/code"
cd "$BUILD_DIR/code"
git apply --check --binary "$SCRIPT_DIR/GX-Launcher.patch"
git apply --binary "$SCRIPT_DIR/GX-Launcher.patch"
cp packages/app-lib/.env.prod packages/app-lib/.env
pnpm install --frozen-lockfile
pnpm --filter=@modrinth/app run tauri build --config tauri-zorin.conf.json -- --profile release-with-thin-lto

shopt -s nullglob
bundles=(target/release-with-thin-lto/bundle/deb/*.deb target/release-with-thin-lto/bundle/appimage/*.AppImage)
if (( ${#bundles[@]} == 0 )); then
  printf 'No Linux packages were produced.\n' >&2
  exit 1
fi
cp -- "${bundles[@]}" "$OUTPUT_DIR/"
printf 'Linux packages saved to %s\n' "$OUTPUT_DIR"
