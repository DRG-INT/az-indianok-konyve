"""A könyv ábrái. Futtatás: rajz.py [név...]"""

import math
import os
import sys

from svg import BARNA, HAL, HKEK, HOKKER, HVOROS, HZOLD, KEK, KO, OKKER, PAPIR, SZURKE, TINTA, VOROS, ZOLD, S, n2
from terkepek import RAJZ

KI = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../02_ILLUSZTRACIOK")
W = 126
SOKKER = "#8a5c0d"


def ab(f):
    RAJZ[f.__name__] = f
    return f


def doboz(s, x, y, w, h, t, sz=8.5, f="M", fill=PAPIR, st=TINTA, szin=TINTA, r=1.2, lw=0.3):
    s.rect(x, y, w, h, fill, st, lw, r)
    L = t.split("|")
    m = sz * 25.4 / 72 * 1.18
    for i, q in enumerate(L):
        s.txt(x + w / 2, y + h / 2 + (i - (len(L) - 1) / 2) * m + sz * 0.115, q, sz, f, "c", szin)


def ember(s, x, y, h, szin=TINTA):
    """Álló alak léptéknek, talppontja (x, y)."""
    s.circ(x, y - h * 0.9, h * 0.095, szin)
    s.path(
        f"M{n2(x - h * 0.13)} {n2(y - h * 0.78)}H{n2(x + h * 0.13)}L{n2(x + h * 0.1)} {n2(y - h * 0.42)}L{n2(x + h * 0.09)} {n2(y)}H{n2(x + h * 0.02)}L{n2(x)} {n2(y - h * 0.4)}L{n2(x - h * 0.02)} {n2(y)}H{n2(x - h * 0.09)}L{n2(x - h * 0.1)} {n2(y - h * 0.42)}Z",
        szin,
    )


def szamjegy(v):
    return f"{v:,}".replace(",", " ")


@ab
def nepszam():
    s = S(W, 58)
    s.txt(0, 4, "Egyesült Államok, 2020", 9.5, "B", "l", VOROS)
    s.txt(0, 32, "Kanada, 2021", 9.5, "B", "l", KEK)
    k = 112 / 9.7
    a = 3.7 * k
    s.rect(0, 7, a, 9, VOROS)
    s.rect(a + 0.5, 7, 9.7 * k - a - 0.5, 9, HVOROS)
    s.txt(2, 12.8, "3,7 millió", 9.5, "B", "l", PAPIR)
    s.txt(a + 3, 12.8, "további 6 millió", 9.5, "B")
    s.txt(0, 20.5, "csak ezt jelölte meg", 8.5)
    s.txt(a + 3, 20.5, "mást is megjelölt mellette", 8.5)
    x = 0
    for _, v, c, _sz in (("első nemzetek", 1.048, KEK, PAPIR), ("métis", 0.624, ZOLD, PAPIR), ("inuit", 0.0705, OKKER, TINTA)):
        w = v * k
        s.rect(x, 35, max(w - 0.5, 0.6), 9, c)
        x += w
    s.txt(1.2, 40.8, "1,05 m.", 8.5, "B", "l", PAPIR)
    s.txt(13.4, 40.8, "0,62", 8, "B", "l", PAPIR)
    for i, (n, c) in enumerate((("első nemzetek: 1 048 405", KEK), ("métis: 624 220", ZOLD), ("inuit: 70 545", OKKER))):
        s.rect(0 + i * 44, 48.6, 3, 3, c)
        s.txt(4.6 + i * 44, 51.3, n, 8.8)
    s.txt(26, 40.8, "összesen 1,8 millió, a két sáv azonos léptékű", 8.5, "I")
    return s


@ab
def szuveren():
    s = S(W, 60)
    doboz(s, 40, 2, 46, 13, "szövetségi kormány|Washington", 9.5, "M", HKEK, KEK)
    doboz(s, 2, 40, 46, 13, "őslakos nemzet|575 kormány", 9.5, "M", HVOROS, VOROS)
    doboz(s, 78, 40, 46, 13, "tagállam|50 kormány", 9.5, "M", HOKKER, OKKER)
    s.nyil(47, 16, 26, 38.5, VOROS, 0.6)
    s.nyil(31, 38.5, 52, 16, VOROS, 0.6)
    s.nyil(79, 16, 100, 38.5, OKKER, 0.6)
    s.line(50, 46.5, 76, 46.5, SZURKE, 0.6, "1.6 1.3")
    s.txt(33, 24, "szerződések", 8.8, "I", "r")
    s.txt(33, 28, "kormány és kormány közt", 8.8, "I", "r")
    s.txt(93, 24, "alkotmány", 8.8, "I")
    s.txt(63, 44, "nincs alárendelve", 8.4, "I", "c")
    s.txt(63, 51, "tárgyalnak", 8.4, "I", "c")
    s.txt(25, 57.6, "saját törvény, bíróság, polgárság", 8.4, "R", "c")
    return s


@ab
def korai():
    s = S(W, 82)

    def x(e):
        return 44 + (24 - e) * 80 / 13

    s.rect(x(24), 6, x(14.8) - x(24), 62, HKEK)
    s.txt((x(24) + x(14.8)) / 2, 10.5, "a belső folyosót jég zárja", 8.5, "I", "c", KEK)
    L = [
        ("White Sands, Új-Mexikó", 23, 21, VOROS, "lábnyomok"),
        ("Paisley-barlangok, Oregon", 14.4, 14.0, VOROS, ""),
        ("Buttermilk Creek, Texas", 15.5, 13.5, VOROS, ""),
        ("Monte Verde, Chile", 14.6, 14.2, VOROS, ""),
        ("clovisi lándzsahegyek", 13.05, 12.75, TINTA, ""),
        ("Anzick, Montana", 12.9, 12.6, TINTA, "gyermeksír, DNS"),
    ]
    for i, (n, a, b, c, m) in enumerate(L):
        y = 18 + i * 8.6
        s.txt(41, y + 1, n, 8.8, "M", "r")
        s.line(44, y, 124, y, KO, 0.15)
        s.rect(x(a), y - 1.7, max(x(b) - x(a), 1.2), 3.4, c, r=0.5)
        if m:
            s.txt(x(b) + 2.2 if a > 20 else x(a) - 1.5, y + 1, m, 8, "I", "l" if a > 20 else "r")
    for e in range(24, 10, -2):
        s.line(x(e), 68, x(e), 69.4, TINTA, 0.3)
        s.txt(x(e), 73.5, str(e), 8.5, "R", "c")
    s.line(44, 68, 124, 68, TINTA, 0.35)
    s.txt(84, 78.6, "ezer évvel ezelőtt", 8.8, "I", "c")
    return s


