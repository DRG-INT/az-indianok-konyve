"""A könyv összeállítása. tordel.py [pdf|html|minden]"""

import base64
import html
import io
import json
import os
import re
import sys
from pathlib import Path

import typst
from PIL import Image

from elemzo import ALCIM, CIM, FKULCS, FNEV, FSZAM, RESZEK, SZERZO, beolvas, sor, szep, tetelek
from forrasok import AJANLOTT, F
from nevek import NEVEK

ITT = os.path.dirname(os.path.abspath(__file__))
GY = os.path.abspath(os.path.join(ITT, "../.."))
FOTO = "/03_KEPEK_RENDEREK/fotok"
SZIN = ["kek", "voros", "okker", "zold", "tinta"]
EGESZ = set(
    [
        "ledger",
        "ledger2",
        "wintercount",
        "wampum",
        "lacrosse",
        "jelbeszed",
        "potlatch",
        "navaho",
        "mimbres",
        "catlin",
        "bodmer",
        "loverseny",
        "koltozes",
        "kane",
        "parfles",
        "hopewell",
        "wigwam",
        "carlisle",
        "tomtorlino",
        "codetalker",
        "inuit",
        "nemzetseganya",
        "koponyak",
    ]
)  # ezeket nem vágjuk
SZERZOK = {  # kézzel ellenőrzött szerzőnevek
    "kenu": "ismeretlen fényképész",
    "kiva": "Ish ishwar",
    "lepeny": "Gentgeen",
    "tomtorlino": "John N. Choate műterme",
    "codetalker": "ismeretlen, az amerikai tengerészgyalogság felvétele",
    "carlisle": "John N. Choate",
    "bodmer": "Karl Bodmer",
    "tecumseh": "Owen Staplesnek tulajdonítva, Benson J. Lossing metszete után",
    "redcloud": "John K. Hillers",
    "sittingbull": "David F. Barry",
    "joseph": "Edward S. Curtis, helyreállította: Adam Cuerden",
    "ledger": "ismeretlen cheyenne rajzoló, Metropolitan Museum of Art",
    "pokahontasz": "ismeretlen festő Simon van de Passe metszete után, feltöltő: Jjazz76",
    "potlatch": "James G. Swan",
    "ledger2": "Medveszív (Nockkoist)",
    "mimbres": "Andreas Praefcke, átdolgozta: Hic et nunc",
    "navaho": "ismeretlen navahó szövő, Metropolitan Museum of Art",
    "thorpe": "Agence Rol",
    "baktay": "ismeretlen, Tükör, 1938",
    "xantus": "Barabás Miklós",
    "paquime": "DiSchamelrider",
    "koponyak": "ismeretlen, helyreállította: Chick Bowen",
    "chilkat": "Mary Ebbetts Hunt (Anisalaga)",
    "koltozes": "Charles M. Russell",
    "comanche": "ismeretlen fényképész",
    "apacsok": "Noah H. Rose",
    "kukorica": "Asbestos",
    "picotte": "Harry A. Webb",
    "phoenix": "Sarah Stierch (Missvain)",
}
HIANY = set()  # hiányzó képek: a végleges könyvben üresnek kell lennie
HSZIN = {"kek": "#2a5f7f", "voros": "#a5381f", "okker": "#c98a1b", "zold": "#4a7350", "tinta": "#241c17"}


def fotoadat():
    with open(GY + FOTO + "/fotok.json", encoding="utf-8") as f:
        J = json.load(f)
    for x in J.values():
        a = re.sub(r"(Unknown author)+|Unknown artist|circa .*|No machine-readable author provided.*|Anonymous \(Mayan\)", "", x["szerzo"]).strip(" .,")
        a = re.sub(r"\s*\(www\..*|\s*from .*|\s*https?://.*", "", a).strip(" .,")
        x["szerzo"] = a or "ismeretlen szerző"
        x["lic"] = {"Public domain": "közkincs", "CC0": "CC0, közkincsnek ajánlva"}.get(x["lic"], x["lic"])
    for k, v in SZERZOK.items():
        J[k]["szerzo"] = v
    return J


# ---------------- Typst ----------------
def te(s):
    return re.sub(r"^(\d+)\.", r"\1\\.", re.sub(r"([\\#$*_`<>@\[\]~/])", r"\\\1", s))


def tsor(s):
    s = re.sub(r"(?<=\d)-(?=[a-záéíóöőúüű])", "-\u2060", s)
    ki = ""
    for t, x in sor(s):
        if t == "c":
            ki = ki.rstrip(" ") + "~#hiv(" + ", ".join(str(n) for n in sorted(FSZAM[k] for k in x)) + ")"
        elif t == "u":
            ki += f'#link("{x}")[{te(x).replace("/", "/#sym.zws ")}]'.replace("\\/#", "\\/#")
        else:
            ki += {"t": te(x), "i": f"#emph[{te(x)}]", "b": f"#strong[{te(x)}]"}[t]
    # sor eleji különleges jel ne legyen felsorolás vagy cím
    return re.sub(r"^([-+=])", r"\\\1", ki)


def T(s):
    return "[" + tsor(s) + "]"


