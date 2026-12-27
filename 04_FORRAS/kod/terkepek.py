"""Térképek Natural Earth (közkincs) partvonalból, Lambert-féle területtartó vetületben."""

import json
import math
import os
from functools import cache
from pathlib import Path

from svg import BARNA, HKEK, HOKKER, HVOROS, HZOLD, KEK, OKKER, PAPIR, SZURKE, TINTA, VOROS, ZOLD, S, n2

WEB = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../05_KUTATAS/web")


@cache
def adat(f):
    return json.loads(Path(f"{WEB}/{f}").read_text(encoding="utf-8"))["features"]


def gyuruk(q):
    c = q["coordinates"]
    return {"Polygon": lambda: c, "MultiPolygon": lambda: [r for p in c for r in p], "LineString": lambda: [c], "MultiLineString": lambda: c}[q["type"]]()


class Terkep:
    """kozep: a vetület középpontja; bal, fent, km: a lap bal felső sarka és szélessége a vetületben."""

    def __init__(s, bal, fent, km, h, kozep=(-98, 42), w=126, hatar=True):
        s.lo0, s.la0 = math.radians(kozep[0]), math.radians(kozep[1])
        s.bal, s.fent, s.k = bal, fent, w / km
        s.w, s.h = w, h
        s.s = S(w, h, HKEK)
        s.s.kivag(0, 0, w, h)
        s.reteg("ne_10m_land.json", PAPIR, "#8b9ea0", 0.18)
        if hatar:
            s.reteg("ne_50m_adm0.json", None, "#b3a794", 0.25, "1.2 0.9")

    def p(s, lo, la):
        a, b = math.radians(lo) - s.lo0, math.radians(la)
        c = 1 + math.sin(s.la0) * math.sin(b) + math.cos(s.la0) * math.cos(b) * math.cos(a)
        q = 6371 * math.sqrt(2 / max(c, 1e-6))
        x = q * math.cos(b) * math.sin(a)
        y = q * (math.cos(s.la0) * math.sin(b) - math.sin(s.la0) * math.cos(b) * math.cos(a))
        return (x - s.bal) * s.k, (s.fent - y) * s.k

    def reteg(s, f, fill=None, st=None, lw=0.2, dash=None, szuro=None):
        d = ""
        for x in adat(f):
            if not x["geometry"] or szuro and not szuro(x["properties"]):
                continue
            for r in gyuruk(x["geometry"]):
                P = [s.p(*a[:2]) for a in r]
                if not any(-5 < a < s.w + 5 and -5 < b < s.h + 5 for a, b in P):
                    continue
                ki = []
                for a in P:
                    kint = not (-20 < a[0] < s.w + 20 and -20 < a[1] < s.h + 20)
                    if not ki or math.hypot(a[0] - ki[-1][0], a[1] - ki[-1][1]) > (12 if kint else 0.22):
                        ki.append(a)
                if len(ki) > 2 or not fill and len(ki) > 1:
                    d += "M" + "L".join(f"{n2(round(a, 2))} {n2(round(b, 2))}" for a, b in ki) + ("Z" if fill else "")
        s.s.path(d, fill, st, lw, dash)

    def folt(s, P, fill, op=0.55, st=None):
        """Lágy szélű terület sokszögpontokból (Catmull-Rom görbe)."""
        q = [s.p(*a) for a in P]
        n = len(q)
        d = f"M{n2(q[0][0])} {n2(q[0][1])}"
        for i in range(n):
            a, b, c, e = q[i - 1], q[i], q[(i + 1) % n], q[(i + 2) % n]
            d += f"C{n2(b[0] + (c[0] - a[0]) / 6)} {n2(b[1] + (c[1] - a[1]) / 6)} {n2(c[0] - (e[0] - b[0]) / 6)} {n2(c[1] - (e[1] - b[1]) / 6)} {n2(c[0])} {n2(c[1])}"
        s.s.path(d + "Z", fill, st, 0.3, op=op)

    def ir(s, lo, la, t, sz=8, szin=TINTA, f="M", al="c", rot=0, halo=PAPIR):
        x, y = s.p(lo, la)
        for i, q in enumerate(t.split("|")):
            s.s.txt(x, y + i * sz * 0.42, q, sz, f, al, szin, rot, halo)

    def pontok(s, L, szin=VOROS, sz=8, r=0.95):
        """(név, lon, lat, igazítás, dx, dy)"""
        for n, lo, la, al, dx, dy in L:
            x, y = s.p(lo, la)
            s.s.circ(x, y, r, szin, PAPIR, 0.25)
            s.s.txt(x + (1.8 if al == "l" else -1.8 if al == "r" else 0) + dx, y + 1 + dy, n, sz, "M", al, halo=PAPIR)

    def ut(s, P, szin=VOROS, lw=0.9, dash=None, hd=2.6):
        q = [s.p(*a) for a in P]
        d = f"M{n2(q[0][0])} {n2(q[0][1])}"
        for i in range(len(q) - 1):
            a, b, c, e = q[max(i - 1, 0)], q[i], q[i + 1], q[min(i + 2, len(q) - 1)]
            d += f"C{n2(b[0] + (c[0] - a[0]) / 6)} {n2(b[1] + (c[1] - a[1]) / 6)} {n2(c[0] - (e[0] - b[0]) / 6)} {n2(c[1] - (e[1] - b[1]) / 6)} {n2(c[0])} {n2(c[1])}"
        s.s.path(d, None, szin, lw, dash)
        if hd:
            (x1, y1), (x2, y2) = q[-2], q[-1]
            a = math.atan2(y2 - y1, x2 - x1)
            z = (x2 + hd * 0.6 * math.cos(a), y2 + hd * 0.6 * math.sin(a))
            s.s.poly([z] + [(z[0] - hd * math.cos(a + t), z[1] - hd * math.sin(a + t)) for t in (0.45, -0.45)], szin)

    def lepték(s, x, y, km):
        q = km * s.k
        s.s.line(x, y, x + q, y, TINTA, 0.45)
        for a in (x, x + q):
            s.s.line(a, y - 0.8, a, y + 0.8, TINTA, 0.45)
        s.s.txt(x + q / 2, y - 1.4, f"{km:,} km".replace(",", " "), 7.5, "R", "c", halo=HKEK)


