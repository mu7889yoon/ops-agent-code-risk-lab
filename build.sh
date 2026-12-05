#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "$0")" && pwd)"
PACKAGE_DIR="$ROOT_DIR/build/package"

rm -rf "$PACKAGE_DIR"
mkdir -p "$PACKAGE_DIR"
python3 -m pip install \
  --disable-pip-version-check \
  --target "$PACKAGE_DIR" \
  -r "$ROOT_DIR/requirements.txt"
cp "$ROOT_DIR/src/handler.py" "$PACKAGE_DIR/handler.py"

printf 'Lambda package prepared at %s\n' "$PACKAGE_DIR"