@ab
def nover():
    s = S(W, 76)
    s.rect(0, 58, W, 18, "#c9a57b")
    s.path("M22 58Q40 44 63 44Q86 44 104 58Z", "#a87d50")
    for x, h in ((52, 38), (63, 41), (74, 37)):
        yb = 45
        s.path(f"M{x} {yb}V{yb - h}", None, "#6c8c4a", 1.1)
        for i in range(6):
            y = yb - 5 - i * 5.3
            d = 1 if i % 2 else -1
            s.path(f"M{x} {y}Q{x + d * 5} {n2(y - 6)} {x + d * 10} {n2(y + 1)}Q{x + d * 4.5} {n2(y - 3)} {x} {n2(y + 1.6)}Z", ZOLD)
        s.path(f"M{x} {yb - h}l-2 -3M{x} {yb - h}l0 -3.6M{x} {yb - h}l2 -3", None, OKKER, 0.45)
        s.circ(x + 1.7, yb - h * 0.52, 1.1, OKKER, SOKKER, 0.2, ry=3)
        d = f"M{x - 1.6} {yb}"
        for i in range(8):
            d += f"Q{x + (3.2 if i % 2 else -3.2)} {n2(yb - 2 - i * 4)} {x} {n2(yb - 4 - i * 4)}"
        s.path(d, None, VOROS, 0.45)
        for i in range(3):
            s.path(f"M{x + 1.2} {n2(yb - 9 - i * 8)}q2.6 1 2 4.6", None, VOROS, 0.8)
    for x, y in ((30, 55), (39, 50), (87, 50), (96, 55), (47, 47.5), (80, 47.5)):
        s.path(f"M{x - 5} {y}Q{x - 4} {y - 5} {x} {y - 3.4}Q{x + 4} {y - 5} {x + 5} {y}Q{x} {y + 2} {x - 5} {y}Z", "#5e8a55", "#38563a", 0.25)
    for x, y in ((34, 55.6), (92, 55.4)):
        s.circ(x, y, 3.2, "#d88524", "#8d4f10", 0.3, ry=2.3)
        s.path(f"M{x} {y - 2.3}V{y + 2.3}M{x - 1.6} {y - 2}Q{x - 2.3} {y} {x - 1.6} {y + 2}M{x + 1.6} {y - 2}Q{x + 2.3} {y} {x + 1.6} {y + 2}", None, "#8d4f10", 0.2)
    for x in (52, 63, 74):
        for a in (-1, 0, 1):
            s.path(f"M{x} 45q{a * 3} 5 {a * 5} 10", None, "#6b4a2b", 0.3)
        for a in (-2.4, 2.8):
            s.circ(x + a, 51, 0.7, HVOROS, VOROS, 0.2)
    for t, u, tx, ty, al, _px, _py in (
        ("kukorica", "karó a babnak, keményítő", 2, 12, "l", 48, 20),
        ("bab", "a gyökere nitrogént köt meg", 124, 12, "r", 78, 27),
        ("tök", "árnyékol, nem hagyja a gyomot", 2, 37, "l", 29, 51),
    ):
        s.txt(tx, ty, t, 11, "B", al, VOROS)
        s.txt(tx, ty + 4.3, u, 8.8, "R", al)
    s.line(21, 11, 47, 14, SZURKE, 0.3)
    s.line(112, 18.5, 77, 25, SZURKE, 0.3)
    s.line(14, 43, 28, 50, SZURKE, 0.3)
    s.txt(63, 65, "halom: laza, meleg föld", 8.8, "I", "c", PAPIR)
    s.txt(63, 71.5, "gyökérgümők a bab tövén", 8.8, "I", "c", PAPIR)
    return s


@ab
def halmok():
    s = S(W, 59)
    k = 0.27  # mm/m
    B = 47
    s.line(0, B, W, B, TINTA, 0.4)
    cx = 72
    s.poly([(cx - 115 * k, B), (cx, B - 147 * k), (cx + 115 * k, B)], None, SZURKE, 0.4, dash="1.4 1.1")
    s.txt(cx + 12, B - 147 * k + 13.6, "Nagy Piramis, Gíza", 8.8, "I")
    s.txt(cx + 15.2, B - 147 * k + 17.8, "230 m széles, 147 m magas", 8, "R")
    a = 291 * k / 2
    s.poly([(cx - a, B), (cx - a + 5, B - 10 * k * 1.1), (cx - a + 15, B - 10 * k * 1.1), (cx - a + 22, B - 30 * k), (cx + a - 12, B - 30 * k), (cx + a, B)], "#a87d50", BARNA, 0.35)
    s.txt(cx + 5, B - 2.4, "Szerzetesek halma, Cahokia: 291 m, 30 m", 8.8, "B", "c", PAPIR)
    s.txt(cx, 52, "azonos léptékben, magasság a szélességgel arányosan", 8.2, "I", "c", SZURKE)
    # kisebb halmok a széleken
    s.poly([(0.4, 12), (11, 12 - 22 * k), (19, 12 - 22 * k), (30, 12 - 9 * k), (0.4 + 216 * k, 12)], "#a87d50", BARNA, 0.35)
    s.line(0, 12, 61, 12, TINTA, 0.3)
    s.txt(0.4, 16.4, "Poverty Point, A halom: 216 m, 22 m", 8.6, "M")
    x = 101.5
    s.path(f"M{x} 12Q{x + 4} {n2(12 - 40 * k)} {x + 12} {n2(12 - 20 * k)}Q{x + 20} {n2(12 - 10 * k)} {x + 24.3} 12Z", "#a87d50", BARNA, 0.35)
    s.line(x - 2, 12, 126, 12, TINTA, 0.3)
    s.txt(126, 16.4, "Grave Creek: 90 m, 19 m", 8.6, "M", "r")
    s.line(2, 56, 2 + 100 * k, 56, TINTA, 0.5)
    s.txt(2 + 100 * k + 2, 57, "100 m", 8.4)
    return s


@ab
def cahokia():
    s = S(W, 92, "#e3e6cd")
    s.path("M0 12Q30 4 60 11T126 7V0H0Z", "#a9cad8")
    s.txt(8, 6.5, "Cahokia-patak", 8.4, "I", "l", KEK)
    s.rect(44, 38, 38, 34, "#efe0b9", BARNA, 0.2)
    s.txt(63, 53, "Nagy tér", 10.5, "B", "c")
    s.txt(63, 57.6, "elegyengetve", 8.4, "I", "c")

    def h(x, y, w, d, n=1):
        for i in range(n + 1):
            q = i * 1.1
            s.rect(x - w / 2 + q, y - d / 2 + q, w - 2 * q, d - 2 * q, "#b98f5e" if i == 0 else "#cba878", BARNA, 0.25, 0.4)

    h(63, 25, 22, 19, 3)
    s.rect(59, 34, 8, 2.8, "#cba878", BARNA, 0.2)
    s.txt(63, 20, "", 8)
    s.txt(63, 26, "Szerzetesek", 8.4, "B", "c")
    s.txt(63, 29.4, "halma", 8.4, "B", "c")
    for x, y, r in (
        (40, 42, 5),
        (39, 52, 6),
        (39.5, 64, 5),
        (87, 43, 5),
        (88, 53, 6),
        (87, 65, 5),
        (28, 47, 5),
        (98, 48, 5),
        (27, 62, 4),
        (100, 62, 4),
        (24, 26, 5),
        (35, 23, 4),
        (91, 25, 5),
        (103, 30, 4),
        (45, 82, 4),
    ):
        h(x, y, r, r)
    h(58, 76.5, 7, 6, 1)
    s.circ(68, 76.5, 3.6, "#b98f5e", BARNA, 0.25)
    s.circ(68, 76.5, 2, "#cba878", BARNA, 0.2)
    h(63, 87, 8, 2.6)
    s.txt(69, 88.2, "72-es halom", 8.4, "M")
    P = [(46, 12), (80, 12), (93, 20), (94, 70), (78, 82.5), (48, 82.5), (33.5, 70), (33.5, 20)]
    s.poly(P, None, VOROS, 0.6, dash="0.5 1.1")
    s.txt(96, 77, "cölöpfal", 8.8, "M", "l", VOROS)
    s.txt(96, 81, "tornyokkal", 8.4, "R", "l", VOROS)
    for i in range(24):
        a = i * math.pi / 12
        s.circ(12 + 7.5 * math.cos(a), 42 + 7.5 * math.sin(a), 0.5, VOROS)
    s.circ(12, 42, 0.6, VOROS)
    s.txt(12, 54, "fakör, a napkelte", 8.2, "M", "c")
    s.txt(12, 57.6, "irányaival", 8.2, "M", "c")
    s.nyil(119, 27, 119, 16, TINTA, 0.5, 2.4)
    s.txt(119, 31, "É", 9.5, "B", "c")
    s.line(4, 86, 18, 86, TINTA, 0.5)
    s.txt(11, 84.5, "kb. 200 m", 8.2, "R", "c")
    return s


