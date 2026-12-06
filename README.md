# Skills legales para Colombia 🇨🇴

Diez *skills* y un agente para Claude que ayudan a **personas y pequeños negocios en Colombia** (freelancers, agencias, emprendedores) a entender y preparar documentos legales **sin inventar la ley**: cada afirmación sale de una ficha con norma, artículo y enlace oficial, con fecha de verificación.

> ⚠️ **No es asesoría jurídica.** Es una ayuda para entender, revisar y preparar documentos. Para riesgo alto, plazos corriendo o mucho dinero, consulta a un abogado con tarjeta profesional; para impuestos, a un contador público. Fuentes comprobadas el **05-12-2026**.

## Qué incluye
| Carpeta | Contenido |
|---|---|
| `skills/` | 10 skills: `abogado-colombia` (el agente en formato skill, para usarlo también en el chat), `revisar-contrato`, `revisar-nda`, `cumplimiento-normativo`, `revisar-proveedor`, `riesgo-legal`, `respuesta-legal`, `resumen-legal`, `antes-de-firmar`, `preparar-reunion` |
| `references/` | Fichas compartidas con la ley colombiana verificada (contratos y propiedad intelectual, datos personales, RUT, facturación y seguridad social). `laboral` y `arrendamientos` están **pendientes** |
| `templates/` | 11 plantillas: contrato de servicios, desarrollo de software, pauta digital, NDA, mantenimiento, cesión de derechos de autor, autorización de datos, política de datos, orden de trabajo, acta de entrega y cuenta de cobro |
| `docs/` | `RUT.md` (¿necesito RUT para contratar?) y guía para publicar y postular al programa de código abierto de Claude |
| `scripts/` | Arma el plugin (`build-plugin.sh`), empaqueta cada skill en un `.zip` (`build-skill-zips.sh`) e instala en Claude Code (`install.sh`) |

## Cómo usarlas
**Opción recomendada: como plugin (todo junto: 10 skills, agente, fichas y plantillas)**
1. Ejecuta `bash scripts/build-plugin.sh`: crea `dist/lawyer-co.plugin`.
2. En claude.ai ve a **Customize → Plugins → Add → Upload plugin** y súbelo. Queda en tu cuenta y también se sincroniza con Claude Code y Cowork.

**Opción 2: skills sueltas**
1. Ejecuta `bash scripts/build-skill-zips.sh`: crea `dist/<skill>.zip` con la skill, la carpeta `references/` y, si la usa, `templates/`.
2. En claude.ai ve a **Customize → Skills → + → Create skill → Upload a skill** y sube el zip de la skill que quieras.

**Opción 3: Claude Code en tu computador**
Ejecuta `./scripts/install.sh` (o `--dry-run` para ver qué hará). Reinicia Claude Code y escribe: «usa el agente abogado-colombia».

Luego pide, por ejemplo: «revísame este contrato de prestación de servicios» o «prepárame un contrato de pauta digital con la plantilla 03».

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
- `agents/abogado-colombia.md` (y su versión skill `skills/abogado-colombia/`): un solo agente con test inicial (qué necesitas, quién eres, de qué se trata). Analiza, cuestiona, crea, edita y mejora documentos, y entrega textos legales web (`templates/web/`). Instalar: como plugin o con `./scripts/install.sh`. El agente funciona en Claude Code y Cowork; en el chat de claude.ai usa la skill `abogado-colombia`.
