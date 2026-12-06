# Publicar el repositorio y postular al programa de código abierto de Claude

*Información verificada el 05-12-2026 en claude.com y anthropic.com; los términos cambian: lee la página antes de postular.*

## 1. Publicar en GitHub
```bash
cd skills-legales-colombia
git remote add origin https://github.com/<tu-usuario>/skills-legales-colombia.git
git push -u origin main
```
Crea antes el repo vacío en https://github.com/new (público, sin README). Si prefieres la CLI: `gh auth login` y `gh repo create skills-legales-colombia --public --source . --push`.
**Nunca pegues un token de GitHub en un chat.**

Después: añade descripción y *topics* (`claude`, `claude-code`, `skills`, `colombia`, `legal-tech`, `spanish`), activa *Issues* y publica un *Release* con los `.zip` de `dist/` (`bash scripts/build-skill-zips.sh`).

## 2. ¿Existe un «programa Claude Code Max Developer»?
No encontré un programa con ese nombre. Lo más parecido es **Claude for Open Source**: ofrece **6 meses gratis de Claude Max 20x** a mantenedores y contribuidores de código abierto, con un máximo de 10.000 beneficiarios. **Anthropic decide a su discreción** y cumplir un criterio **no garantiza** la aprobación. Información: https://claude.com/open-source-max y términos en https://www.anthropic.com/claude-for-oss-terms. La solicitud se hace en https://claude.com/contact-sales/claude-for-oss.

## 3. Rutas de elegibilidad (según la página al 05-12-2026; basta con una)
1. Mantenedor con **500+ repos dependientes**, **100+ paquetes dependientes** o **200.000+ descargas mensuales** combinadas.
2. **Core contributor** en proyectos de fundaciones o de lenguajes reconocidos.
3. **100+ pull requests aceptados** en repos que no son tuyos, en los últimos 12 meses.
4. Un repo tuyo con **20+ colaboradores externos** con PR aceptados en 12 meses.
5. Repo con **puntaje de criticidad OpenSSF ≥ 0.4**.
La página no lista una ruta por estrellas y dice que puedes postular igual y **describir lo que mantienes y por qué el ecosistema depende de ello**.

## 4. Qué hacer con honestidad
- Un repo nuevo **probablemente no cumple todavía** ninguna ruta automática. No prometas ni infles métricas.
- Lo que sí construye una candidatura real: mantenerlo activo (commits, releases), aceptar contribuciones (laboral, arrendamientos, verificación de «Dudas»), documentar casos de uso y usuarios reales, y contribuir PRs a proyectos de la comunidad de skills de Claude.
- Si postulas, sé específico: qué problema resuelve (acceso a información legal verificada en español para Colombia), quién lo usa, enlaces al repo, releases e issues.
