#!/usr/bin/env bash
# Empaqueta cada skill con la carpeta compartida references/ para subirla a Claude.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT/dist"
rm -rf "$OUT"; mkdir -p "$OUT"
for dir in "$ROOT"/skills/*/; do
  name="$(basename "$dir")"
  tmp="$(mktemp -d)"
  mkdir -p "$tmp/$name"
  cp "$dir/SKILL.md" "$tmp/$name/SKILL.md"
  cp -r "$ROOT/references" "$tmp/$name/references"
  cp "$ROOT/LICENSE" "$ROOT/NOTICE" "$tmp/$name/"
  (cd "$tmp" && zip -rq "$OUT/$name.zip" "$name")
  rm -rf "$tmp"
  echo "dist/$name.zip"
done