def arany(oszl, sorok):
    n = len(oszl)
    w = [max(max(len(r[i]) for r in [oszl, *sorok]) ** 0.72, 3.2) for i in range(n)]
    return "(" + ", ".join(f"{x:.2f}" for x in w) + ",)"


def ttabla(cim, oszl, sorok, m=None):
    c = f"[{tsor(cim)}]" if cim else "none"
    a = "(1, 2, 2) * 3" if len(oszl) == 9 else arany(oszl, sorok)
    return f"#tabla({c}, ({', '.join(T(x) for x in oszl)},), ({', '.join('(' + ', '.join(T(x) for x in r) + ',)' for r in sorok)},), {a}{', meret: 8.4pt' if len(oszl) == 9 or m else ''}{', egyben: true' if len(sorok) <= 13 else ''})\n"


def keput(t, k):
    ut = keput0(t, k)
    if not os.path.exists(GY + ut):
        HIANY.add(ut)
        return "/03_KEPEK_RENDEREK/kesz/boritokep.jpg"
    return ut


def keput0(t, k):
    return {"F": f"{FOTO}/{k}.jpg", "A": f"/02_ILLUSZTRACIOK/{k}.svg", "R": f"/03_KEPEK_RENDEREK/kesz/{k}.jpg"}[t]


def meret(ut):
    if ut.endswith(".svg"):
        m = re.search(r'viewBox="\S+ \S+ ([\d.]+) ([\d.]+)"', Path(GY + ut).read_text(encoding="utf-8")[:3000])
        return float(m[1]), float(m[2])
    with Image.open(GY + ut) as i:
        return i.size


def tblokkok(L):
    """Blokkok szedése; két egymást követő, nem túl széles fénykép közös, egymás melletti képpárba kerül."""
    ki, i = [], 0
    while i < len(L):
        q = L[i : i + 2]
        if len(q) == 2 and all(b[0] == "kep" and b[1] == "F" for b in q):
            r = [w / h for w, h in (meret(keput(b[1], b[2])) for b in q)]
            if sum(r) <= 2.75:
                H = min(121 / sum(r), 92)
                ki.append("#keppar(" + ", ".join(f'("{keput(b[1], b[2])}", {H * x:.1f}mm, "{b[4]}", {T(b[3])})' for b, x in zip(q, r, strict=True)) + ")\n")
                i += 2
                continue
        ki.append(tblokk(L[i]))
        i += 1
    return ki


def tblokk(b):
    if b[0] == "p":
        return tsor(b[1]) + "\n"
    if b[0] == "h2":
        return f"== {tsor(b[1])}\n"
    if b[0] == "kep":
        _, t, k, fel, sz = b
        ut = keput(t, k)
        w, h = meret(ut)
        if h / w > 1.12 and t != "A":
            return f'#kepalvo("{ut}", {min(78, 118 * w / h, w / 5.6):.1f}mm, "{sz}", {T(fel)})\n'
        if t != "A" and k not in EGESZ and 1.05 < w / h < 1.56:
            return f'#kep("{ut}", 126mm, "{sz}", {T(fel)}, vag: 81mm)\n'
        if t != "A":
            return f'#kep("{ut}", {min(126, 86 * w / h, w / 5.6):.1f}mm, "{sz}", {T(fel)})\n'
        return f'#kep("{ut}", {min(126, 150 * w / h):.1f}mm, "{sz}", {T(fel)})\n'
    if b[0] == "tabla":
        return ttabla(b[1], b[2], b[3])
    if b[0] == "biz":
        return "#biz(" + ", ".join("(" + ", ".join(f'("{n}", {T(m)})' for n, m in g) + ",)" for g in b[1]) + ")\n"
    if b[0] == "tev":
        return f"#tevhit({b[1]}, {T(b[2])}, {T(b[3])})\n"
    raise ValueError(b[0])


