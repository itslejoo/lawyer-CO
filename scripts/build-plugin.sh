#!/usr/bin/env bash
# Arma un plugin de Claude con las skills, el agente, las fichas y las plantillas.
# Uso: bash scripts/build-plugin.sh [nombre-del-plugin]   (por defecto: lawyer-co)
# Resultado: dist/<nombre>.plugin, listo para Customize > Plugins > Add > Upload plugin
# en claude.ai, o para instalar en Claude Code.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
NAME="${1:-lawyer-co}"
VERSION="$(cat "$ROOT/VERSION" 2>/dev/null || echo 1.0.0)"
CON_PLANTILLAS="abogado-colombia revisar-contrato revisar-nda"
OUT="$ROOT/dist"; BUILD="$OUT/$NAME"
rm -rf "$BUILD" "$OUT/$NAME.plugin"; mkdir -p "$BUILD/.claude-plugin" "$BUILD/skills" "$BUILD/agents"
cat > "$BUILD/.claude-plugin/plugin.json" <<EOF
{
  "name": "$NAME",
  "version": "$VERSION",
  "description": "Skills legales para Colombia y el agente abogado-colombia: revisar contratos y NDA, cumplimiento de datos personales, riesgo legal, escritos, plantillas de contratos por nivel y textos legales web. No es asesoría jurídica.",
  "author": {"name": "itslejoo"},
  "homepage": "https://github.com/itslejoo/lawyer-CO",
  "repository": "https://github.com/itslejoo/lawyer-CO",
  "license": "Apache-2.0"
}
EOF
for dir in "$ROOT"/skills/*/; do
  n="$(basename "$dir")"
  mkdir -p "$BUILD/skills/$n"
  cp "$dir/SKILL.md" "$BUILD/skills/$n/"
  cp -r "$ROOT/references" "$BUILD/skills/$n/references"
  case " $CON_PLANTILLAS " in *" $n "*) cp -r "$ROOT/templates" "$BUILD/skills/$n/templates" ;; esac
done
cp "$ROOT"/agents/*.md "$BUILD/agents/"
cp "$ROOT/LICENSE" "$ROOT/NOTICE" "$ROOT/README.md" "$BUILD/"
(cd "$BUILD" && zip -rq "$OUT/$NAME.plugin" . -x "*.DS_Store")
echo "dist/$NAME.plugin"