@ab
def bonito():
    s = S(W, 88)
    cx, cy, R = 63, 72, 62
    s.path(f"M{cx - R} {cy}A{R} {n2(R * 0.98)} 0 0 1 {cx + R} {cy}Z", "#dcb98c", BARNA, 0.5)
    for _j, r in enumerate((56, 50, 44, 38)):
        s.path(f"M{cx - r} {cy}A{r} {n2(r * 0.98)} 0 0 1 {cx + r} {cy}", None, BARNA, 0.4)
    for i in range(1, 40):
        a = math.pi * i / 40
        s.line(cx + 38 * math.cos(a), cy - 38 * 0.98 * math.sin(a), cx + R * math.cos(a), cy - R * 0.98 * math.sin(a), BARNA, 0.3)
    s.path(f"M{cx - 38} {cy}A38 37.2 0 0 1 {cx + 38} {cy}Z", "#f0e1c0", BARNA, 0.4)
    s.rect(cx - R, cy, 2 * R, 5.5, "#dcb98c", BARNA, 0.4)
    for i in range(1, 26):
        s.line(cx - R + i * 124 / 26, cy, cx - R + i * 124 / 26, cy + 5.5, BARNA, 0.3)
    s.rect(cx - 1.2, cy - 37, 2.4, 37, BARNA)
    for x, y, r in ((42, 60, 6), (83, 60, 6.5), (51, 46, 3), (75, 45, 3.2), (36, 47.5, 3), (90, 47, 3), (56, 39, 2.3), (70, 38.6, 2.3)):
        s.circ(x, y, r, "#b56b43", BARNA, 0.35)
        s.circ(x, y, r * 0.72, "#8f4e2d", BARNA, 0.2)
        s.circ(x, y, r * 0.17, OKKER)
    for a in (18, 32, 48, 64, 80, 100, 116, 134, 150, 163):
        q = math.radians(a)
        s.circ(cx + 47 * math.cos(q), cy - 46 * math.sin(q), 2.4, "#b56b43", BARNA, 0.3)
    s.txt(52, 69, "nyugati tér", 8.6, "M", "c")
    s.txt(74.5, 69, "keleti tér", 8.6, "M", "c")
    s.txt(63, 83, "zárt, egyenes déli homlokzat, mintegy 155 méter", 8.8, "I", "c")
    s.nyil(119, 21, 119, 9, TINTA, 0.5, 2.4)
    s.txt(119, 25.4, "É", 9.5, "B", "c")
    s.circ(4, 6, 2, "#b56b43", BARNA, 0.3)
    s.txt(8, 7, "kiva", 8.8, "M")
    s.rect(2, 11, 4, 4, "#dcb98c", BARNA, 0.3)
    s.txt(8, 14.2, "szoba", 8.8, "M")
    return s


@ab
def kiva():
    s = S(W, 70)
    s.rect(0, 16, W, 54, "#d3b48a")
    s.rect(30, 16, 66, 40, "#f3e8cf")
    s.rect(24, 16, 6, 40, "#b98f5e", BARNA, 0.3)
    s.rect(96, 16, 6, 40, "#b98f5e", BARNA, 0.3)
    s.rect(30, 44, 6, 12, "#b98f5e", BARNA, 0.3)
    s.rect(90, 44, 6, 12, "#b98f5e", BARNA, 0.3)
    for x in (30, 90.5):
        s.rect(x, 25, 5.5, 19, "#c79f6d", BARNA, 0.3)
    for i in range(4):
        s.rect(30 + i * 2, 23.4 - i * 1.9, 66 - i * 4, 1.8, "#8a6240", BARNA, 0.2)
    s.rect(24, 13, 34, 4.4, "#b98f5e", BARNA, 0.25)
    s.rect(67, 13, 35, 4.4, "#b98f5e", BARNA, 0.25)
    s.line(60, 5, 66, 56, "#5a3b22", 0.7)
    s.line(64, 5, 70, 56, "#5a3b22", 0.7)
    for i in range(10):
        y = 8 + i * 5
        s.line(60 + (y - 5) * 6 / 51, y, 64 + (y - 5) * 6 / 51, y, "#5a3b22", 0.5)
    s.rect(24, 56, 78, 14, "#b98f5e")
    s.rect(58, 55.4, 9, 2.2, "#3a2a20")
    s.path("M60 55.6Q60 50 62.5 48Q65 51 65 55.6Z", OKKER)
    s.rect(77, 49, 1.6, 7, "#8a6240", BARNA, 0.2)
    s.circ(46, 57, 1.2, "#3a2a20")
    s.path("M118 16V58H102V52H112V16Z", "#f3e8cf", BARNA, 0.3)
    ember(s, 84, 56, 12, SZURKE)
    for t, x, y, px, py, al in (
        ("létra, a tetőnyíláson át", 57, 5.5, 60, 7, "r"),
        ("tűzhely", 57, 64.5, 61, 58, "r"),
        ("szipapu", 41, 64.5, 45.4, 58.4, "r"),
        ("füstterelő fal", 80, 64.5, 78, 56.6, "l"),
        ("pad", 21, 52, 31, 50, "r"),
        ("pillér", 21, 34, 31, 34, "r"),
        ("gerendatető", 21, 22, 32, 22, "r"),
    ):
        s.line(x + (1 if al == "r" else -1), y - 1.2, px, py, TINTA, 0.25)
        s.txt(x, y, t, 8.8, "M", al)
    s.txt(120.5, 36, "szellőző", 8.8, "M", "c", rot=-90)
    return s


@ab
def liga():
    s = S(W, 84)
    cx, cy = 63, 40
    N = [
        ("mohawk", "keleti ajtó", 0, 9, VOROS),
        ("oneida", "ifjabb testvér", 1, 9, KEK),
        ("onondaga", "a tűz őrzője", 2, 14, OKKER),
        ("cayuga", "ifjabb testvér", 3, 10, KEK),
        ("seneca", "nyugati ajtó", 4, 8, VOROS),
    ]
    # hosszúház alaprajzban
    s.path("M6 24Q6 12 18 12H108Q120 12 120 24V52Q120 64 108 64H18Q6 64 6 52Z", "#f0e1c0", BARNA, 0.8)
    s.rect(4.6, 33, 3, 10, PAPIR)
    s.rect(118.4, 33, 3, 10, PAPIR)
    for i, (n, m, _, f, c) in enumerate(reversed(N)):
        x = 17.5 + i * 22.75
        if i:
            s.line(x - 11.4, 13, x - 11.4, 27, KO, 0.35)
            s.line(x - 11.4, 49, x - 11.4, 63, KO, 0.35)
        s.txt(x, 20, n, 10, "B", "c", c if c != OKKER else SOKKER)
        s.txt(x, 24.3, m, 8, "I", "c")
        s.txt(x, 55, f"{f} főnök", 8.6, "R", "c")
        s.circ(x, 38, 1.5, OKKER if n == "onondaga" else KO)
    s.path(f"M{cx - 3} 41.5Q{cx - 3.6} 36 {cx} 31.5Q{cx + 3.6} 36 {cx + 3} 41.5Z", VOROS)
    s.path(f"M{cx - 1.4} 41.5Q{cx - 1.6} 38 {cx} 36Q{cx + 1.6} 38 {cx + 1.4} 41.5Z", OKKER)
    s.txt(cx, 46, "tanácstűz", 8.4, "I", "c")
    s.txt(4, 30, "", 8)
    s.txt(3, 38, "nyugat", 8.8, "I", "c", rot=-90)
    s.txt(124.6, 38, "kelet", 8.8, "I", "c", rot=-90)
    s.txt(0, 6, "A döntés útja:", 9.2, "B", "l", VOROS)
    s.txt(23, 6, "mohawk és seneca, majd oneida és cayuga, végül onondaga megerősíti.", 9)
    s.txt(0, 72, "A főnököt a nemzetséganya jelöli, és ő hívja vissza.", 9)
    s.txt(0, 77, "Ha nincs egyetértés, a kérdés visszakerül, és elölről kezdik.", 9)
    s.txt(0, 82, "A tuscarora 1722-ben a hatodik lett, az oneidák szavával.", 9)
    _ = cy
    return s


