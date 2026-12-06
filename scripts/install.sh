#!/usr/bin/env bash
# Instala el agente abogado-colombia y las skills en Claude Code.
# Uso: ./scripts/install.sh [--dry-run]
set -euo pipefail
cd "$(dirname "$0")/.."
DEST="${HOME}/.claude"; DRY=${1:-}
CON_PLANTILLAS="abogado-colombia revisar-contrato revisar-nda"
run(){ if [ "$DRY" = "--dry-run" ]; then echo "(simulado) $*"; else "$@"; fi; }
run mkdir -p "$DEST/agents" "$DEST/skills" "$DEST/abogado-colombia"
run cp agents/abogado-colombia.md "$DEST/agents/"
run cp -r references templates "$DEST/abogado-colombia/"
for d in skills/*/; do
  n=$(basename "$d")
  run mkdir -p "$DEST/skills/$n"
  run cp -r "$d". "$DEST/skills/$n/"
  run cp -r references "$DEST/skills/$n/"
  case " $CON_PLANTILLAS " in *" $n "*) run cp -r templates "$DEST/skills/$n/" ;; esac
done
echo "Listo. Reinicia Claude Code y escribe: usa el agente abogado-colombia."
