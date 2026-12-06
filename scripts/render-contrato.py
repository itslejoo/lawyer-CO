#!/usr/bin/env python3
"""Genera el contrato express con tus datos SIN guardarlos en el repo.
Uso:  python3 scripts/render-contrato.py [mis-datos.json] [salida.html]
mis-datos.json vive solo en tu computador (está en .gitignore). Ejemplo en docs/mis-datos.ejemplo.json (todo vacío)."""
import json, sys, html, pathlib
root = pathlib.Path(__file__).resolve().parent.parent
tpl = (root/"templates/nivel-1-empiezo-sin-rut/diseno/contrato-express.template.html").read_text(encoding="utf-8")
d = {}
if len(sys.argv) > 1 and pathlib.Path(sys.argv[1]).is_file():
    d = json.loads(pathlib.Path(sys.argv[1]).read_text(encoding="utf-8"))
g = lambda k, ph: html.escape(d.get(k) or ph)
name, cc, brand = g("nombre","[Nombre completo]"), g("cc","[C.C.]"), g("marca","[Tu marca]")
contacts = " · ".join(html.escape(c) for c in d.get("contacto", [])) or "[correo · WhatsApp · redes]"
cards = ""
for p in d.get("pagos", []):
    cls = "card dark" if p.get("destacado") else "card"
    cards += f'<div class="{cls}"><small>{html.escape(p["medio"])}</small><strong>{html.escape(p["dato"])}</strong></div>'
if not cards:
    cards = '<div class="card" contenteditable><small>Transferencia</small><strong>[banco · tipo · número]</strong></div><div class="card" contenteditable><small>Llave / billetera</small><strong>[llave o número]</strong></div>'
if d.get("titular"):
    cards += f'<div class="card" style="grid-column:1/3"><small>Titular</small><strong>{html.escape(d["titular"])}</strong></div>'
rep = {"BRAND":brand.upper(),"BRAND_SHORT":brand,"NAME":name,"CC_LINE":"C.C. "+cc,
       "CONTRACTOR":f"{name} · C.C. {cc} · independiente (marca {brand})","CONTACT":contacts,
       "CITY":html.escape(d.get("ciudad") or "[ciudad]"),"PAYBLOCK":cards}
for k, v in rep.items(): tpl = tpl.replace(f"%%{k}%%", v)
out = pathlib.Path(sys.argv[2] if len(sys.argv) > 2 else "contrato-express.html")
out.write_text(tpl, encoding="utf-8"); print("Generado:", out)