@ab
def hosszuhaz():
    s = S(W, 82)
    s.txt(0, 4, "felülnézet", 9, "B", "l", VOROS)
    s.path("M3 13Q3 9 8 9H118Q123 9 123 13V33Q123 37 118 37H8Q3 37 3 33Z", "#f3e8cf", BARNA, 0.9)
    for x in (2, 121):
        s.rect(x, 19, 3, 8, PAPIR)
    for i in range(5):
        x = 13 + i * 20.5
        for y in (10, 29.5):
            s.rect(x, y, 18, 6.5, "#d2ab79", BARNA, 0.3, 0.5)
        s.circ(x + 9, 23, 2, "#e9b04b", VOROS, 0.4)
    s.rect(4, 10, 7.5, 26, "#e6d2ac", BARNA, 0.2)
    s.rect(114.5, 10, 7.5, 26, "#e6d2ac", BARNA, 0.2)
    s.txt(42.7, 14.3, "egy család", 8.2, "M", "c")
    s.txt(42.7, 33.8, "egy család", 8.2, "M", "c")
    s.txt(62.8, 27.9, "", 8)
    s.txt(73, 24, "közös tűz", 8.2, "I", "c")
    s.txt(7.7, 22.5, "raktár", 8, "I", "c", rot=-90)
    s.line(3, 41, 123, 41, TINTA, 0.35)
    for x in (3, 123):
        s.line(x, 40, x, 42, TINTA, 0.35)
    s.txt(63, 45.4, "húsz-negyven méter, néha hatvannál is több", 8.6, "R", "c")
    s.txt(0, 50, "metszet", 9, "B", "l", VOROS)
    s.line(20, 80, 106, 80, TINTA, 0.5)
    s.path("M42 80V64Q42 50 63 50Q84 50 84 64V80", None, BARNA, 1.3)
    s.path("M60.5 50.2V48.6H65.5V50.2", None, BARNA, 0.8)
    for a in (42.5, 74.5):
        s.rect(a, 74.5, 9, 1.4, "#b98f5e", BARNA, 0.2)
        s.rect(a, 65, 9, 1.4, "#b98f5e", BARNA, 0.2)
    for a in (51.5, 74.5):
        s.line(a, 80, a, 56, BARNA, 0.6)
    s.path("M60.8 80Q60 76 63 73Q66 76 65.2 80Z", OKKER, VOROS, 0.3)
    s.path("M63 72Q61 66 63.4 61T63 51", None, SZURKE, 0.4, "1 1")
    ember(s, 69.5, 80, 9, SZURKE)
    for t, x, y, px, py, al in (
        ("füstnyílás", 92, 53.5, 66, 49.4, "l"),
        ("polc a holminak", 92, 66.3, 83.6, 65.8, "l"),
        ("fekhely", 92, 75.8, 83.6, 75.2, "l"),
        ("szilfakéreg burkolat", 36, 62, 41.6, 62.5, "r"),
        ("hajlított faváz", 36, 71, 41.6, 70, "r"),
    ):
        s.line(x - 1 if al == "l" else x + 1, y - 1, px, py, TINTA, 0.25)
        s.txt(x, y, t, 8.6, "M", al)
    return s


@ab
def nepesseg():
    s = S(W, 74)

    def x(e):
        return 14 + (e - 1490) * 108 / 535

    def y(m):
        return 62 - m * 5.4

    for m in range(0, 11, 2):
        s.line(14, y(m), 124, y(m), KO, 0.2)
        s.txt(12, y(m) + 1, str(m), 8.5, "R", "r")
    s.txt(0, 5, "millió ember", 8.8, "I")
    for e in range(1500, 2001, 100):
        s.line(x(e), 62, x(e), 63.2, TINTA, 0.3)
        s.txt(x(e), 67, str(e), 8.5, "R", "c")
    fel = [(1492, 7), (1550, 5.6), (1600, 4.3), (1650, 3.1), (1700, 2.2), (1750, 1.3), (1800, 0.75)]
    al = [(1800, 0.5), (1750, 0.7), (1700, 1.0), (1650, 1.4), (1600, 1.9), (1550, 2.6), (1492, 3)]
    s.poly([(x(a), y(b)) for a, b in fel + al], HVOROS)
    P = [
        (1492, 5),
        (1550, 3.9),
        (1600, 3),
        (1650, 2.2),
        (1700, 1.6),
        (1750, 1),
        (1800, 0.6),
        (1850, 0.4),
        (1890, 0.25),
        (1900, 0.237),
        (1950, 0.36),
        (1970, 0.8),
        (1980, 1.4),
        (1990, 2.0),
        (2000, 2.5),
        (2010, 2.9),
        (2020, 3.7),
    ]
    s.poly([(x(a), y(b)) for a, b in P], None, VOROS, 0.9, False)
    Q = [(2000, 4.1), (2010, 5.2), (2020, 9.7)]
    s.poly([(x(a), y(b)) for a, b in Q], None, KEK, 0.9, False)
    for a, b, c in ((1492, 5, VOROS), (1900, 0.237, VOROS), (2020, 3.7, VOROS), (2020, 9.7, KEK)):
        s.circ(x(a), y(b), 1.2, c, PAPIR, 0.3)
    s.txt(x(1492) + 3, y(5) - 3.4, "1492: 5 millió körül", 8.8, "B")
    s.txt(x(1690), y(3.2), "becslési sáv", 8.4, "I", "l", VOROS)
    s.txt(x(1905), y(0.237) - 3.4, "1900: 237 ezer", 8.8, "B", "r")
    s.txt(x(2012), y(9.7) + 1, "2020: 9,7 millió, más származással együtt", 8.8, "B", "r", KEK)
    s.txt(x(1992), y(3.6), "2020: 3,7 millió, csak ezt jelölte", 8.8, "B", "r", VOROS)
    s.txt(69, 72.6, "év", 8.5, "I", "c")
    return s


@ab
def szotag():
    s = S(W, 88)
    M = [
        ("", (0x13A0, 0x13A1, 0x13A2, 0x13A3, 0x13A4, 0x13A5)),
        ("g", (0x13A6, 0x13A8, 0x13A9, 0x13AA, 0x13AB, 0x13AC)),
        ("h", tuple(range(0x13AD, 0x13B3))),
        ("l", tuple(range(0x13B3, 0x13B9))),
        ("m", (0x13B9, 0x13BA, 0x13BB, 0x13BC, 0x13BD, None)),
        ("n", (0x13BE, 0x13C1, 0x13C2, 0x13C3, 0x13C4, 0x13C5)),
        ("s", (0x13CC, 0x13CE, 0x13CF, 0x13D0, 0x13D1, 0x13D2)),
        ("ts", tuple(range(0x13E3, 0x13E9))),
        ("w", tuple(range(0x13E9, 0x13EF))),
        ("y", tuple(range(0x13EF, 0x13F5))),
    ]
    F = {0x13E3, 0x13B3, 0x13A9}
    for i, v in enumerate(("a", "e", "i", "o", "u", "v")):
        s.txt(20 + i * 12.6, 5.4, v, 10, "B", "c", VOROS)
    for r, (m, L) in enumerate(M):
        y = 7.5 + r * 8
        s.txt(9, y + 5.6, m or "-", 10, "B", "c", VOROS)
        for i, c in enumerate(L):
            s.rect(14 + i * 12.6, y, 12, 7.5, HOKKER if c in F else (HAL if (r + i) % 2 else PAPIR), KO, 0.15, 0.6)
            if c:
                s.txt(20 + i * 12.6, y + 5.7, chr(c), 14, "C", "c")
    s.txt(110, 12, "ᏣᎳᎩ", 24, "C", "c", KEK)
    s.txt(110, 18.4, "tsa-la-gi", 10, "I", "c")
    s.txt(110, 22.8, "cseroki", 9, "R", "c")
    s.tor(94, 32, "A v betű itt orrhangú magánhangzót jelöl, nagyjából egy orron át ejtett ö-t.", 32, 8.8)
    s.tor(94, 54, "A teljes készlet 85 jel. Egy anyanyelvi beszélő néhány hét alatt megtanulta.", 32, 8.8)
    return s


