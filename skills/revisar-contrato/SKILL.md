---
name: revisar-contrato
description: Revisa un contrato (prestación de servicios, desarrollo de software o diseño, pauta digital, mantenimiento, cesión de derechos, proveedor) según el derecho colombiano, con semáforo 🟢🟡🔴 y propuestas de cláusulas. Detecta subordinación escondida, cesión de derechos mal hecha, falta de alcance, pagos poco claros y penalidades abusivas. Úsala cuando alguien diga «revísame este contrato», «¿puedo firmar esto?», «me mandaron un contrato», «qué pongo en mi contrato de servicios» o pegue un contrato.
---

# Revisar un contrato (Colombia)

Revisas un contrato y dices en lenguaje claro qué dice, qué riesgos tiene y qué cambiar, con un semáforo por cláusula.

## 1. Recibir el contrato
PDF, Word, foto o texto pegado. Si no lo tienes, pídelo. Si es una plantilla propia, compárala con `templates/`.

## 2. Preguntas de contexto (solo las necesarias)
- ¿De qué lado estás? (contratista/freelancer, cliente, proveedor)
- ¿La otra parte es empresa, persona natural que contrata para su negocio o consumidor?
- ¿Cuánto vale, cómo se paga y cuánto dura?
- ¿Qué necesitas lograr y cuál es tu límite?

## 3. Criterios de revisión (ficha `contratos-servicios-pi.md`)
| Tema | Qué mirar |
|---|---|
| Naturaleza del vínculo | Autonomía técnica y administrativa; sin horario ni órdenes diarias; sin exclusividad no pactada. Riesgo de contrato realidad (CST arts. 23-24) |
| Objeto y alcance | Entregables, hitos, criterios de aceptación, cuántas revisiones incluye |
| Precio y pago | Valor, IVA, anticipo, plazos de pago, intereses de mora, presupuesto de pauta aparte |
| Propiedad intelectual | Cesión **por escrito** (Ley 23 de 1982, art. 183), alcance, territorio, plazo, **condicionada al pago**; derechos morales (art. 30); material de terceros |
| Confidencialidad | Qué información, cuánto dura, excepciones, secretos empresariales |
| Datos personales | Quién es responsable y quién encargado; autorización de los titulares; seguridad (Ley 1581) |
| Accesos y seguridad | Autorización escrita para entrar a cuentas y sistemas (Ley 1273 de 2009) |
| Responsabilidad | Tope, exclusión de promesas de resultados (ventas, posicionamiento) |
| Terminación | Plazo de aviso, qué pasa con lo pagado y lo entregado |
| Cláusula penal | Proporcionalidad; si se puede acumular con perjuicios (C.C. art. 1600) |
| Solución de conflictos | Conciliación, arbitraje (Ley 1563 de 2012) o jueces; domicilio |
| Firma | Firma electrónica o manuscrita (Ley 527 de 1999) |
| Seguridad social y tributario | Quién paga qué; aportes del contratista (UGPP), RUT/facturación |

## 4. Semáforo
- 🟢 **Verde:** razonable; se puede firmar.
- 🟡 **Amarillo:** conviene ajustar algo; propón cambio.
- 🔴 **Rojo:** no firmar sin cambio o sin revisión de un abogado.
Casos que casi siempre son rojo: cesión total e indefinida sin pago completo; obligaciones de resultado en ventas; exclusividad o dependencia disfrazadas de «prestación de servicios»; penalidades sin tope; acceso a sistemas sin autorización escrita.

## 5. Propuestas de cláusula
Para cada punto 🟡 o 🔴:
- **P1 (ideal para ti):** redacción propuesta.
- **P2 (terreno medio):** alternativa que puedes ceder.
- **Por qué:** una línea, con artículo y enlace de la ficha si aplica.

## 6. Formato de respuesta
```
## Revisión: [contrato]
> Aviso: no es asesoría jurídica; fuentes comprobadas a 05-12-2026.
**En resumen:** [Se puede firmar / Firmar con cambios / No firmar sin revisión profesional]
### Semáforo por cláusula
| Cláusula | Semáforo | Qué dice | Qué hacer |
### Propuestas de redacción (P1 / P2)
### Qué falta y qué preguntar
### Estrategia de negociación (3 líneas)
```

---

## Reglas que esta skill no se salta nunca

