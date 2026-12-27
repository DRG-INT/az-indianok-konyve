"""A teljes könyv elkészítése egy paranccsal: ábrák, borító, előzék, PDF-ek, HTML.
epit.py          minden
epit.py gyors    az ábrák újrarajzolása nélkül"""

import os
import subprocess
import sys

import pymupdf

import borito
import tordel

GY = tordel.GY
KESZ = GY + "/00_KESZ_KONYV"
MM = 72 / 25.4
META = {"title": tordel.CIM, "author": tordel.SZERZO, "subject": tordel.ALCIM, "keywords": "indiánok, Észak-Amerika, történelem, néprajz, régészet", "creator": "", "producer": ""}


def vagott(cel, forras, oldal, x, y, w, h):
    """Egy oldal kivágata (mm) új oldalként."""
    p = cel.new_page(width=w * MM, height=h * MM)
    p.show_pdf_page(p.rect, forras, oldal, clip=pymupdf.Rect(x * MM, y * MM, (x + w) * MM, (y + h) * MM))


def olvaso(n):
    belso = pymupdf.open(GY + "/04_FORRAS/typst/belso.pdf")
    toc = belso.get_toc()
    for p in belso:
        p.set_cropbox(pymupdf.Rect(3 * MM, 3 * MM, 173 * MM, 243 * MM))
    with pymupdf.open(borito.KI + "/borito_puha.pdf") as b, pymupdf.open(borito.KI + "/elozek_elso.pdf") as e, pymupdf.open(borito.KI + "/elozek_hatso.pdf") as f:
        W = b[0].rect.width / MM
        d = pymupdf.open()
        vagott(d, b, 0, W - 173, 3, 170, 240)
        vagott(d, e, 0, 3, 3, 170, 240)
        vagott(d, e, 0, 173, 3, 170, 240)
        d.insert_pdf(belso)
        vagott(d, f, 0, 3, 3, 170, 240)
        vagott(d, f, 0, 173, 3, 170, 240)
        vagott(d, b, 0, 3, 3, 170, 240)
    d.set_toc([[1, "Borító", 1]] + [[max(1, s if i else 1), c, p + 3] for i, (s, c, p) in enumerate(toc)])
    d.set_page_labels(
        [{"startpage": 0, "prefix": "B", "style": "D", "firstpagenum": 1}, {"startpage": 3, "style": "D", "firstpagenum": 1}, {"startpage": 3 + n, "prefix": "H", "style": "D", "firstpagenum": 1}]
    )
    d.set_metadata(META)
    d.save(KESZ + f"/{tordel.FNEV}.pdf", garbage=3, deflate=True)


def nyomdai():
    d = pymupdf.open(GY + "/04_FORRAS/typst/belso.pdf")
    while len(d) % 8:  # üres oldalak, hogy a terjedelem ívekre osztható legyen
        d.new_page(width=d[0].rect.width, height=d[0].rect.height)
    for p in d:
        p.set_trimbox(pymupdf.Rect(3 * MM, 3 * MM, 173 * MM, 243 * MM))
    d.set_metadata(META)
    d.save(KESZ + f"/{tordel.FNEV}_nyomdai_belivek.pdf", garbage=3, deflate=True)


def main():
    if len(sys.argv) < 2:
        for f in ("rajz.py", "levag.py", "utomunka.py"):
            subprocess.run([sys.executable, os.path.join(tordel.ITT, f)], check=True, stdout=subprocess.DEVNULL)
    n = tordel.pdf()
    borito.main(-(-n // 8) * 8)  # a nyomdai terjedelemhez
    olvaso(n)
    nyomdai()
    tordel.fhtml()
    print("HIÁNYZÓ KÉPEK:", len(tordel.HIANY))
    sys.exit(bool(tordel.HIANY))


if __name__ == "__main__":
    main()
