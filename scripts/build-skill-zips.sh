#!/usr/bin/env bash
# Empaqueta cada skill con la carpeta compartida references/ (y templates/ si la usa) para subirla a Claude.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT/dist"
# Skills que usan las plantillas de templates/
CON_PLANTILLAS="abogado-colombia revisar-contrato revisar-nda"
rm -rf "$OUT"; mkdir -p "$OUT"
for dir in "$ROOT"/skills/*/; do
  name="$(basename "$dir")"
  tmp="$(mktemp -d)"
  mkdir -p "$tmp/$name"
  cp "$dir/SKILL.md" "$tmp/$name/SKILL.md"
  cp -r "$ROOT/references" "$tmp/$name/references"
  case " $CON_PLANTILLAS " in *" $name "*) cp -r "$ROOT/templates" "$tmp/$name/templates" ;; esac
  cp "$ROOT/LICENSE" "$ROOT/NOTICE" "$tmp/$name/"
  (cd "$tmp" && zip -rq "$OUT/$name.zip" "$name")
  rm -rf "$tmp"
  echo "dist/$name.zip"
done
