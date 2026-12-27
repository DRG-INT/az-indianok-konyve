"""A változó Alegreya betűkből rögzített vágatok készítése."""

import os

from fontTools.ttLib import TTFont
from fontTools.varLib.instancer import instantiateVariableFont

B = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../betuk")
for forras, ki, w, st in (
    ("Alegreya-VF", "Alegreya-Regular", 400, "Regular"),
    ("Alegreya-VF", "Alegreya-Bold", 700, "Bold"),
    ("Alegreya-Italic-VF", "Alegreya-Italic", 400, "Italic"),
    ("Alegreya-Italic-VF", "Alegreya-BoldItalic", 700, "Bold Italic"),
):
    f = instantiateVariableFont(TTFont(f"{B}/{forras}.ttf"), {"wght": w})
    for r in f["name"].names:
        if r.nameID in (1, 16):
            r.string = "Alegreya"
        elif r.nameID in (2, 17):
            r.string = st
        elif r.nameID == 4:
            r.string = f"Alegreya {st}"
        elif r.nameID == 6:
            r.string = ki
    f["OS/2"].usWeightClass = w
    f["OS/2"].fsSelection = (1 if "Italic" in st else 0) | (32 if "Bold" in st else 0) | (64 if st == "Regular" else 0)
    f["head"].macStyle = (1 if "Bold" in st else 0) | (2 if "Italic" in st else 0)
    f.save(f"{B}/{ki}.ttf")
