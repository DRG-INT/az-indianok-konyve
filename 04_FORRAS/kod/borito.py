"""Borítók (puha, keménytáblás), előzékek, részelválasztó minta. borito.py [oldalszám]"""

import math
import os
import sys

import typst

from svg import HKEK, KEK, OKKER, PAPIR, TINTA, VOROS, S, n2
from terkepek import Terkep, adat, gyuruk

ITT = os.path.dirname(os.path.abspath(__file__))
GY = os.path.abspath(os.path.join(ITT, "../.."))
KI = GY + "/01_BORITO_ELOZEK"
PAPIRVASTAG = 0.12  # mm egy lapra, 115 g-os matt műnyomó
HAT = [
    "2024 őszén ledöntötték a Klamath folyó utolsó gátját. Néhány héten belül lazacok úsztak ott, ahol száztizenkét éve egy sem járt. A folyó népei nemzedékek óta erre készültek.",
    "Ez a könyv Észak-Amerika első népeinek huszonháromezer évét meséli el, a White Sands-i lábnyomoktól a mai törzsi bíróságokig: földvárosokat és sziklapalotákat, szövetségeket, háborúkat és elrabolt gyerekeket, nyelveket, házakat, kenukat, és azt, ami mindezek után megmaradt.",
    "Huszonöt fejezet, a végükön számozott tételek: mi biztos, mi valószínű, és mi az, amit senki sem tud. Külön fejezet szól a magyar indiánokról és húsz makacs tévhitről.",
]


def folyok(s, bal, fent, km, w, h, szin, lw, op=1.0, hianyzik=None, part=None):
    """Észak-Amerika folyóhálózata, határok és feliratok nélkül."""
    t = Terkep.__new__(Terkep)
    t.lo0, t.la0 = math.radians(-98), math.radians(45)
    t.bal, t.fent, t.k, t.w, t.h, t.s = bal, fent, w / km, w, h, s
    if part:
        t.reteg("ne_10m_land.json", None, part, lw)
    for x in adat("ne_rivers.json"):
        if not x["geometry"]:
            continue
        r = x["properties"].get("scalerank") or 9
        d = ""
        for g in gyuruk(x["geometry"]):
            ki = []
            for a in g:
                q = t.p(*a[:2])
                jo = -3 < q[0] < w + 3 and -3 < q[1] < h + 3 and not (hianyzik and hianyzik(*q))
                if jo and (not ki or math.hypot(q[0] - ki[-1][0], q[1] - ki[-1][1]) > 0.25):
                    ki.append(q)
                elif not jo:
                    if len(ki) > 1:
                        d += "M" + "L".join(f"{n2(round(a, 2))} {n2(round(b, 2))}" for a, b in ki)
                    ki = []
            if len(ki) > 1:
                d += "M" + "L".join(f"{n2(round(a, 2))} {n2(round(b, 2))}" for a, b in ki)
        if d:
            s.path(d, None, szin, lw * (2.1 - 0.17 * min(r, 9)), op=op)


def minta():
    s = S(176, 246)
    folyok(s, -1500, 1500, 3000, 176, 246, PAPIR, 0.42, 0.3, hianyzik=lambda x, y: 66 < y < 200)
    s.ment(KI + "/minta_resz.svg")


def elozek():
    """Első előzék: a földrész folyói, határok nélkül."""
    s = S(346, 246, VOROS)
    folyok(s, -4300, 2850, 8000, 346, 246, "#eec5a6", 0.42, part="#c9674a")
    s.ment(KI + "/elozek_elso.svg")


def elozek2():
    """Hátsó előzék: 575 rovás, ötösével kötve; minden vonás egy ma elismert nemzet."""
    s = S(346, 246, HKEK)
    for k in range(115):
        i, j = k % 23, k // 23
        x, y = 23 + i * 13.3, 39 + j * 36
        for q in range(4):
            s.line(x + q * 2.1 + 0.25 * math.sin(k * 7 + q * 3), y + 0.8 * math.sin(k * 3 + q), x + q * 2.1 + 0.25 * math.sin(k * 5 + q), y + 21 + 0.8 * math.cos(k + q * 2), KEK, 1.05)
        s.line(x - 1.5, y + 16 + 1.5 * math.sin(k), x + 7.8, y + 4.6 + 1.5 * math.cos(k), VOROS, 1.05)
    s.ment(KI + "/elozek_hatso.svg")


def ty(t):
    return t.replace("'", "’")