def tpdf(oldal=None):
    e, fej, fug = beolvas()
    J = fotoadat()
    t = ['#import "/04_FORRAS/typst/sablon.typ": *', f'#show: konyv.with(cim: "{CIM}", szerzo: "{SZERZO}")']
    t.append(f"""#csendes
#v(62mm)
#align(center, text(size: 20pt, weight: 700)[{CIM}])
#pagebreak()
#page(margin: 0mm)[#csendes #image("/03_KEPEK_RENDEREK/cimkep_all.jpg", width: 176mm, height: 246mm, fit: "cover")]
#csendes
#v(20mm)
#text(font: sans, size: 14pt, weight: 500)[{SZERZO}]
#v(20mm)
#block(par(first-line-indent: 0mm, justify: false, leading: 7.5mm, text(top-edge: "cap-height", bottom-edge: "baseline", size: 46pt, weight: 700, fill: voros)[Az indiánok\\ könyve]))
#v(7mm)
#block(width: 105mm, par(first-line-indent: 0mm, justify: false, text(size: 17pt, hyphenate: false, style: "italic")[{ALCIM}]))
#v(1fr)
#palcak(25, m: 1.2mm, c: kek)
#v(3mm)
#par(first-line-indent: 0mm)[#text(font: sans, size: 10.5pt)[Minősítés: *doktrína* #h(4mm) {len(fej)} fejezet #h(4mm) {sum(len(g) for x in tetelek(fej) for g in x[2])} számozott tétel]]
#pagebreak()
#csendes
#v(1fr)
#[#set text(font: sans, size: 9.2pt)
#set par(first-line-indent: 0mm, justify: false, spacing: 1.1em)
*{CIM}* \\ {ALCIM}

Írta: {SZERZO}

Első kiadás, 2026. december

A szöveg, a rajzok, a térképek és a rekonstrukciók: © {SZERZO}, 2026

A fényképek szerzőit és felhasználási feltételeit a képjegyzék sorolja fel. A CC BY és CC BY-SA jelölésű képek a megnevezett licenc szerint szabadon felhasználhatók. A térképek alapja a Natural Earth közkincs adatállománya.

Betűtípus: Alegreya és Alegreya Sans, Juan Pablo del Peral (Huerta Tipográfica); a cherokee jelek: Noto Sans Cherokee. Mindkettő SIL Open Font License.

A címlapkép előtti oldalon: rekonstrukció, esti tábor a síkságon.]
#pagebreak()
""")
    # tartalom
    t.append(
        '#csendes\n#metadata("Tartalom")<fejcim>\n#v(12mm)\n#text(size: 25pt, weight: 700)[Tartalom]\n#v(6mm)\n#[#set par(first-line-indent: 0mm, justify: false)\n#let s(l, a, b) = block(spacing: 2.5mm, grid(columns: (9mm, 1fr, 10mm), text(font: sans, weight: 700, fill: voros, a), link(label(l), b), align(right, text(font: sans, context counter(page).at(label(l)).first()))))\n#let r(l, a, b) = block(above: 5mm, below: 3mm, sticky: true, text(font: sans, weight: 700, size: 11.4pt, fill: kek)[#link(label(l))[#a: #b]])'
    )
    for i, x in enumerate(e):
        t.append(f'#s("elo-{i}", [], {T(x["cim"])})')
    for i, (a, b, k) in enumerate(RESZEK):
        t.append(f'#r("resz-{i + 1}", {T(a)}, {T(b)})')
        v = RESZEK[i + 1][2] if i < 4 else 99
        t += [f'#s("fej-{x["fej"]}", [{x["fej"]}], {T(x["cim"])})' for x in fej if k <= int(x["fej"]) < v]
    t.append("#block(above: 5mm, below: 3mm, sticky: true, text(font: sans, weight: 700, size: 11.4pt, fill: kek)[Függelék])")
    t += [f'#s("fug-{x["fej"]}", [{x["fej"]}], {T(x["cim"])})' for x in fug]
    veg = [("I", "Tételek jegyzéke"), ("J", "Források"), ("K", "Képjegyzék"), ("L", "Név- és tárgymutató")]
    t += [f'#s("fug-{a}", [{a}], {T(b)})' for a, b in veg]
    t.append("]")
    for i, x in enumerate(e):
        t.append(f'#nagycim({T(x["cim"])}, none, ide: "elo-{i}")')
        t += tblokkok(x["blokk"])
    for x in fej:
        n = int(x["fej"])
        for i, (a, b, k) in enumerate(RESZEK):
            if k == n:
                v = RESZEK[i + 1][2] if i < 4 else 99
                t.append(f"#place.flush()\n#pagebreak(weak: true)\n#resz({T(a)}, {T(b)}, {i + 1}, {SZIN[i]}, ({', '.join(f'({y["fej"]}, {T(y["cim"])})' for y in fej if k <= int(y['fej']) < v)},))")
        ri = max(i for i, r in enumerate(RESZEK) if r[2] <= n)
        t.append(f'{"" if any(r[2] == n for r in RESZEK) else "#place.flush()"}\n#fejezet({n}, "{szep(x["cim"])}", {T(x["lead"])}, c: {"voros" if SZIN[ri] == "tinta" else SZIN[ri]})')
        t += tblokkok([b for b in x["blokk"] if b[0] != "biz"])
        t += ["#place.flush()\n" + tblokk(b) for b in x["blokk"] if b[0] == "biz"]
    t.append("#place.flush()\n#set text(size: 10pt)\n#set par(first-line-indent: 0mm, spacing: 0.8em)")
    for x in fug:
        t.append(f'#nagycim("{szep(x["cim"])}", {T(x["lead"])}, jel: "{x["fej"]}", ide: "fug-{x["fej"]}")')
        t += tblokkok(x["blokk"])
    t.append('#nagycim("Tételek jegyzéke", [A fejezetek végén álló tételek fokozat szerint. Egy tétel addig él, amíg jól igazolt új adat fel nem váltja.], jel: "I", ide: "fug-I")')
    for i, (n, c) in enumerate((("Biztos", "zold"), ("Valószínű", "okker"), ("Nyitott", "voros"))):
        t.append(f"#block(above: 7mm, below: 3mm, sticky: true, fill: {c}, inset: (x: 2.4mm, y: 1.4mm), radius: 1mm, text(font: sans, fill: white, weight: 700, size: 11pt)[{n}])")
        for _, _, G in tetelek(fej):
            t += [f"#regi([{a}], {T(b)})" for a, b in G[i]]
    t.append('#nagycim("Források", [A szövegben álló számok ide mutatnak. A sorrend betűrendes.], jel: "J", ide: "fug-J")')
    t += [f"#regi([{FSZAM[k]}], {T(F[k])})" for k in FKULCS]
    t.append("== Amit még érdemes elolvasni")
    t += [f"#block(above: 2.4mm, below: 0mm, par(hanging-indent: 8mm, justify: false, text(size: 9.6pt, {T(x)})))" for x in AJANLOTT]
    t.append(
        '#nagycim("Képjegyzék", [A fényképek a Wikimedia Commons gyűjteményéből valók. A számozott, itt nem szereplő képek a könyvhöz készült rajzok, térképek és rekonstrukciók.], jel: "K", ide: "fug-K")'
    )
    t += [
        f'#regi([{b[4]}], [{te(szep(J[b[2]]["cim"]))}, {te(J[b[2]]["szerzo"])}, {te(J[b[2]]["lic"])}. #link("{J[b[2]]["lap"]}")[#box[Commons-oldal]]])'
        for x in fej
        for b in x["blokk"]
        if b[0] == "kep" and b[1] == "F"
    ]
    t.append("== Licencek")
    t.append(
        "CC BY: a szerző megnevezésével szabadon felhasználható. CC BY-SA: ugyanez, és a módosított kép csak azonos feltételekkel adható tovább. CC0 és közkincs: megkötés nélkül. A képek méretét igazítottuk, néhányat a laphoz vágtunk, más változtatást nem tettünk rajtuk. Szövegük: creativecommons.org/licenses.".replace(
            "/", "\\/"
        )
    )
    t.append('#nagycim("Név- és tárgymutató", none, jel: "L", ide: "fug-L")')
    if oldal:
        t.append(
            "#columns(3, gutter: 5mm)[#set par(justify: false, hanging-indent: 4mm, first-line-indent: 0mm, spacing: 1.35mm, leading: .45em)\n#set text(font: sans, size: 8.9pt, hyphenate: false)"
        )
        t += [f"{te(szep(n))} {', '.join(map(str, o))}\n" for n, o in oldal]
        t.append("]")
    t.append("#pagebreak()\n#csendes\n#v(1fr)\n#align(center)[#palcak(25, m: 1mm)\n#text(font: sans, size: 9pt, fill: szurke)[Itt véget ér a könyv. A történet nem.]]\n#v(1fr)")
    return "\n".join(t)


