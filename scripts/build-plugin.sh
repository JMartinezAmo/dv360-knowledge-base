#!/usr/bin/env bash
# Reempaqueta el plugin dv360-pros desde plugins/dv360-pros/ a dist/dv360-pros.plugin
# Uso: ./scripts/build-plugin.sh
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$ROOT/plugins/dv360-pros"
OUT="$ROOT/dist/dv360-pros.plugin"
TMP="$(mktemp -d)"

# Limpiar basura de macOS antes de empaquetar
find "$SRC" -name '.DS_Store' -delete 2>/dev/null || true

mkdir -p "$ROOT/dist"
( cd "$SRC" && zip -r -q -X "$TMP/dv360-pros.plugin" . -x "*.DS_Store" )
mv "$TMP/dv360-pros.plugin" "$OUT"
rm -rf "$TMP"

echo "Built: $OUT"
unzip -l "$OUT" | tail -1
