#!/usr/bin/env python3
"""Genera el CONTRATO y la CUENTA DE COBRO (dos archivos) con tus datos SIN guardarlos en el repo.
Uso:  python3 scripts/render-contrato.py [mis-datos.json] [carpeta-salida]
mis-datos.json vive solo en tu computador (está en .gitignore). Modelo vacío: docs/mis-datos.ejemplo.json"""
import json, sys, html, pathlib, datetime
root = pathlib.Path(__file__).resolve().parent.parent
dd = root/"templates/nivel-1-empiezo-sin-rut/diseno"
css = (dd/"base.css").read_text(encoding="utf-8")
d = {}
if len(sys.argv) > 1 and pathlib.Path(sys.argv[1]).is_file():
    d = json.loads(pathlib.Path(sys.argv[1]).read_text(encoding="utf-8"))
out = pathlib.Path(sys.argv[2] if len(sys.argv) > 2 else "."); out.mkdir(parents=True, exist_ok=True)
g = lambda k, ph: html.escape(d.get(k) or ph)
name, cc, brand = g("nombre","[Nombre completo]"), g("cc","[C.C.]"), g("marca","[Tu marca]")
contacts = " · ".join(html.escape(c) for c in d.get("contacto", [])) or "[correo · WhatsApp · redes]"
cards = ""
for p in d.get("pagos", []):
    cls = "card dk" if p.get("destacado") else "card"
    extra = f'<em>{html.escape(p["llave"])}</em>' if p.get("llave") else ""
    cards += f'<div class="{cls}"><small>{html.escape(p["medio"])}</small><strong>{html.escape(p["dato"])}</strong>{extra}</div>'
if not cards:
    cards = '<div class="card" contenteditable><small>Transferencia</small><strong>[banco · tipo · número]</strong><em>[llave Bre-B]</em></div><div class="card" contenteditable><small>Billetera</small><strong>[número]</strong></div>'
if d.get("titular"):
    cards += f'<div class="card" style="grid-column:1/-1"><small>Titular de las cuentas</small><strong>{html.escape(d["titular"])}</strong></div>'
rep = {"CSS":css,"BRAND":brand.upper(),"BRAND_SHORT":brand,"NAME":name,"CC_LINE":"C.C. "+cc,
       "CONTRACTOR":f"{name} · C.C. {cc} · independiente (marca {brand})","CONTACT":contacts,
       "CITY":html.escape(d.get("ciudad") or "[ciudad]"),"PAYBLOCK":cards,"YEAR":str(datetime.date.today().year)}
for src, dst in (("contrato.template.html","Contrato-de-servicios.html"),("cuenta-de-cobro.template.html","Cuenta-de-cobro.html")):
    t = (dd/src).read_text(encoding="utf-8")
    for k, v in rep.items(): t = t.replace(f"%%{k}%%", v)
    (out/dst).write_text(t, encoding="utf-8"); print("Generado:", out/dst)