def kultura():
    t = Terkep(-3650, 3900, 7000, 118, (-98, 45))
    F = [
        (
            "sarkvidék",
            SZURKE,
            [(-167, 66), (-156, 71), (-128, 69.5), (-108, 68), (-95, 67), (-93, 60), (-86, 65), (-80, 70), (-78, 62.5), (-70, 61), (-60, 56), (-66, 66), (-82, 74), (-120, 74), (-150, 72)],
        ),
        (
            "szubarktikum",
            KEK,
            [
                (-160, 64),
                (-140, 66.5),
                (-120, 66.5),
                (-98, 63),
                (-94, 58),
                (-78, 55),
                (-76, 59.5),
                (-63, 55),
                (-58, 52),
                (-66, 49),
                (-82, 48.5),
                (-94, 51),
                (-110, 54.5),
                (-122, 54),
                (-133, 60),
                (-152, 61),
            ],
        ),
        ("északnyugati part", ZOLD, [(-146, 60.5), (-137, 60), (-130, 56), (-126, 52), (-122, 48.5), (-122.5, 43), (-124.5, 41.5), (-125, 48), (-132, 53), (-137, 58)]),
        ("Kalifornia", OKKER, [(-124, 41.8), (-120.5, 41.5), (-120, 38.5), (-117, 35), (-115.5, 32.5), (-117.2, 32.6), (-120.7, 34.5), (-123.8, 39)]),
        ("nagy medence|és fennsík", BARNA, [(-121.5, 52), (-116, 50), (-113, 46), (-110, 43), (-108, 40), (-112, 37), (-117.5, 36), (-119.5, 39), (-120.5, 43), (-121.5, 47)]),
        ("Délnyugat", VOROS, [(-113.5, 37), (-107, 38), (-104, 36), (-104, 32), (-107, 29), (-112, 29.5), (-115, 32.5)]),
        ("síkság", OKKER, [(-113.5, 53), (-101, 51.5), (-97, 48), (-95.5, 42), (-95, 37), (-97, 31), (-100, 28.5), (-103, 32), (-103.5, 36.5), (-106, 40), (-109, 44), (-112.5, 47.5)]),
        ("Északkelet", KEK, [(-94, 48.5), (-84, 47.5), (-75, 47), (-64, 47.5), (-62, 45.5), (-70, 42), (-75, 38), (-82, 37.5), (-89, 38), (-93, 42)]),
        ("Délkelet", ZOLD, [(-94.5, 36), (-86, 37.3), (-77, 36.8), (-77, 34.3), (-81, 31), (-80.5, 26), (-82.5, 28.5), (-85, 30.2), (-91, 29.8), (-95, 30)]),
    ]
    for _, c, P in F:
        t.folt(P, c, 0.3)
    for n, lo, la in (
        ("SARKVIDÉK", -107, 70.5),
        ("SZUBARKTIKUM", -111, 60.5),
        ("SÍKSÁG", -101.5, 45.7),
        ("ÉSZAKKELET", -78, 44.6),
        ("DÉLKELET", -86, 34.6),
        ("DÉLNYUGAT", -108.6, 31.4),
        ("NAGY MEDENCE", -114.6, 42.6),
    ):
        t.ir(lo, la, n, 7.6, TINTA, "B")
    t.ir(-135.5, 51.3, "ÉSZAKNYUGATI|PART", 7.6, TINTA, "B", halo=HKEK)
    t.ir(-126.5, 36.8, "KALIFORNIA", 7.6, TINTA, "B", halo=HKEK)
    for n, lo, la in (
        ("inuit", -90, 65.5),
        ("krí", -86, 52.8),
        ("dene", -122, 63.3),
        ("tlingit", -137.5, 58.2),
        ("haida", -134.8, 53.6),
        ("yurok", -121.6, 39.4),
        ("feketeláb", -111.5, 49),
        ("lakota", -101.5, 43.6),
        ("cheyenne", -103.2, 40.6),
        ("comanche", -100, 34.6),
        ("nez perce", -117, 46.2),
        ("shoshone", -114, 39.7),
        ("navahó", -109.7, 36.2),
        ("hopi, pueblo", -107.8, 34.4),
        ("ojibwe", -88.5, 47.2),
        ("haudenosaunee", -76.5, 42.7),
        ("lenape", -75.6, 40.2),
        ("shawnee", -84, 39.4),
        ("cherokee", -83, 35.8),
        ("creek", -86, 32.6),
        ("choctaw", -90, 32.4),
        ("seminole", -81.6, 28),
    ):
        t.ir(lo, la, n, 7.4, "#3b2f28", "I")
    t.lepték(6, t.h - 5, 1000)
    t.s.vege()
    return t.s