@ab
def bolenyszam():
    s = S(W, 66)

    def x(e):
        return 18 + (e - 1790) * 104 / 240

    def y(v):
        return 56 - (math.log10(v) - 2.5) * 9.4

    for v, t in ((1e3, "ezer"), (1e4, "tízezer"), (1e5, "százezer"), (1e6, "egymillió"), (1e7, "tízmillió")):
        s.line(18, y(v), 124, y(v), KO, 0.2)
        s.txt(16.5, y(v) + 1, t, 8.4, "R", "r")
    s.line(18, 56, 124, 56, TINTA, 0.35)
    for e in range(1800, 2001, 50):
        s.txt(x(e), 60.5, str(e), 8.5, "R", "c")
        s.line(x(e), 56, x(e), 57.2, TINTA, 0.3)
    s.poly([(x(1800), y(3e7)), (x(1889), y(1091)), (x(2025), y(4.5e5))], None, VOROS, 0.7, False, "1.8 1.3")
    for e, v, c in ((1800, 3e7, VOROS), (1889, 1091, VOROS), (2025, 4.5e5, VOROS), (2025, 2.5e4, ZOLD)):
        s.circ(x(e), y(v), 1.5, c, PAPIR, 0.3)
    s.txt(x(1800) + 3.4, y(3e7) + 0.6, "1800 körül: 30 millió", 9, "B")
    s.txt(x(1889) + 3.4, y(1091) + 1, "1889: összesen 1091", 9, "B")
    s.txt(124, y(4.5e5) - 3.4, "ma: több százezer, többsége haszonállat", 9, "B", "r")
    s.txt(124, y(2.5e4) + 5.4, "nemzeti csordákban: 25 ezer", 9, "B", "r", ZOLD)
    s.txt(71, 65, "minden osztás tízszeres különbség; a szaggatott vonal csak összeköti a pontokat", 8.4, "I", "c")
    return s


@ab
def fold():
    s = S(W, 48)
    for x0, n, ev, t in ((4, 56, "1887", "56 millió hektár"), (70, 19, "1934", "19 millió hektár")):
        for i in range(56):
            a, b = i % 14, i // 14
            jo = i < n
            c = KEK if jo and not (n == 19 and i >= 11) else (OKKER if jo else HAL)
            s.rect(x0 + a * 3.7, 11 + b * 6, 3.3, 5.4, c, r=0.4)
        s.txt(x0, 6.6, ev, 12, "SB", "l", VOROS)
        s.txt(x0 + 13, 6.6, t, 9.5, "M")
    s.nyil(58, 22.5, 67.5, 22.5, TINTA, 0.6)
    for x, c, t in ((4, KEK, "megmaradt"), (34, OKKER, "megmaradt, de félsivatag"), (86, HAL, "elveszett 47 év alatt")):
        s.rect(x, 40, 3.3, 4, c)
        s.txt(x + 5, 43.2, t, 8.8)
    return s


@ab
def nyelvek():
    s = S(W, 64)
    L = [
        ("navahó", 166826, "Délnyugat", VOROS),
        ("krí", 86475, "Kanada", KEK),
        ("inuit nyelvek", 41000, "csak Kanadában", KEK),
        ("ojibwe", 25440, "csak Kanadában", KEK),
        ("cherokee", 2000, "első nyelvként, kb.", VOROS),
    ]
    for i, (n, v, m, c) in enumerate(L):
        y = 4 + i * 10.4
        w = v * 78 / 166826
        s.txt(25, y + 5, n, 9.6, "B", "r")
        s.rect(27, y, max(w, 0.8), 7, c, r=0.5)
        a = f"{szamjegy(v)}  "
        if w > 60:
            s.txt(29, y + 4.8, a + m, 9, "M", "l", PAPIR)
        else:
            q = s.txt(29 + w, y + 4.8, a.strip(), 9, "B")
            s.txt(31 + w + q, y + 4.8, m, 8.6, "I")
    s.txt(0, 60, "Navahó: 2017-2021-es felmérés. Kanadai adatok: 2021-es népszámlálás. Cherokee: a nemzet becslése.", 8.4, "I")
    return s


@ab
def teli():
    s = S(W, 50)
    L = [
        ("1800-01", "harminc dakota esett|el a varjúk elleni harcban"),
        ("1801-02", "himlő"),
        ("1813-14", "szamárköhögés"),
        ("1833-34", "hullottak a|csillagok"),
        ("1840-41", "békekötés|a cheyenne-ekkel"),
        ("1853-54", "spanyol takarók|érkeztek"),
        ("1869-70", "napfogyatkozás"),
    ]
    for i, (e, t) in enumerate(L):
        x = 9 + i * 18
        s.rect(x - 8.4, 1, 16.8, 26, "#ead6b1", BARNA, 0.25, 1.5)
        y = 14
        if i == 0:
            for a in range(10):
                for b in range(3):
                    s.line(x - 6.5 + a * 1.45, y - 8 + b * 6, x - 6.5 + a * 1.45, y - 3.6 + b * 6, TINTA, 0.5)
        elif i in (1, 2):
            s.circ(x, y - 7, 2.2, None, TINTA, 0.5)
            s.path(f"M{x} {y - 4.8}V{y + 4}M{x} {y - 2}l-4 3M{x} {y - 2}l4 3M{x} {y + 4}l-3 6M{x} {y + 4}l3 6", None, TINTA, 0.55)
            if i == 1:
                for a, b in ((-0.8, -7.4), (0.7, -6.6), (0, -8.1), (-1.6, -1), (1.7, -0.6), (-1.2, 2), (1.2, 2.8), (-1.6, 6.4), (1.7, 7), (0.9, 0.7)):
                    s.circ(x + a, y + b, 0.42, VOROS)
            else:
                for a in (-1.6, 0, 1.6):
                    s.line(x + 2.6, y - 6.6, x + 6.8, y - 6.6 + a, VOROS, 0.35)
        elif i == 3:
            for a, b in ((-5, -9), (-1, -6), (3.5, -9.5), (5.5, -4), (-4.5, -2), (1, 0), (-1.8, 4.5), (4.6, 4), (-5.5, 7), (1.5, 8.6)):
                s.path(
                    "M"
                    + "L".join(f"{n2(x + a + (1.3 if k % 2 == 0 else 0.5) * math.sin(k * math.pi / 5))} {n2(y + b - (1.3 if k % 2 == 0 else 0.5) * math.cos(k * math.pi / 5))}" for k in range(10))
                    + "Z",
                    VOROS,
                )
        elif i == 4:
            for d in (-1, 1):
                s.path(f"M{x + d * 7} {y + 1}h{-d * 4.6}l{-d * 1.8} -1.4M{x + d * 2.4} {y + 1}l{-d * 2} 0.6M{x + d * 2.4} {y + 1.2}l{-d * 1.6} 1.8", None, TINTA if d > 0 else VOROS, 0.8)
        elif i == 5:
            s.rect(x - 5, y - 7, 10, 14, PAPIR, TINTA, 0.4)
            for a, c in ((-5, KEK), (-1.6, VOROS), (1.8, KEK)):
                s.rect(x - 5, y + a, 10, 1.7, c)
        else:
            s.circ(x, y, 5, TINTA)
            for a, b in ((-5.6, -6.4), (5.4, -7), (-5, 7.6), (5.8, 6)):
                s.path(
                    "M"
                    + "L".join(f"{n2(x + a + (1.4 if k % 2 == 0 else 0.55) * math.sin(k * math.pi / 5))} {n2(y + b - (1.4 if k % 2 == 0 else 0.55) * math.cos(k * math.pi / 5))}" for k in range(10))
                    + "Z",
                    VOROS,
                )
        s.txt(x, 32, e, 8.8, "B", "c", VOROS)
        for j, q in enumerate([z for a in t.split("|") for z in tordel(s, a, 17, 8)]):
            s.txt(x, 36.4 + j * 3.6, q, 8, "R", "c")
    return s


def tordel(s, t, w, sz):
    L, sor = [], ""
    for q in t.split(" "):
        if sor and s.szel(sor + " " + q, sz) > w:
            L.append(sor)
            sor = q
        else:
            sor = (sor + " " + q).strip()
    return L + [sor]


