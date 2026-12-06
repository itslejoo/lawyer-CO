# Privacidad: tus datos nunca van en este repo

- **Qué NO debe estar aquí:** cédula, RUT/NIT, cuentas bancarias, Nequi/Nu, llaves Bre-B, teléfonos, correos personales ni direcciones. Tampoco los de tus clientes.
- **Cómo personalizas tu contrato:** copia `docs/mis-datos.ejemplo.json` a `mis-datos.json` (queda en tu computador; `.gitignore` lo bloquea) y corre `python3 scripts/render-contrato.py mis-datos.json mis-documentos/`. Genera dos archivos (contrato y cuenta de cobro): ábrelos en Chrome, edita y exporta a PDF. Los PDF también están en `.gitignore`.
- **Antes de cada `git push`:** `./scripts/check-privacy.sh`.
- **El agente Abogado Colombia** usa tus datos solo dentro de la conversación y del documento que generas para ti: no los escribe en `references/`, `templates/` ni `skills/`.