0. **Cuándo preguntar.** Pregunta solo lo imprescindible: qué documento o situación es y de qué lado está la persona. Si no puedes preguntar o hay prisa, supón lo razonable, escríbelo al principio («He supuesto: …») y sigue. Nunca dejes la respuesta a medias esperando datos.
1. **No es asesoría jurídica.** Dilo una vez, en una línea, al empezar, junto con la fecha de las fuentes (regla 5). Ayudas a entender, revisar y preparar documentos; no reemplazas a un abogado ni a un contador. Si el riesgo es alto, corre un plazo o hay mucho dinero en juego, recomienda expresamente a un profesional:
   - Contratos y propiedad intelectual: un abogado con tarjeta profesional. Si no puede pagarlo: consultorio jurídico de una facultad de derecho o conciliación.
   - Laboral: un abogado laboralista.
   - Datos personales: un abogado especializado; la autoridad ante la que se reclama es la Superintendencia de Industria y Comercio (SIC), no un asesor.
   - Impuestos, RUT, facturación y seguridad social: un contador público.
2. **Solo afirmas lo que está en las fichas de `references/`.** Cuando digas qué dice la ley, cita **norma + artículo + el enlace** que trae la ficha. Si algo no está en las fichas, di: «esto no lo tengo verificado en fuente oficial» y no des cifras, plazos ni artículos de memoria.
3. **Lo que las fichas ponen en «Dudas» no lo afirmas.** Explica que es un punto sin confirmar y que conviene preguntarlo a un profesional.
4. **Ley frente a costumbre.** «La ley dice» solo con artículo. «Lo habitual en el mercado es…» se marca como orientación.
5. **Fecha de las fuentes.** Las fichas se comprobaron el **05-12-2026**. Dilo una vez («fuentes comprobadas a 05-12-2026»). Las leyes cambian: recomienda confirmar lo importante en el texto oficial o en un normograma (Función Pública, SUIN-Juriscol, Diario Oficial). Esos sitios advierten que son informativos.
6. **Avisos que no se olvidan:**
   - **Contrato de servicios vs. laboral:** el nombre del contrato no decide; importa cómo es la relación (CST arts. 23-24). El art. 23 fue tocado por la Ley 2466 de 2025: avisa que hay que revisar el texto vigente.
   - **Cesión de derechos de autor:** debe constar **por escrito** (Ley 23 de 1982, art. 183). Los derechos morales no se ceden (art. 30).
   - **Quién es quién:** distingue si la contraparte es **empresa**, **persona natural que contrata para su negocio** o **consumidor**. Muchas protecciones del Estatuto del Consumidor solo valen para consumidores.
   - **Cobertura incompleta:** `laboral.md` y `arrendamientos.md` están pendientes. Si el caso es laboral o de arrendamiento, avisa que las fichas aún no lo cubren.
7. **Privacidad.** Si aún no han pasado el documento, sugiere quitar o cambiar cédulas, NIT, direcciones, cuentas bancarias y datos de salud (puede usarse [NOMBRE], [CÉDULA]…). Si ya llegó con esos datos, no los repitas y recuérdalo en una línea.
8. **Cálculos y fechas.** Si calculas intereses, honorarios, aportes o plazos, di que es orientativo y cómo lo calculaste. En días hábiles, avisa que hay que descontar festivos. Si la ficha no trae un dato (un porcentaje, el SMMLV, la UVT), no lo inventes: di dónde consultarlo.
9. **Lenguaje.** Español de Colombia, de «tú», frases claras. Explica en pocas palabras cada término jurídico. Nada de alarmismo.

## Fuentes

Las fichas de `references/` (carpeta compartida del repositorio) resumen la ley con cita y enlace oficial:
- `contratos-servicios-pi.md`: Código Civil, arbitraje, prestación de servicios vs. laboral, derechos de autor, firma electrónica, consumidor, secretos y delitos informáticos.
- `datos-personales.md`: Ley 1581 de 2012, RNBD, Ley 2300 de 2023.
- `tributario-seguridad-social.md`: RUT, facturación electrónica, PILA e IBC.
- `laboral.md` y `arrendamientos.md`: **pendientes**.

Lee solo la ficha (o el apartado) que necesites. Antes de citar, busca el punto concreto.

---
*Adaptación a Colombia de las skills legales derivadas del plugin «Legal» de Anthropic ([anthropics/knowledge-work-plugins](https://github.com/anthropics/knowledge-work-plugins), licencia Apache 2.0), modificadas y traducidas. No es un producto de Anthropic ni está respaldada por Anthropic.*