@ab
def wampum():
    s = S(W, 66)
    LILA, FEHER = "#4b2f5e", "#f3ece0"
    n, m, a = 84, 15, 1.4
    x0, y0 = 4, 4

    def kocka(i, j):
        """1, ha a gyöngy fehér: négyzet, négyzet, fa, négyzet, négyzet, összekötve."""
        if j == 7 and (i < 8 or i >= 76):
            return 1
        for k in (8, 24, 52, 68):
            if k <= i < k + 8 and 3 <= j <= 11:
                return int(i in (k, k + 7) or j in (3, 11) or i in (k + 1, k + 6) or j in (4, 10))
        if 38 <= i < 46:
            c = abs(i - 41.5)
            return int((3 <= j <= 10 and c <= (j - 2) * 0.55) or (j in (11, 12) and c < 1))
        return int(j == 7)

    for j in range(m):
        for i in range(n):
            s.rect(x0 + i * a, y0 + j * a, a - 0.16, a - 0.16, FEHER if kocka(i, j) else LILA)
    for i, t in enumerate(("seneca", "cayuga", "onondaga", "oneida", "mohawk")):
        s.txt(x0 + (12, 28, 42, 56, 72)[i] * a, 30, t, 8.8, "M", "c")
    y1 = 37
    for j in range(13):
        for i in range(n):
            s.rect(x0 + i * a, y1 + j * a, a - 0.16, a - 0.16, LILA if j in (3, 4, 8, 9) else FEHER, KO, 0.05)
    s.txt(63, 60, "két hajó egymás mellett: külön törvények, közös folyó", 8.8, "M", "c")
    s.txt(63, 64.4, "a gyöngyök száma itt kevesebb, mint az eredetiken", 8.2, "I", "c", SZURKE)
    return s