def beringia():
    t = Terkep(-5300, 4300, 9200, 116, (-118, 50), hatar=False)
    s = t.s
    # Beringia: a mai sekély tenger helyén
    t.folt([(-187, 69), (-170, 71.5), (-152, 71.5), (-146, 69), (-150, 61), (-163, 57), (-172, 60), (-181, 62.5)], OKKER, 0.45)
    # jégtakaró (vázlat)
    t.folt(
        [
            (-141, 61),
            (-136, 68.5),
            (-124, 71),
            (-100, 75),
            (-78, 76),
            (-62, 68),
            (-53, 52),
            (-62, 45),
            (-73, 41),
            (-83, 40),
            (-92, 42.5),
            (-97, 43.5),
            (-101, 47),
            (-112, 49),
            (-122, 47.5),
            (-126, 50),
            (-132, 54.5),
        ],
        "#ffffff",
        0.85,
        "#9fb8c4",
    )
    t.ut([(-178, 65), (-165, 63), (-156, 57.5), (-146, 58.5), (-137, 56.5), (-131.5, 51.5), (-127, 46), (-125.5, 40), (-121.5, 34), (-116, 29), (-110, 22.5)], VOROS, 1.1, "2.4 1.4")
    t.ut([(-140, 65.5), (-130, 65), (-122, 60), (-115.5, 54), (-111, 48.5), (-106, 43)], SZURKE, 0.8, "0.8 1.3")
    t.ir(-167, 66.7, "BERINGIA", 9, BARNA, "B", halo=None)
    t.ir(-90, 60, "JÉGTAKARÓ", 11, "#6d8b99", "B", halo=None)
    t.ir(-90, 57.2, "20 ezer évvel ezelőtt", 8, "#6d8b99", "I", halo=None)
    t.pontok(
        [
            ("White Sands", -106.3, 32.8, "r", 0, 0),
            ("Paisley", -120.5, 42.7, "l", 0, 0),
            ("Buttermilk Creek", -97.5, 30.9, "l", 0, 0),
            ("Anzick", -110.7, 46, "l", 0, -0.6),
            ("Meadowcroft", -80.5, 40.3, "r", 0, 2.6),
        ],
        TINTA,
    )
    t.ir(-146, 49.5, "parti út", 8.5, VOROS, "B", halo=HKEK)
    t.ir(-121.5, 66.4, "folyosó, később nyílt meg", 7.8, "#4b433c", "I", halo="#ffffff")
    t.lepték(7, t.h - 5, 1000)
    s.vege()
    return s