def borito(nev, w, h, ger, kif, perem=0.0):
    """w x h: egy tábla mérete, ger: gerinc, kif: kifutó vagy behajtás."""
    W, H = 2 * w + ger + 2 * kif, h + 2 * kif
    ex = kif + w + ger
    kepw = max(w + kif, H * 1500 / 2100)
    t = f"""#set page(width: {W}mm, height: {H}mm, margin: 0mm, fill: rgb("#2b3a4c"))
#set document(title: "Az indiánok könyve, borító", author: "Lizicska Péter Pál")
#set text(font: "Alegreya", lang: "hu", fill: rgb("{PAPIR}"), number-type: "lining", hyphenate: false)
#set par(justify: false)
#place(top + left, rect(width: {ex}mm, height: {H}mm, fill: rgb("#1c3340")))
#place(top + left, dx: {ex}mm, box(width: {w + kif}mm, height: {H}mm, clip: true, place(top + left, dx: {-(kepw - w - kif) / 2 - kif / 2:.2f}mm, image("/03_KEPEK_RENDEREK/kesz/boritokep.jpg", width: {kepw + kif:.2f}mm, height: {H}mm, fit: "cover"))))
#place(top + left, dx: {ex + perem}mm, dy: {kif + 12}mm, block(width: {w - perem}mm, align(center)[#text(font: "Alegreya Sans", size: 15pt, weight: 500, fill: rgb("#1c2b36"))[Lizicska Péter Pál]]))
#place(top + left, dx: {ex + perem}mm, dy: {kif + 24}mm, block(width: {w - perem}mm, align(center)[#par(leading: 7.5mm, text(top-edge: "cap-height", bottom-edge: "baseline", size: 50pt, weight: 700, fill: rgb("#1c2b36"))[Az indiánok könyve])]))
#place(top + left, dx: {ex + perem}mm, dy: {kif + h - 20}mm, block(width: {w - perem}mm, align(center)[#text(size: 15.5pt, style: "italic")[Észak-Amerika első népeinek múltja, gondolkodása és jelene]]))
#place(top + left, dx: {kif + 20}mm, dy: {kif + 26}mm, block(width: {w - 42 - perem}mm)[
  #text(size: 22pt, weight: 700, fill: rgb("#efb66a"))[Mi biztos, mi valószínű, \\ és mi nyitott?]
  #v(5mm)
  #set text(size: 12.4pt)
  #set par(leading: 0.68em, spacing: 1.15em)
  {(chr(10) * 2).join(ty(x) for x in HAT)}
])
#place(top + left, dx: {kif + 20}mm, dy: {kif + h - 42}mm, image("/01_BORITO_ELOZEK/sav.svg", width: {w - 42 - perem}mm))
#place(top + left, dx: {kif + 20}mm, dy: {kif + h - 24}mm, text(font: "Alegreya Sans", size: 10.5pt)[Történelem #h(3mm) Régészet #h(3mm) Néprajz #h(3mm) Minősítés: doktrína])
"""
    if ger >= 7:
        t += f"""#place(top + left, dx: {kif + w}mm, dy: 0mm, box(width: {ger}mm, height: {H}mm, align(center + horizon, rotate(90deg, reflow: true, box(width: {h - 34}mm)[#set align(horizon)
#text(size: {min(17, ger * 1.6):.1f}pt, weight: 700)[Az indiánok könyve] #h(1fr) #text(font: "Alegreya Sans", size: {min(12.5, ger * 1.05):.1f}pt)[Lizicska Péter Pál]]))))
"""
    p = f"{GY}/04_FORRAS/typst/{nev}.typ"
    with open(p, "w", encoding="utf-8") as f:
        f.write(t)
    typst.compile(p, output=f"{KI}/{nev}.pdf", root=GY, font_paths=[GY + "/04_FORRAS/betuk"], ignore_system_fonts=True)


def sav():
    s = S(128, 9)
    for i in range(12):
        for q in range(4):
            s.line(1.5 + i * 10.8 + q * 1.7, 1, 1.5 + i * 10.8 + q * 1.7, 8, OKKER, 0.6)
        s.line(0.6 + i * 10.8, 6.6, 7.6 + i * 10.8, 2.4, OKKER, 0.6)
    s.w = 129
    s.ment(KI + "/sav.svg")


def elozekpdf():
    for n in ("elozek_elso", "elozek_hatso"):
        p = f"{GY}/04_FORRAS/typst/{n}.typ"
        with open(p, "w", encoding="utf-8") as f:
            f.write(
                f'#set document(title: "Az indiánok könyve, előzék", author: "Lizicska Péter Pál")\n#set page(width: 346mm, height: 246mm, margin: 0mm)\n#image("/01_BORITO_ELOZEK/{n}.svg", width: 346mm)'
            )
        typst.compile(p, output=f"{KI}/{n}.pdf", root=GY)


def main(n):
    minta()
    sav()
    elozek()
    elozek2()
    elozekpdf()
    ger = math.ceil(n / 2 * PAPIRVASTAG * 2) / 2 + 0.5
    borito("borito_puha", 170, 240, ger, 3)
    # keménytáblás: 3 mm-rel nagyobb tábla, 2,5 mm lemez, 8 mm nyílás, 18 mm behajtás
    borito("borito_kemenytablas", 176, 246, ger + 6, 18, 8)
    print("gerinc:", ger, "mm; keménytáblás gerinc:", ger + 6, "mm", TINTA)


if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 200)