def tartomany(o):
    ki = []
    for p in o:
        if ki and ki[-1][1] == p - 1:
            ki[-1][1] = p
        else:
            ki.append([p, p])
    return [f"{a}–{b}" if b > a else str(a) for a, b in ki]


def mutato(pdf):
    import pymupdf

    d = pymupdf.open(pdf)
    S, veg = [], len(d)
    for i, p in enumerate(d):
        s = p.get_text().replace("\u00ad", "").replace("’", "'").replace("ʼ", "'")
        if "I függelék" in s and i > 60:
            veg = i
            break
        S.append(re.sub(r"\s+", " ", re.sub(r"-\n", "", s)))
    ki = []
    for n, m in NEVEK:
        o = [i + 1 for i in range(8, veg) if re.search(m, S[i])]
        if o:
            ki.append((n, tartomany(o)))
        else:
            print("mutató: nincs találat:", n)
    return ki


def fordit(t, ut):
    p = GY + "/04_FORRAS/typst/konyv.typ"
    with open(p, "w", encoding="utf-8") as f:
        f.write(t)
    typst.compile(p, output=ut, root=GY, font_paths=[GY + "/04_FORRAS/betuk"], ignore_system_fonts=True)


def allo():
    """Álló kivágat a belső címképhez."""
    with Image.open(GY + "/03_KEPEK_RENDEREK/kesz/cimkep.jpg") as i:
        w, h = i.size
        b = int(h * 176 / 246)
        x = int(w * 0.5 - b / 2)
        i.crop((x, 0, x + b, h)).save(GY + "/03_KEPEK_RENDEREK/cimkep_all.jpg", quality=90)


def pdf():
    import pymupdf

    allo()
    ut = GY + "/04_FORRAS/typst/belso.pdf"
    fordit(tpdf(), ut)
    fordit(tpdf(mutato(ut)), ut)
    d = pymupdf.open(ut)
    n = len(d)
    print("belív oldalszám:", n)
    return n


# ---------------- HTML ----------------
def hsor(s):
    ki = ""
    for t, x in sor(s):
        if t == "c":
            L = sorted(x, key=lambda k: FSZAM[k])
            ki = ki.rstrip(" ") + "\u00a0" + '<span class="hiv">[' + ", ".join(f'<a href="#f{FSZAM[k]}" title="{html.escape(F[k].replace("*", ""), True)}">{FSZAM[k]}</a>' for k in L) + "]</span>"
        elif t == "u":
            ki += f'<a href="{html.escape(x)}">{html.escape(x)}</a>'
        else:
            q = html.escape(x, False)
            ki += {"t": q, "i": f"<em>{q}</em>", "b": f"<strong>{q}</strong>"}[t]
    return ki


def b64(b, m):
    return f"data:{m};base64," + base64.b64encode(b).decode()