def lo():
    t = Terkep(-2700, 1900, 4700, 112, (-100, 41))
    t.reteg("ne_rivers.json", None, "#9cbccb", 0.3)
    t.folt([(-106.6, 36.5), (-104, 38), (-100, 41), (-101, 43.5), (-107, 43.5), (-110.5, 42), (-109, 38.5)], OKKER, 0.35)
    U = [
        ([(-106, 35.7), (-108.5, 39), (-111.5, 42.5), (-114, 45.5), (-117, 47)], "shoshone, nez perce|1690-1730", -118.8, 44.2),
        ([(-114, 45.5), (-112, 48), (-110, 50.5)], "feketeláb|1730 körül", -106.5, 51.8),
        ([(-105.6, 36), (-102.5, 38), (-99.5, 41)], "pawnee|1700 körül", -96.2, 41.6),
        ([(-99.5, 41), (-99.8, 44), (-100.6, 47)], "mandan, lakota|1740 körül", -96.6, 47.4),
        ([(-105.5, 35.3), (-102, 34), (-98.5, 33.5)], "comanche|1700 körül", -98, 31.4),
        ([(-98.5, 33.5), (-95, 34.5), (-91.5, 34)], "", 0, 0),
    ]
    for P, n, a, b in U:
        t.ut(P, VOROS, 0.9)
        if n:
            t.ir(a, b, n, 7.8, TINTA, "M")
    t.ut([(-106.3, 31.5), (-106.6, 33.5), (-106, 35.5)], BARNA, 1.3)
    t.pontok([("Santa Fe, 1610", -105.94, 35.69, "r", -0.5, 0)], TINTA)
    t.ir(-107.2, 30, "Mexikó felől|1598", 7.8, BARNA, "I")
    t.ir(-105.2, 42.2, "lovak 1650 előtt|(2023-as vizsgálat)", 7.8, "#7a5208", "B", halo=None)
    t.lepték(6, t.h - 5, 500)
    t.s.vege()
    return t.s


def kitelepites():
    t = Terkep(-900, 850, 2350, 88, (-92, 34.5))
    t.reteg("ne_rivers.json", None, "#9cbccb", 0.35)
    t.folt([(-100, 37), (-94.6, 37), (-94.5, 33.7), (-97, 33.8), (-100, 34.5)], OKKER, 0.4)
    H = [
        (
            "cherokee",
            [(-85, 35), (-84, 36.2), (-86.8, 36.4), (-89, 37.3), (-91.5, 37.5), (-94, 36.4), (-95, 35.9)],
            VOROS,
            [(-86, 35.2), (-83.5, 35.6), (-83.2, 34.3), (-85, 33.9), (-86.3, 34.4)],
            -84.7,
            34.6,
        ),
        ("creek", [(-85.5, 32.6), (-88, 34.8), (-90, 35.1), (-92.3, 34.9), (-94.8, 35.5)], ZOLD, [(-87.3, 33.4), (-85, 33.3), (-84.9, 31.8), (-87, 31.6)], -86, 32.4),
        ("choctaw", [(-89.5, 32.7), (-91, 32.4), (-92.2, 33.6), (-94.3, 34.2)], KEK, [(-90.7, 33.6), (-88.3, 33.5), (-88.4, 31.6), (-90.6, 31.9)], -89.5, 32.3),
        ("chickasaw", [(-89, 34.4), (-90.2, 35), (-92.3, 34.5), (-94.2, 34.6), (-96, 34.3)], BARNA, [(-90, 35.2), (-88, 35.1), (-88.1, 34), (-89.8, 34)], -89, 34.6),
        (
            "seminole",
            [(-82.2, 29), (-85, 28.7), (-89.5, 28.7), (-90.8, 30.5), (-91.8, 33.2), (-93.8, 34.9), (-96.2, 35.1)],
            TINTA,
            [(-83, 29.7), (-81.4, 29.3), (-80.9, 27.2), (-82.2, 27.6)],
            -82,
            28.3,
        ),
    ]
    for _, _, c, F, _, _ in H:
        t.folt(F, c, 0.3)
    for _, P, c, _, _, _ in H:
        t.ut(P, c, 0.95, "2 1.1")
    for n, _, _, _, a, b in H:
        t.ir(a, b, n, 8.6, TINTA, "B")
    t.ir(-97.6, 36, "INDIÁN TERÜLET|a mai Oklahoma", 7.8, "#7a5208", "B", halo=None)
    t.ir(-92, 39.4, "Mississippi", 7.8, "#4f7f95", "I", rot=0)
    t.lepték(6, t.h - 5, 300)
    t.s.vege()
    return t.s


