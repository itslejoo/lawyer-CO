#!/usr/bin/env bash
# Instala el agente "Abogado Colombia" y las skills en Claude Code.
# Uso: ./scripts/install.sh [--dry-run]
set -euo pipefail
cd "$(dirname "$0")/.."
DEST="${HOME}/.claude"; DRY=${1:-}
run(){ if [ "$DRY" = "--dry-run" ]; then echo "(simulado) $*"; else "$@"; fi; }
run mkdir -p "$DEST/agents" "$DEST/skills" "$DEST/abogado-colombia"
run cp agents/abogado-colombia.md "$DEST/agents/"
run cp -r references templates "$DEST/abogado-colombia/"
for d in skills/*/; do n=$(basename "$d"); run mkdir -p "$DEST/skills/$n"; run cp -r "$d". "$DEST/skills/$n/"; run cp -r references "$DEST/skills/$n/"; done
echo "Listo. Reinicia Claude Code y escribe: usa el agente Abogado Colombia."
