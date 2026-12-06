#!/usr/bin/env bash
# Revisa que el repo NO contenga datos personales (cédulas, cuentas, teléfonos, correos, llaves).
# Uso: ./scripts/check-privacy.sh  (sale con error si encuentra algo)
cd "$(dirname "$0")/.."
FILES=$(git ls-files 2>/dev/null || find . -type f -not -path './.git/*' -not -path './dist/*')
bad=0
chk(){ if grep -nIE "$2" $FILES /dev/null | grep -vE 'check-privacy.sh|mis-datos.ejemplo|https?://'; then echo "⚠️  Posible dato personal ($1)"; bad=1; fi; }
chk "número largo (cédula, cuenta o teléfono)" '(^|[^0-9.,$])[0-9]{8,}([^0-9]|$)'
chk "correo electrónico" '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[a-z]{2,}'
chk "llave Bre-B / usuario" '@ARQ|Bre-?B *@'
[ $bad = 0 ] && echo "✅ Sin datos personales detectados" || { echo "Quita esos datos antes de publicar."; exit 1; }