def hkep(ut, sz=1300, q=80):
    if ut.endswith(".svg"):
        with open(GY + ut, "rb") as f:
            return b64(f.read(), "image/svg+xml")
    with Image.open(GY + ut) as i:
        i = i.convert("RGB")
        i.thumbnail((sz, sz))
        b = io.BytesIO()
        i.save(b, "JPEG", quality=q, progressive=True, optimize=True)
    return b64(b.getvalue(), "image/jpeg")


def hpalca(n, c="#a5381f"):
    o, x = "", 0
    for k in range((n - 1) // 5 + 1):
        d = min(5, n - 5 * k)
        for i in range(min(d, 4)):
            o += f'<rect x="{x + (2 if d == 5 else 0) + i * 8}" y="0" width="4" height="24" rx="2"/>'
        if d == 5:
            o += f'<path d="M{x} 19.5L{x + 32} 4.5" stroke="{c}" stroke-width="4" stroke-linecap="round"/>'
        x += 42 if d == 5 else (d - 1) * 8 + 14
    w = x - 8
    return f'<svg class="mj" viewBox="-2 0 {w + 2} 24" width="{w + 2}" height="24" fill="{c}" aria-hidden="true">{o}</svg>'


def htabla(cim, oszl, sorok):
    c = f"<caption>{hsor(cim)}</caption>" if cim else ""
    return f'<div class="tk" tabindex="0" role="region" aria-label="{html.escape(szep(cim or "Táblázat"), True)}"><table>{c}<thead><tr>{"".join(f"<th scope=col>{hsor(x)}</th>" for x in oszl)}</tr></thead><tbody>{"".join("<tr>" + "".join(f"<td>{hsor(x)}</td>" for x in r) + "</tr>" for r in sorok)}</tbody></table></div>'


def hblokk(b, J):
    if b[0] == "p":
        return f"<p>{hsor(b[1])}</p>"
    if b[0] == "h2":
        return f"<h3>{hsor(b[1])}</h3>"
    if b[0] == "kep":
        _, t, k, fel, sz = b
        ut = keput(t, k)
        w, h = meret(ut)
        alt = html.escape(re.sub(r"\[@[^\]]*\]|\*", "", szep(fel)), True)
        fo = f' <span class="szerzo">{html.escape(J[k]["szerzo"])}, {html.escape(J[k]["lic"])}</span>' if t == "F" else ""
        kl = ("rajz" if t == "A" else "foto") + (" allo" if h / w > 1.12 and t != "A" else "")
        return f'<figure class="{kl}" id="k{sz}"><div class="gorg"><img src="{hkep(ut)}" alt="{alt}" width="{w:.0f}" height="{h:.0f}" loading="lazy" decoding="async"></div><figcaption><b>{sz}.</b> {hsor(fel)}{fo}</figcaption></figure>'
    if b[0] == "tabla":
        if len(b[2]) == 9:
            return htabla(b[1], b[2][:3], [r[i : i + 3] for i in (0, 3, 6) for r in b[3]])
        return htabla(b[1], b[2], b[3])
    if b[0] == "biz":
        return (
            '<section class="biz"><h3>A fejezet tételei</h3>'
            + "".join(
                f'<div class="fk {k}"><h4>{n}</h4><ol>{"".join(f"<li><span>{a}</span> {hsor(m)}</li>" for a, m in g)}</ol></div>'
                for (n, k), g in zip((("Biztos", "bz"), ("Valószínű", "vz"), ("Nyitott", "ny")), b[1], strict=True)
            )
            + "</section>"
        )
    if b[0] == "tev":
        return f'<div class="tev"><b class="tn">{b[1]}</b><div><h3>{hsor(b[2])}</h3><p>{hsor(b[3])}</p></div></div>'
    raise ValueError(b[0])


CSS = """
:root{--p:#fbf7ee;--t:#241c17;--sz:#655d54;--v:#a5381f;--k:#1a6878;--h:#e6dcc8;--fd:#fff;color-scheme:light dark}
@media(prefers-color-scheme:dark){:root:not([data-m=v]){--p:#1b1613;--t:#ece3d3;--sz:#b3a898;--v:#e98672;--k:#7cc4d2;--h:#40362d;--fd:#f6efe1}}
:root[data-m=s]{--p:#1b1613;--t:#ece3d3;--sz:#b3a898;--v:#e98672;--k:#7cc4d2;--h:#40362d;--fd:#f6efe1}
*{box-sizing:border-box}html{scroll-behavior:smooth;scroll-padding-top:4rem}
body{margin:0;background:var(--p);color:var(--t);font:1.16rem/1.62 Alegreya,Georgia,serif;overflow-wrap:break-word;hyphens:auto}
a{color:var(--k)}h1,h2{font-family:Alegreya,Georgia,serif;line-height:1.12;text-wrap:balance;hyphens:manual}h3,h4,figcaption,table,nav,.hiv,.biz,.sans,button{font-family:"Alegreya Sans",system-ui,sans-serif}
.bor{min-height:100svh;display:flex;flex-direction:column;justify-content:flex-start;padding:max(3rem,8vh) 6vw;background:#1c3340 center bottom/cover no-repeat;color:#f6efe1}
.bor h1{font-size:clamp(3rem,9vw,6.4rem);margin:.4rem 0 .6rem;font-weight:700}.bor p{hyphens:manual;margin:0;font-size:clamp(1.15rem,2.4vw,1.6rem);max-width:28em}
@media(max-aspect-ratio:1/1){.bor{padding-top:2rem}.bor p:first-child,.bor h1{color:#1c2b36}.bor h1{font-size:clamp(2.6rem,12vw,6.4rem)}.bor h1+p{margin-top:auto}}
@media(min-aspect-ratio:1/1){.bor{background-size:auto 100%;background-position:right center;justify-content:center;padding-right:calc(72svh + 3vw)}.bor h1{font-size:clamp(2.4rem,min(8vw,calc((94vw - 72svh)/4.6)),6.4rem)}}
.sav{position:sticky;top:0;z-index:5;background:var(--p);border-bottom:1px solid var(--h);display:flex;gap:.8rem;align-items:center;padding:.4rem 1rem}
.sav b{font-family:"Alegreya Sans",sans-serif;flex:1;min-width:0;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
button{font-size:1rem;color:var(--t);background:none;border:1px solid var(--sz);border-radius:.4rem;padding:.45rem .8rem;min-height:2.75rem;cursor:pointer}
:focus-visible{outline:3px solid var(--k);outline-offset:2px}
.lap{display:grid;grid-template-columns:minmax(0,1fr);max-width:78rem;margin:auto;gap:3rem;padding:0 1.2rem}
nav{font-size:1.02rem;line-height:1.35;padding:1rem 0}nav ol{list-style:none;margin:0;padding:0}nav li a{display:block;padding:.32rem .4rem;text-decoration:none;color:var(--t);border-radius:.3rem}nav li a:hover,nav a.itt{background:var(--h)}nav h2{font:700 1.02rem "Alegreya Sans",sans-serif;color:var(--k);margin:1.1rem .4rem .3rem}nav span{display:inline-block;min-width:1.9em;color:var(--v);font-weight:700}
main{max-width:43rem;min-width:0;padding-bottom:6rem}
@media(max-width:62rem){nav{display:none}nav.ny{display:block}}
@media(min-width:62rem){.lap{grid-template-columns:17rem minmax(0,1fr)}nav{position:sticky;top:3.8rem;height:calc(100vh - 3.8rem);overflow:auto}#tb{display:none}}
.resz{background:var(--c);color:#f6efe1;padding:4rem 2rem;margin:5rem 0 0;border-radius:.5rem}.resz h2{font-size:clamp(2.2rem,6vw,3.4rem);margin:.3rem 0 0}.resz p{margin:1rem 0 0}
article{padding-top:4.5rem}article>h2{font-size:clamp(2rem,5.4vw,2.9rem);margin:.5rem 0 .6rem}.lead{font-style:italic;font-size:1.3rem;line-height:1.45;color:var(--sz);margin:0 0 2rem}.sz{font-family:"Alegreya Sans",sans-serif;font-weight:700;color:var(--v);margin:.7rem 0 0}
h3{font-size:1.4rem;line-height:1.25;color:var(--v);margin:2.4rem 0 .6rem;hyphens:manual}p{margin:0 0 1rem}
figure{margin:2.2rem 0}figure img{display:block;max-width:100%;height:auto;cursor:zoom-in}.rajz img{width:100%;background:#fbf7ee;padding:.7rem;border-radius:.3rem}.gorg{overflow-x:auto}@media(max-width:40rem){.rajz img{width:40rem;max-width:none}}.allo img{max-height:80vh;width:auto}figcaption{font-size:1rem;line-height:1.42;margin-top:.6rem}figcaption b{color:var(--v)}.szerzo{color:var(--sz)}
.hiv{font-size:.84em}.hiv a{text-decoration:none}
.tk{overflow-x:auto;margin:1.8rem 0}table{border-collapse:collapse;width:100%;font-size:1.02rem;line-height:1.35;hyphens:manual}caption{text-align:left;font-weight:700;padding:0 0 .5rem}th{background:#2a5f7f;color:#fff;text-align:left}th,td{padding:.5rem .65rem;vertical-align:top}tbody tr:nth-child(odd){background:color-mix(in srgb,var(--h) 45%,transparent)}.napok img{background:#fbf7ee;border-radius:.3rem;padding:2px;width:3rem;height:3rem;max-width:none}
.biz{border-top:3px solid var(--t);margin-top:3rem;padding-top:.6rem;font-size:1.06rem;line-height:1.42}.biz h3{color:var(--t);margin:.3rem 0 1rem}.biz h4{margin:0;color:#fff;padding:.2rem .7rem;border-radius:.3rem;font-size:1rem;display:inline-block}.bz h4{background:#4a743b}.vz h4{background:#946411}.ny h4{background:#a5381f}.biz ol{list-style:none;padding:0;margin:.5rem 0 1.2rem}.biz li{padding-left:3.2rem;text-indent:-3.2rem;margin:.35rem 0}.biz li span{display:inline-block;width:3.2rem;text-indent:0;font-weight:700}
.tn{font:700 1.5rem/1.2 "Alegreya Sans",sans-serif;color:var(--v)}.tev{display:grid;grid-template-columns:2.2rem 1fr;gap:.8rem;margin:1.8rem 0}.tev h3{margin:0 0 .3rem;color:var(--t)}.tev p{margin:0}
.reg{font-size:1.02rem;padding:0;list-style:none}.reg li{margin:.55rem 0;padding-left:3.2rem;text-indent:-3.2rem;line-height:1.42}.reg li>b{display:inline-block;width:3.2rem;text-indent:0;color:var(--k);font-family:"Alegreya Sans",sans-serif}
dialog{border:0;padding:0;background:#fbf7ee;max-width:96vw;max-height:96vh}dialog img{display:block;max-width:96vw;max-height:92vh;width:auto;height:auto}dialog::backdrop{background:#000c}
@media(prefers-reduced-motion:reduce){html{scroll-behavior:auto}}
@media print{nav,.sav{display:none!important}.lap{display:block}article{break-before:page}figure,.biz .fk{break-inside:avoid}}
"""
JS = """
const n=document.querySelector('nav'),tb=document.getElementById('tb'),mb=document.getElementById('mb'),R=document.documentElement;
tb.onclick=()=>{const o=n.classList.toggle('ny');tb.setAttribute('aria-expanded',o);if(o)scrollTo({top:n.getBoundingClientRect().top+scrollY-70})};
n.addEventListener('click',e=>{if(e.target.closest('a')){n.classList.remove('ny');tb.setAttribute('aria-expanded',false)}});
const s=()=>R.dataset.m?R.dataset.m=='s':matchMedia('(prefers-color-scheme:dark)').matches;
const f=()=>mb.textContent=s()?'Világos':'Sötét';f();
mb.onclick=()=>{R.dataset.m=s()?'v':'s';f()};
const d=document.querySelector('dialog'),di=d.querySelector('img');
document.querySelectorAll('figure img').forEach(i=>{i.tabIndex=0;i.setAttribute('role','button');const g=()=>{di.src=i.src;di.alt=i.alt;const r=i.naturalWidth/i.naturalHeight;di.style.width=i.closest('.rajz')?`min(96vw,${92*r}vh)`:'';d.showModal()};i.onclick=g;i.onkeydown=e=>{if(e.key=='Enter'||e.key==' '){e.preventDefault();g()}}});
d.onclick=()=>d.close();
const c=document.getElementById('hol'),L=[...document.querySelectorAll('article')];
const o=new IntersectionObserver(E=>E.forEach(e=>{if(!e.isIntersecting)return;c.textContent=e.target.dataset.c;n.querySelectorAll('.itt').forEach(a=>a.classList.remove('itt'));const a=n.querySelector(`a[href="#${e.target.id}"]`);if(a)a.classList.add('itt')}),{rootMargin:'-15% 0px -80% 0px'});
L.forEach(a=>o.observe(a));
"""


def betucss():
    from fontTools import subset
    from fontTools.ttLib import TTFont

    ki = ""
    U = [*range(0x20, 0x180), 0x2018, 0x2019, 0x201C, 0x201D, 0x201E, 0x2013, 0x2014, 0x2026, 0xA0, 0x2BC, 0x160, 0x161, 0xD7]
    for f, n, w, st in (
        ("Alegreya-Regular", "Alegreya", 400, "normal"),
        ("Alegreya-Italic", "Alegreya", 400, "italic"),
        ("Alegreya-Bold", "Alegreya", 700, "normal"),
        ("AlegreyaSans-Regular", "Alegreya Sans", 400, "normal"),
        ("AlegreyaSans-Bold", "Alegreya Sans", 700, "normal"),
        ("AlegreyaSans-Italic", "Alegreya Sans", 400, "italic"),
    ):
        t = TTFont(f"{GY}/04_FORRAS/betuk/{f}.ttf")
        o = subset.Options(layout_features=["kern", "liga", "lnum", "mark", "mkmk"], flavor="woff2")
        s = subset.Subsetter(o)
        s.populate(unicodes=U)
        s.subset(t)
        t.flavor = "woff2"
        b = io.BytesIO()
        t.save(b)
        ki += f"@font-face{{font-family:'{n}';font-weight:{w};font-style:{st};font-display:swap;src:url({b64(b.getvalue(), 'font/woff2')}) format('woff2')}}"
    return ki


def fhtml():
    e, fej, fug = beolvas()
    J = fotoadat()
    veg = [("I", "Tételek jegyzéke"), ("J", "Források"), ("K", "Képjegyzék"), ("L", "Név- és tárgymutató")]
    nav, m = ["<ol>"], []

    def cikk(i, cim, test, elo=""):
        q = html.escape(szep(cim))
        m.append(f'<article id="{i}" data-c="{q}">{elo}<h2>{q}</h2>{test}</article>')

    for i, x in enumerate(e):
        nav.append(f'<li><a href="#elo{i}">{szep(x["cim"])}</a></li>')
        cikk(f"elo{i}", x["cim"], "".join(hblokk(b, J) for b in x["blokk"]))
    nav.append("</ol>")
    for i, (a, b, k) in enumerate(RESZEK):
        v = RESZEK[i + 1][2] if i < 4 else 99
        nav.append(f"<h2>{a}: {b}</h2><ol>")
        m.append(f'<section class="resz" style="--c:{HSZIN[SZIN[i]] if SZIN[i] != "okker" else "#946411"}">{hpalca(i + 1, "#f6efe1")}<p class="sans">{a}</p><h2>{b}</h2></section>')
        for x in fej:
            if k <= int(x["fej"]) < v:
                nav.append(f'<li><a href="#fej{x["fej"]}"><span>{x["fej"]}</span>{hsor(x["cim"])}</a></li>')
                cikk(f"fej{x['fej']}", x["cim"], f'<p class="lead">{hsor(x["lead"])}</p>' + "".join(hblokk(y, J) for y in x["blokk"]), hpalca(int(x["fej"])) + f'<p class="sz">{x["fej"]}. fejezet</p>')
        nav.append("</ol>")
    nav.append("<h2>Függelék</h2><ol>")
    for x in fug:
        nav.append(f'<li><a href="#fug{x["fej"]}"><span>{x["fej"]}</span>{hsor(x["cim"])}</a></li>')
        cikk(f"fug{x['fej']}", x["cim"], f'<p class="lead">{hsor(x["lead"])}</p>' + "".join(hblokk(y, J) for y in x["blokk"]), f'<p class="sz">{x["fej"]} függelék</p>')
    te_ = "".join(
        f'<div class="biz"><div class="fk {k}"><h4>{n}</h4><ol>{"".join(f"<li><span>{a}</span> {hsor(b)}</li>" for _, _, G in tetelek(fej) for a, b in G[i])}</ol></div></div>'
        for i, (n, k) in enumerate((("Biztos", "bz"), ("Valószínű", "vz"), ("Nyitott", "ny")))
    )
    fo_ = (
        '<ul class="reg">'
        + "".join(f'<li id="f{FSZAM[k]}"><b>{FSZAM[k]}.</b> {hsor(F[k])}</li>' for k in FKULCS)
        + "</ul><h3>Amit még érdemes elolvasni</h3>"
        + "".join(f"<p>{hsor(x)}</p>" for x in AJANLOTT)
    )
    ke_ = (
        '<p class="lead">A fényképek a Wikimedia Commons gyűjteményéből valók, a megadott licenccel. A méretüket igazítottuk, a tartalmukon nem változtattunk.</p><ul class="reg">'
        + "".join(
            f'<li><b><a href="#k{b[4]}">{b[4]}</a></b> {html.escape(szep(J[b[2]]["cim"]))}, {html.escape(J[b[2]]["szerzo"])}, {J[b[2]]["lic"]}. <a href="{html.escape(J[b[2]]["lap"])}">Commons-oldal</a></li>'
            for x in fej
            for b in x["blokk"]
            if b[0] == "kep" and b[1] == "F"
        )
        + "</ul><p>A térképek alapja: Natural Earth, közkincs. Betűtípus: Alegreya, Juan Pablo del Peral; a cherokee jelek: Noto Sans Cherokee. Mindkettő SIL Open Font License.</p>"
    )
    sz = {x["fej"]: re.sub(r"\s+", " ", " ".join(str(b) for b in x["blokk"]) + x["lead"]).replace("\\'", "'") for x in [*fej, *fug]}
    ne_ = (
        '<ul class="reg">'
        + "".join(f"<li>{html.escape(szep(n))}: " + ", ".join(f'<a href="#{"fej" if k.isdigit() else "fug"}{k}">{k}</a>' for k, s in sz.items() if re.search(p, s)) + "</li>" for n, p in NEVEK)
        + "</ul>"
    )
    for (a, b), t in zip(veg, (te_, fo_, ke_, ne_), strict=True):
        nav.append(f'<li><a href="#fug{a}"><span>{a}</span>{b}</a></li>')
        cikk(f"fug{a}", b, t, f'<p class="sz">{a} függelék</p>')
    nav.append("</ol>")
    cim = f"{CIM}: {ALCIM.lower()}"
    t = f'<!DOCTYPE html>\n<html lang="hu"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>{CIM}</title><meta name="author" content="{SZERZO}"><meta name="description" content="{html.escape(cim)}"><style>{betucss()}{CSS}</style></head><body>'
    t += f'<header class="bor" style="background-image:url({hkep("/03_KEPEK_RENDEREK/kesz/boritokep.jpg", 1900, 82)})"><p>{SZERZO}</p><h1>{CIM}</h1><p>{ALCIM}</p><p class="sans" style="margin-top:1.4rem;font-size:1.05rem">Minősítés: doktrína</p></header>'
    t += f'<div class="sav"><button id="tb" aria-expanded="false" aria-controls="tart">Tartalom</button><b id="hol">{CIM}</b><button id="mb">Sötét</button></div>'
    t += f'<div class="lap"><nav id="tart" aria-label="Tartalom">{"".join(nav)}</nav><main>{"".join(m)}</main></div><dialog aria-label="Nagyított kép"><img src="data:," alt=""></dialog><script>{JS}</script></body></html>'
    ut = f"{GY}/00_KESZ_KONYV/{FNEV}.html"
    with open(ut, "w", encoding="utf-8") as f:
        f.write(t)
    print("HTML:", round(os.path.getsize(ut) / 1e6, 1), "MB")


if __name__ == "__main__":
    mit = sys.argv[1] if len(sys.argv) > 1 else "minden"
    if mit in ("pdf", "minden"):
        pdf()
    if mit in ("html", "minden"):
        fhtml()
    print("HIÁNYZÓ KÉPEK:", len(HIANY), sorted(HIANY))