def csatak():
    t = Terkep(-1200, 1150, 2700, 108, (-104, 41))
    t.reteg("ne_rivers.json", None, "#9cbccb", 0.35)
    t.folt([(-104.9, 45.9), (-101, 46), (-99.4, 44.5), (-98.9, 43), (-104, 43)], OKKER, 0.38)
    t.folt([(-104.4, 44.8), (-103.3, 44.6), (-103.2, 43.4), (-104.2, 43.4)], ZOLD, 0.6)
    t.pontok(
        [
            ("Mankato 1862", -94, 44.16, "r", 0, 0),
            ("Sand Creek 1864", -102.5, 38.55, "l", 0, 0),
            ("Fort Laramie 1851, 1868", -104.55, 42.2, "r", 0, 0),
            ("Fort Phil Kearny 1866", -106.8, 44.5, "r", 0, 1.6),
            ("Little Bighorn 1876", -107.43, 45.57, "l", 0, -1.2),
            ("Rosebud 1876", -107, 45.2, "l", 0, 1.2),
            ("Wounded Knee 1890", -102.36, 43.14, "l", 0, 1.2),
            ("Bear Paw 1877", -109.2, 48.4, "l", 0, 0),
            ("Wallowa", -117.5, 45.4, "l", -7, 3.6),
            ("Canyon de Chelly 1864", -109.4, 36.1, "r", 0, -1),
            ("Bosque Redondo", -104.2, 34.5, "l", 0, 0),
            ("Skeleton Canyon 1886", -109, 31.55, "l", 0, 0),
        ],
        VOROS,
        7.8,
    )
    t.ut([(-117.2, 45.3), (-115.5, 46.4), (-114, 45.6), (-111, 44.7), (-109, 45.2), (-108.8, 47), (-109.2, 48)], KEK, 0.9, "2 1.2")
    t.ut([(-109, 36), (-107.5, 35.3), (-104.8, 34.6)], BARNA, 0.9, "2 1.2")
    t.ir(-100.8, 46.7, "a nagy sziú rezervátum, 1868", 7.6, "#7a5208", "I", halo=None)
    t.ir(-103.8, 44, "Fekete-|hegyek", 7.4, "#2f5236", "B", halo=None)
    t.ir(-112.3, 47.2, "a nez perce út", 7.6, KEK, "I")
    t.lepték(6, t.h - 5, 300)
    t.s.vege()
    return t.s


def csinyek():
    t = Terkep(-3300, 2600, 6000, 100, (-98, 45))
    for x, a, b, k, c in (
        ("Holló", -136, 56.5, "tlingit, haida", TINTA),
        ("Prérifarkas", -117, 45.5, "nez perce, navahó, pajút", OKKER),
        ("Iktómi, a pók", -101, 45.5, "lakota", VOROS),
        ("Nanabozho", -88, 48.8, "ojibwe, félig szellem", KEK),
        ("Glooscap", -71.5, 45, "mikmak, abenaki hős", ZOLD),
        ("Nyúl", -85, 34, "cherokee, creek", BARNA),
        ("Wisakedjak", -97, 55.5, "krí", KEK),
        ("Napi, az öreg", -112, 51, "feketeláb", SZURKE),
    ):
        X, Y = t.p(a, b)
        w = max(t.s.szel(x, 9, "B"), t.s.szel(k, 7.6, "I")) + 4
        t.s.rect(X - w / 2, Y - 4.6, w, 9, PAPIR, c, 0.45, 1.2)
        t.s.txt(X, Y - 0.6, x, 9, "B", "c", c if c != OKKER else "#8a5c0d")
        t.s.txt(X, Y + 3, k, 7.6, "I", "c")
    t.s.vege()
    return t.s


RAJZ = {"kultura": kultura, "beringia": beringia, "lo": lo, "kitelepites": kitelepites, "csatak": csatak, "csinyek": csinyek}
_ = HVOROS, HZOLD, HOKKER