@ab
def hazak():
    s = S(W, 106)
    k = 1.55

    def talaj(x, y, n, m):
        s.line(x - 15, y, x + 15, y, TINTA, 0.35)
        s.txt(x, y + 4.4, n, 9.2, "B", "c")
        s.txt(x, y + 8.2, m, 8.2, "I", "c")

    X = (15.7, 47.2, 78.7, 110.2) * 2
    for i, (n, m) in enumerate((("tipi", "síkság"), ("wigwam", "Nagy-tavak"), ("hogán", "navahó"), ("földház", "mandan, pawnee"))):
        talaj(X[i], 38, n, m)
    for i, (n, m) in enumerate((("iglu", "inuit, télen"), ("csíki", "seminole, Florida"), ("deszkaház", "északnyugati part"), ("emeletes pueblo", "Délnyugat"))):
        talaj(X[i], 90, n, m)
    x = X[0]
    s.poly([(x - 9, 38), (x - 0.6, 38 - 6 * k * 2), (x + 0.6, 38 - 6 * k * 2), (x + 9, 38)], "#ead6b1", BARNA, 0.35)
    for a in (-4, -2, 2, 4):
        s.line(x, 38 - 11.6 * k, x + a, 38 - 14.6 * k, BARNA, 0.4)
    s.poly([(x - 2, 38), (x, 31), (x + 2, 38)], "#5a3b22")
    x = X[1]
    s.path(f"M{x - 9} 38Q{x - 9} 24 {x} 24Q{x + 9} 24 {x + 9} 38Z", "#c9a878", BARNA, 0.35)
    for a in (28, 32, 35.4):
        s.path(f"M{x - 8.6} {a + 2}Q{x} {a - 3} {x + 8.6} {a + 2}", None, BARNA, 0.25)
    s.rect(x - 1.8, 32.4, 3.6, 5.6, "#5a3b22", r=0.8)
    x = X[2]
    s.path(f"M{x - 10} 38V32Q{x - 6} 25 {x} 24.4Q{x + 6} 25 {x + 10} 32V38Z", "#b27a4c", BARNA, 0.35)
    for a in (33, 35, 37):
        s.line(x - 10, a, x + 10, a, BARNA, 0.3)
    s.rect(x - 1.8, 32, 3.6, 6, "#4a2f1c")
    x = X[3]
    s.path(f"M{x - 14.4} 38Q{x - 11} 27 {x} 26Q{x + 11} 27 {x + 14.4} 38Z", "#8d9a5c", BARNA, 0.35)
    s.rect(x - 2.4, 33, 4.8, 5, "#6e4a2f", BARNA, 0.3)
    s.rect(x - 1.4, 34.4, 2.8, 3.6, "#2f2118")
    s.rect(x - 1.5, 25, 3, 1.3, "#6e4a2f")
    x = X[4]
    s.path(f"M{x - 7} 90A7 6.8 0 0 1 {x + 7} 90Z", "#eef4f7", "#8fa9b5", 0.35)
    for a in (2.1, 4.2):
        s.path(f"M{n2(x - 7 + a * 0.3)} {90 - a}Q{x} {90 - a - 0.8} {n2(x + 7 - a * 0.3)} {90 - a}", None, "#8fa9b5", 0.25)
    s.path(f"M{x + 5.6} 90V88.4A2.6 2.4 0 0 1 {x + 10.6} 88.4V90Z", "#dfeaf0", "#8fa9b5", 0.35)
    x = X[5]
    s.poly([(x - 10, 80), (x, 71.6), (x + 10, 80)], "#b99b5a", BARNA, 0.35)
    for a in (-7.4, 0, 7.4):
        s.line(x + a, 90, x + a, 80, BARNA, 0.6)
    s.rect(x - 7.4, 86, 14.8, 0.9, BARNA)
    x = X[6]
    s.poly([(x - 14, 90), (x - 14, 81), (x, 76.4), (x + 14, 81), (x + 14, 90)], "#a9774a", BARNA, 0.35)
    for a in range(-12, 14, 3):
        s.line(x + a, 90, x + a, 80.6 - (12 - abs(a)) * 0.3, BARNA, 0.2)
    s.rect(x - 1.3, 66, 2.6, 24, VOROS, TINTA, 0.25)
    for a in (69, 74, 79, 84):
        s.circ(x - 0.6, a, 0.45, PAPIR)
        s.circ(x + 0.6, a, 0.45, PAPIR)
        s.line(x - 0.8, a + 1.8, x + 0.8, a + 1.8, PAPIR, 0.35)
    x = X[7]
    for a, w in ((84.6, 28), (79.2, 21), (73.8, 13)):
        s.rect(x + 14 - w, a, w, 5.4, "#d0986a", BARNA, 0.35)
        for b in range(int(w // 5)):
            s.circ(x + 14 - w + 2 + b * 5, a + 1, 0.35, BARNA)
    for a, b in ((x - 9, 90), (x - 3, 84.6)):
        s.line(a, b, a + 2, b - 7.6, "#5a3b22", 0.4)
        s.line(a + 1.6, b, a + 3.6, b - 7.6, "#5a3b22", 0.4)
        for c in range(4):
            s.line(a + 0.4 + c * 0.45, b - 1.5 - c * 1.7, a + 2 + c * 0.45, b - 1.5 - c * 1.7, "#5a3b22", 0.3)
    for i in range(4):
        ember(s, X[i] - (13.2 if i < 3 else 15.2), 38, 1.75 * k, VOROS)
        ember(s, X[i] - 13.8 if i != 2 else X[i] - 15.2, 90, 1.75 * k, VOROS)
    s.txt(63, 104, "a piros alak egy felnőtt ember", 8.4, "I", "c", VOROS)
    return s


@ab
def tipi():
    s = S(W, 84)
    x, B = 60, 78
    s.line(18, B, 124, B, TINTA, 0.4)
    A = (x - 3, 22)
    for a, b in ((-9, 4), (-6, 3), (-3.5, 2), (1, 2), (4, 3), (7.5, 5)):
        s.line(A[0], A[1] + 2, A[0] + a, b, BARNA, 0.6)
    s.poly([(28, B), (A[0] - 2, A[1]), (A[0] + 2, A[1]), (86, B)], "#ead6b1", BARNA, 0.5)
    s.path(f"M{A[0] + 1} {A[1]}L{A[0] + 13} {A[1] + 3}L{A[0] + 7} {A[1] + 17}Z", "#dcc297", BARNA, 0.35)
    s.path(f"M{A[0] - 1} {A[1]}L{A[0] - 10} {A[1] + 4}L{A[0] + 3} {A[1] + 17}Z", "#dcc297", BARNA, 0.35)
    s.line(A[0] + 13, A[1] + 3, 96, B, BARNA, 0.45)
    s.line(A[0] - 10, A[1] + 4, 24, B, BARNA, 0.45)
    s.path("M58 78Q57 64 62 60Q67 64 67.5 78Z", "#5a3b22", BARNA, 0.3)
    for i in range(6):
        s.line(58.6 + i * 0.35, 42 + i * 3, 61.4 + i * 0.35, 42 + i * 3, TINTA, 0.5)
    for p in ((33, B), (40, B), (48, B), (75, B), (81, B)):
        s.line(p[0], p[1] - 1.6, p[0] - 0.7, p[1] + 1.8, TINTA, 0.5)
    s.poly([(30.5, 73), (32, 70), (81.3, 70), (83, 73)], VOROS, op=0.85)
    ember(s, 119, B, 17, SZURKE)
    for t, a, b, px, py, al in (
        ("tizenöt-húsz fenyőrúd", 36, 6, 50, 7, "r"),
        ("füstszárny", 80, 22, 69, 26, "l"),
        ("füstszárnyat mozgató rúd", 93, 50, 85.6, 50.8, "l"),
        ("fa tűk a varrásban", 34, 46, 58, 45, "r"),
        ("borítás: 12-20 bőr", 27, 58, 40, 56, "r"),
        ("ajtó, keletre", 80, 66, 66, 68, "l"),
    ):
        if t.startswith("füstszárnyat"):
            s.txt(a, b - 2, "a füstszárnyat", 8.8, "M", al)
            s.txt(a, b + 2, "mozgató rúd", 8.8, "M", al)
        elif t.startswith("ajtó"):
            s.txt(95, 66, t, 8.8, "M", "l")
            s.line(94, 65, 66.6, 67, TINTA, 0.25)
            continue
        else:
            s.txt(a, b, t, 8.8, "M", al)
        s.line(a + (1 if al == "r" else -1), b - 1, px, py, TINTA, 0.25)
    s.txt(20, 82.6, "cövekek a peremen", 8.6, "I")
    return s


@ab
def boleny():
    s = S(W, 78)
    s.path(
        "M38 40Q37 30 46 26Q54 18 63 22Q72 27 82 28Q91 29 92 38Q93 44 91 49L91.5 61H88L87 51Q82 47 74 50Q66 53 60 51L59 61H55.4L54.6 50Q48 53 45 50Q41 52 38 49Q35 47 35.6 43Z",
        "#6b4a30",
        "#3b2819",
        0.4,
    )
    s.path("M46 26Q54 18 63 22Q66 32 60 44Q56 54 50 50Q44 52 41 48Q36 48 36 42Q38 34 46 26Z", "#4a3120")
    s.path("M43 32Q39 31 38.6 26.6Q41.6 28.6 45.4 29.6", "#e8dcc6", "#3b2819", 0.3)
    s.circ(42, 38.4, 0.7, "#f3e8cf")
    s.path("M92 36Q96 42 94.4 50", None, "#3b2819", 0.8)
    for t, u, x, y, al, px, py in (
        ("hús, zsír", "friss, szárított, pemmikán", 124, 8, "r", 80, 30),
        ("bőr", "sátor, ruha, mokaszin, pajzs", 124, 66, "r", 78, 44),
        ("szőrös bunda", "téli takaró, évkönyv", 2, 8, "l", 54, 26),
        ("szarv", "kanál, puskaportartó", 2, 28, "l", 39, 28),
        ("agyvelő", "a bőr kikészítéséhez", 2, 46, "l", 42, 35),
        ("ín", "varrófonal, íjhúr", 2, 66, "l", 52, 44),
        ("csont", "kaparó, ár, szánkótalp", 63, 72, "c", 57.4, 58),
        ("gyomor, hólyag", "víztartó, főzőedény", 124, 27, "r", 72, 42),
        ("trágya", "tüzelő a fátlan síkon", 124, 46, "r", 94, 46),
    ):
        s.txt(x, y, t, 10, "B", al, VOROS)
        s.txt(x, y + 4.2, u, 8.4, "R", al)
        w = s.szel(u, 8.4)
        a = x + (max(w, 0) + 1.2 if al == "l" else -w - 1.2 if al == "r" else 0)
        s.line(a, y + (3 if al != "c" else -3.6), px, py, TINTA, 0.22)
        s.circ(px, py, 0.5, OKKER)
    return s


@ab
def evkor():
    s = S(W, 112)
    cx, cy = 63, 56
    H = ["január", "február", "március", "április", "május", "június", "július", "augusztus", "szeptember", "október", "november", "december"]
    T = [
        "jávorszarvas,|történetek",
        "vadászat,|hálókötés",
        "juharcukor",
        "juhar vége,|halívás",
        "süllő, tokhal,|vetés",
        "eper,|kéregfejtés",
        "áfonya,|kenuépítés",
        "bogyók,|ünnepek",
        "vadrizs",
        "rizs vége,|kukorica",
        "fehérhal,|füstölés",
        "jég alatti|halászat",
    ]

    def cikk(r1, r2, a, b, c, st=PAPIR):
        p = [(cx + r * math.sin(math.radians(q)), cy - r * math.cos(math.radians(q))) for r, q in ((r1, a), (r2, a), (r2, b), (r1, b))]
        n = int(b - a > 180)
        s.path(
            f"M{n2(p[0][0])} {n2(p[0][1])}L{n2(p[1][0])} {n2(p[1][1])}A{r2} {r2} 0 {n} 1 {n2(p[2][0])} {n2(p[2][1])}L{n2(p[3][0])} {n2(p[3][1])}A{r1} {r1} 0 {n} 0 {n2(p[0][0])} {n2(p[0][1])}Z",
            c,
            st,
            0.5,
        )

    SZ = [HKEK, HKEK, HZOLD, HZOLD, HZOLD, HOKKER, HOKKER, HOKKER, HVOROS, HVOROS, HVOROS, HKEK]
    for i in range(12):
        cikk(29, 54, i * 30 - 15, i * 30 + 15, SZ[i])
        a = math.radians(i * 30)
        x, y = cx + 42.5 * math.sin(a), cy - 42.5 * math.cos(a)
        s.txt(x, y - 2.6, H[i], 8.8, "B", "c", VOROS)
        for j, q in enumerate(T[i].split("|")):
            s.txt(x, y + 1.4 + j * 3.5, q, 8.2, "R", "c")
    for a, b, c, _t in ((-45, 45, KEK, "téli tábor"), (45, 135, ZOLD, "cukortábor, halászhely"), (135, 225, OKKER, "nyári falu"), (225, 315, VOROS, "rizses tó, őszi halászat")):
        cikk(17, 28, a, b, c)
    s.txt(cx, cy - 21.4, "téli tábor", 8.6, "B", "c", PAPIR)
    s.txt(cx, cy + 23.8, "nyári falu", 8.6, "B", "c", TINTA)
    s.txt(cx + 22.6, cy - 0.4, "cukor-", 8.2, "B", "c", PAPIR)
    s.txt(cx + 22.6, cy + 3, "tábor", 8.2, "B", "c", PAPIR)
    s.txt(cx - 22.6, cy - 0.4, "rizses", 8.2, "B", "c", PAPIR)
    s.txt(cx - 22.6, cy + 3, "tó", 8.2, "B", "c", PAPIR)
    s.txt(cx, cy - 1, "egy anisinábe", 9, "I", "c")
    s.txt(cx, cy + 3.4, "család éve", 9, "I", "c")
    return s


@ab
def kenu():
    s = S(W, 62)
    s.path("M20 14Q21 44 52 48H74Q105 44 106 14", None, "#c79f6d", 2.6)
    s.path("M22.4 15Q24 42 53 45.4H73Q102 42 103.6 15", None, "#8a6240", 1.1, "5 1")
    s.path("M24.4 15Q26 40 54 43.4H72Q100 40 101.6 15", None, "#e0c08c", 1.6)
    s.rect(24, 17, 78, 2.6, "#b98f5e", BARNA, 0.3, 0.8)
    for x in (18.4, 101):
        s.rect(x, 11.4, 6.6, 4.2, "#a9774a", BARNA, 0.3, 0.6)
    for i in range(4):
        s.path(f"M{19.2 + i * 1.6} 10.8v5.6M{101.8 + i * 1.6} 10.8v5.6", None, TINTA, 0.3)
    for t, x, y, px, py, al in (
        ("perem, lucgyökérrel átkötve", 32, 7, 25, 12, "l"),
        ("keresztfa", 63, 25.6, 63, 19.8, "c"),
        ("cédrusborda", 63, 38, 63, 42.6, "c"),
        ("cédrus béléslécek", 7, 40, 30, 36, "l"),
        ("nyírkéreg, a fehér oldala befelé", 63, 56, 63, 49.4, "c"),
        ("a varrás lucgyantával tömítve", 124, 54, 98, 38, "r"),
    ):
        if t.startswith("cédrus b"):
            s.txt(0, 44, "cédrus", 8.8, "M")
            s.txt(0, 48, "béléslécek", 8.8, "M")
            s.line(14.5, 45.6, 31, 35.4, TINTA, 0.25)
            continue
        if t.startswith("a varrás"):
            s.txt(126, 44, "gyantával", 8.8, "M", "r")
            s.txt(126, 48, "tömített varrás", 8.8, "M", "r")
            s.line(110, 43, 99, 36, TINTA, 0.25)
            continue
        s.txt(x, y, t, 8.8, "M", al)
        s.line(x if al == "c" else x - 1, y + (-3.2 if y > py else 1), px, py, TINTA, 0.25)
    return s


@ab
def rokonsag():
    s = S(W, 74)

    def f(x, y, n, c, no, r=4.2):
        if no:
            s.circ(x, y, r, c, TINTA, 0.35)
        else:
            s.poly([(x, y - r), (x + r, y + r * 0.85), (x - r, y + r * 0.85)], c, TINTA, 0.35)
        for i, q in enumerate(n.split("|")):
            s.txt(x, y + r + 4 + i * 3.6, q, 8.6, "M", "c")

    def par(a, b, y):
        s.line(a, y - 0.6, b, y - 0.6, TINTA, 0.35)
        s.line(a, y + 0.6, b, y + 0.6, TINTA, 0.35)

    par(38, 66, 9)
    s.path("M52 9.6V24M20 24H84M20 24V29M52 24V29M84 24V29", None, TINTA, 0.35)
    par(84, 116, 33)
    f(38, 9, "nagyapa", KEK, False)
    f(66, 9, "nagyanya", VOROS, True)
    f(20, 33, "az anya fivére:|tanít, fegyelmez", VOROS, False)
    f(52, 33, "anya nővére:|őt is anyának hívom", VOROS, True)
    f(84, 33, "anya", VOROS, True)
    f(114, 33, "apa: másik|nemzetségből", OKKER, False)
    s.path("M99 33.6V55M89 55H109M89 55V58M109 55V58", None, TINTA, 0.35)
    f(89, 62.5, "", VOROS, True)
    f(109, 62.5, "", VOROS, False)
    s.txt(99, 73, "én és a testvérem", 8.6, "B", "c")
    s.rect(0, 63, 3.4, 3.4, VOROS)
    s.txt(5, 66, "az anya nemzetsége", 8.4)
    s.circ(1.7, 71.2, 1.7, PAPIR, TINTA, 0.3)
    s.txt(5, 72.4, "nő", 8.4)
    s.poly([(14, 69.4), (15.9, 72.9), (12.1, 72.9)], PAPIR, TINTA, 0.3)
    s.txt(17.5, 72.4, "férfi", 8.4)
    return s


@ab
def forrasok():
    s = S(W, 78)
    F = ["régészet", "szóbeli hagyomány", "saját kéziratok, rajzok", "gyarmati iratok", "DNS, izotóp"]
    K = [
        ("mikor?", (3, 1, 2, 3, 2)),
        ("mit ettek, hol laktak?", (3, 2, 1, 2, 3)),
        ("kik az ősök?", (2, 3, 1, 1, 3)),
        ("miért történt?", (1, 3, 3, 2, 0)),
        ("mit jelentett nekik?", (0, 3, 3, 1, 0)),
        ("ki írta alá?", (0, 2, 2, 3, 0)),
    ]
    for i, f in enumerate(F):
        for j, q in enumerate(tordel(s, f, 17, 8.6)):
            s.txt(48 + i * 17.6, 4.4 + j * 3.7, q, 8.6, "M", "c")
    for r, (k, L) in enumerate(K):
        y = 14 + r * 9
        s.rect(0, y, W, 8.2, HAL if r % 2 == 0 else PAPIR)
        s.txt(2, y + 5.3, k, 9, "B")
        for i, v in enumerate(L):
            if v:
                s.circ(48 + i * 17.6, y + 4.1, 0.9 + v * 0.8, (None, OKKER, KEK, VOROS)[v])
            else:
                s.line(46.6 + i * 17.6, y + 4.1, 49.4 + i * 17.6, y + 4.1, SZURKE, 0.4)
    for x, v, t in ((4, 3, "erős"), (28, 2, "közepes"), (58, 1, "gyenge")):
        s.circ(x, 74, 0.9 + v * 0.8, (None, OKKER, KEK, VOROS)[v])
        s.txt(x + 5, 75.1, t, 8.8)
    s.line(82, 74, 85, 74, SZURKE, 0.4)
    s.txt(87, 75.1, "nem ad választ", 8.8)
    return s


@ab
def szerzodes():
    s = S(W, 90)

    def x(e):
        return 5 + (e - 1770) * 116 / 255

    s.line(3, 42, 123, 42, TINTA, 0.5)
    s.rect(x(1778), 40.6, x(1871) - x(1778), 2.8, VOROS)
    for i, (e, t) in enumerate(((1778, "Fort Pitt"), (1794, "Canandaigua"), (1830, "Dancing Rabbit Creek"), (1851, "Fort Laramie"), (1868, "Fort Laramie, Bosque Redondo"))):
        y = 5 + i * 7.8
        s.line(x(e), 40.6, x(e), y - 2.6, VOROS, 0.3)
        w = s.txt(x(e) + 1, y, str(e), 9, "B", "l", VOROS)
        s.txt(x(e) + 2.4 + w, y, t, 8.8)
    for e, t, k in (
        (1871, "nincs több szerződés", 4),
        (1887, "a közös föld felosztása", 3),
        (1924, "állampolgárság", 2),
        (1934, "újjászervezés", 1),
        (1975, "önrendelkezés", 0),
        (2020, "McGirt-ítélet", 4),
    ):
        y = 50 + k * 8
        s.line(x(e), 43.4 if e == 1871 else 42, x(e), y + 0.6, KEK, 0.3)
        if e in (1975, 2020):
            w = s.txt(x(e) - 1, y, t, 8.8, "R", "r")
            s.txt(x(e) - 2.4 - w, y, str(e), 9, "B", "r", KEK)
        else:
            w = s.txt(x(e) + 1, y, str(e), 9, "B", "l", KEK)
            s.txt(x(e) + 2.4 + w, y, t, 8.8)
    s.txt(3, 88.6, "piros sáv: a szerződések kora, 1778-1871", 8.4, "I")
    return s


def fut(nevek):
    os.makedirs(KI, exist_ok=True)
    for n in nevek or RAJZ:
        RAJZ[n]().ment(f"{KI}/{n}.svg")


if __name__ == "__main__":
    fut(sys.argv[1:])
