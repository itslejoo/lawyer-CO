# Skills legales para Colombia 🇨🇴

Nueve *skills* para Claude que ayudan a **personas y pequeños negocios en Colombia** (freelancers, agencias, emprendedores) a entender y preparar documentos legales **sin inventar la ley**: cada afirmación sale de una ficha con norma, artículo y enlace oficial, con fecha de verificación.

> ⚠️ **No es asesoría jurídica.** Es una ayuda para entender, revisar y preparar documentos. Para riesgo alto, plazos corriendo o mucho dinero, consulta a un abogado con tarjeta profesional; para impuestos, a un contador público. Fuentes comprobadas el **05-12-2026**.

## Qué incluye
| Carpeta | Contenido |
|---|---|
| `skills/` | 9 skills: `revisar-contrato`, `revisar-nda`, `cumplimiento-normativo`, `revisar-proveedor`, `riesgo-legal`, `respuesta-legal`, `resumen-legal`, `antes-de-firmar`, `preparar-reunion` |
| `references/` | Fichas compartidas con la ley colombiana verificada (contratos y propiedad intelectual, datos personales, RUT, facturación y seguridad social). `laboral` y `arrendamientos` están **pendientes** |
| `templates/` | 11 plantillas: contrato de servicios, desarrollo de software, pauta digital, NDA, mantenimiento, cesión de derechos de autor, autorización de datos, política de datos, orden de trabajo, acta de entrega y cuenta de cobro |
| `docs/` | `RUT.md` (¿necesito RUT para contratar?) y guía para publicar y postular al programa de código abierto de Claude |
| `scripts/` | Empaqueta cada skill en un `.zip` listo para subir a Claude |

## Cómo usarlas
1. Ejecuta `bash scripts/build-skill-zips.sh`: crea `dist/<skill>.zip` con la skill **y** la carpeta `references/`.
2. En Claude (Ajustes → Capacidades → Skills) sube el zip de la skill que quieras. En Claude Code, copia la carpeta de la skill y `references/` a `.claude/skills/`.
3. Pide, por ejemplo: «revísame este contrato de prestación de servicios» o «prepárame un contrato de pauta digital con la plantilla 03».

## Qué cubre la ley verificada (resumen)
- Contrato de prestación de servicios vs. contrato de trabajo (CST arts. 22-24), cesión de derechos de autor por escrito (Ley 23 de 1982), firma electrónica (Ley 527 de 1999, Decreto 2364 de 2012), cláusula penal y arbitraje.
- Datos personales (Ley 1581 de 2012) y contacto comercial (Ley 2300 de 2023).
- RUT, facturación y seguridad social del independiente (DIAN, UGPP).

## Límites honestos
- Faltan fichas de **derecho laboral** y de **arrendamientos**; las skills lo dicen y no inventan.
- Cada ficha tiene una sección **Dudas** con lo que no se verificó: las skills no lo afirman.
- Las leyes cambian. Verifica en el Diario Oficial, Función Pública, SUIN-Juriscol o los normogramas.

## Licencia y origen
Apache 2.0 (ver `LICENSE` y `NOTICE`). Obra derivada del plugin «Legal» de Anthropic ([knowledge-work-plugins](https://github.com/anthropics/knowledge-work-plugins)), vía una adaptación a España/UE. **No es un producto de Anthropic ni está respaldado por Anthropic.**

## Contribuir
Lee `CONTRIBUTING.md`. Lo más útil: fichas de laboral y arrendamientos, y verificar o corregir las **Dudas**.


## Contratos por nivel y agentes
- `templates/nivel-1-empiezo-sin-rut/` · `nivel-2-con-rut/` · `nivel-3-avanzado/` (ver `docs/COMO-ELEGIR.md`).
- `agents/abogado-colombia.md`: un solo agente con test inicial (qué necesitas, quién eres, de qué se trata). Analiza, cuestiona, crea, edita y mejora documentos, y entrega textos legales web (`templates/web/`). Instalar: `./scripts/install.sh`.
