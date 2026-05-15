#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DIST="$ROOT/dist"
SRC="$ROOT/src/lambda"

rm -rf "$DIST" && mkdir -p "$DIST/package"
pip install -r "$SRC/requirements.txt" -t "$DIST/package" -q
cp "$SRC/handler.py" "$DIST/package/"
(cd "$DIST/package" && zip -r "$DIST/lambda.zip" . -q)
echo "Lambda package: $DIST/lambda.zip"
