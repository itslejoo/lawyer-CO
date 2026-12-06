# CLAUDE.md

Guía para Claude Code en este repositorio.

## Qué es
Skills y un agente (`agents/abogado-colombia.md`) de apoyo jurídico para Colombia, más plantillas de contratos y textos legales web. Derivado de Anthropic Legal (Apache 2.0): conservar `LICENSE` y `NOTICE`.

## Comandos
- Generar zips de skills: `bash scripts/build-skill-zips.sh` (no usar `| head`: falla por SIGPIPE).
- Armar el plugin: `bash scripts/build-plugin.sh [nombre]` (por defecto `lawyer-co`; crea `dist/<nombre>.plugin`).
- Instalar agente y skills: `./scripts/install.sh [--dry-run]`.
- Generar contrato personalizado: `python3 scripts/render-contrato.py mis-datos.json carpeta-salida/` (genera contrato y cuenta de cobro por separado).
- Revisar privacidad antes de publicar: `./scripts/check-privacy.sh`.

## Estructura
- `skills/<nombre>/SKILL.md` (10 skills, incluida `abogado-colombia`, versión skill del agente) · `agents/` (un solo agente) · `references/` (fichas verificadas, compartidas) · `templates/` (nivel-1, nivel-2, nivel-3-avanzado, web) · `docs/` · `scripts/`.

## Reglas del proyecto
1. Una afirmación legal = norma + artículo + enlace oficial + fecha de verificación; si es de fuente secundaria, márcalo.
2. **Cero datos personales en el repo** (ver `docs/PRIVACIDAD.md`). Correr `check-privacy.sh` antes de cada commit.
3. No es asesoría jurídica; siempre recomendar abogado/contador cuando suba el riesgo.
4. Español colombiano claro; sin restos de normativa de España/UE.

## Pruebas
- `build-skill-zips.sh` debe producir 10 zips.
- `build-plugin.sh` debe producir `dist/lawyer-co.plugin` y `claude plugin validate dist/lawyer-co` debe pasar.
- El nombre del agente (`name:`) va en minúsculas con guiones (`abogado-colombia`) y declara `tools:`; si no, claude.ai rechaza el plugin.
- Si cambias el agente, aplica el mismo cambio en `skills/abogado-colombia/SKILL.md`.
- `grep -rniE "RGPD|LOPDGDD|AEPD|BOE" skills references templates` no debe dar resultados.
- Plantillas: sin `__%` (se renderiza como negrita en Markdown); usar `[ ]%`.

## Convenciones
- Archivos terminan en salto de línea. Commits en español, descriptivos.
