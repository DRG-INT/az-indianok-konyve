"""A kiválasztott szabad licencű fotók letöltése és a képjegyzék adatainak kiírása."""

import io
import json
import os
import re
import subprocess
import time
import urllib.parse

from PIL import Image

ITT = os.path.dirname(os.path.abspath(__file__))
WEB = os.path.join(ITT, "../../05_KUTATAS/web/commons")
KI = os.path.join(ITT, "../../03_KEPEK_RENDEREK/fotok")
VAL = {
    "klamath": ("klamath", 1),
    "kenu": ("plusz", 13),
    "badlands": ("badlands", 2),
    "acoma": ("acoma", 8),
    "totembc": ("totem", 0),
    "inuit": ("inuit", 5),
    "whitesands": ("whitesands", 1),
    "clovis": ("clovis2", 0),
    "kukorica": ("kukorica", 3),
    "vadrizs": ("vadrizs", 0),
    "povertypoint": ("povertypoint", 3),
    "hopewell": ("hopewell", 5),
    "serpent": ("serpent", 1),
    "monks": ("cahokia", 6),
    "bonito": ("bonito", 2),
    "cliffpalace": ("cliffpalace", 0),
    "taos": ("taos", 7),
    "wampum": ("plusz", 8),
    "brant": ("brant", 1),
    "pokahontasz": ("pokahontasz", 5),
    "catlin": ("comanche", 3),
    "blackhills": ("blackhills", 1),
    "bodmer": ("mandan", 14),
    "tecumseh": ("tecumseh", 2),
    "sequoyah": ("sequoyah", 0),
    "trail": ("plusz", 4),
    "osceola": ("osceola", 3),
    "redcloud": ("redcloud", 3),
    "sittingbull": ("sittingbull", 5),
    "ledger": ("ledger", 3),
    "joseph": ("joseph", 7),
    "geronimo": ("geronimo", 4),
    "wounded": ("wounded", 7),
    "carlisle": ("carlisle", 5),
    "tomtorlino": ("iskola", 0),
    "maszk": ("kwakart", 1),
    "codetalker": ("plusz", 12),
    "alcatraz": ("alcatraz", 0),
    "standingrock": ("standingrock", 10),
    "haaland": ("haaland", 1),
    "jelbeszed": ("jelbeszed", 0),
    "phoenix": ("phoenix", 0),
    "hollo": ("hollo", 1),
    "medicinewheel": ("medicinewheel", 1),
    "pipa": ("pipestone", 3),
    "potlatch": ("potlatch", 2),
    "kachina": ("kachina", 0),
    "wintercount": ("plusz", 0),
    "petroglif": ("petroglif", 2),
    "ledger2": ("plusz", 3),
    "totem": ("totem", 7),
    "mimbres": ("mimbres", 7),
    "tipi": ("plusz", 14),
    "walpi": ("walpi", 0),
    "hogan": ("hogan", 0),
    "wigwam": ("ojibwe", 6),
    "hsi": ("hsi", 1),
    "halaszat": ("celilo", 1),
    "navaho": ("szovet", 1),
    "maria": ("maria", 5),
    "nampeyo": ("hopi", 14),
    "tullhimzes": ("plusz", 10),
    "gyongy": ("moccasin", 1),
    "mohawk": ("plusz", 11),
    "picotte": ("plusz", 15),
    "lacrosse": ("lacrosse", 1),
    "thorpe": ("thorpe", 1),
    "powwow": ("powwow", 7),
    "catlin2": ("catlin", 13),
    "curtis": ("curtis", 5),
    "ishi": ("ishi", 0),
    "xantus": ("xantus", 0),
    "karlmay": ("karlmay", 2),
    "baktay": ("plusz", 1),
    "monument": ("monument", 2),
    "paquime": ("mimbres", 1),
    "bogre": ("mesaverde", 9),
    "dechelly": ("dechelly", 5),
    "koponyak": ("bison", 9),
    "loverseny": ("bodmer", 3),
    "kiva": ("kivak", 1),
    "parfles": ("lakota", 4),
    "chilkat": ("tlingit", 1),
    "kosar": ("pomo", 5),
    "hopihaj": ("hopi", 12),
    "kajak": ("inuit", 2),
    "lepeny": ("navaho", 2),
    "nemzetseganya": ("mohawk", 0),
    "juhnyaj": ("curtis", 11),
    "johnross": ("cherokee", 2),
    "haidakenu": ("haida", 3),
    "koltozes": ("plains", 1),
    "polgarok": ("plains", 8),
    "kane": ("ojibwe", 13),
    "nampeyo2": ("nampeyo", 1),
    "comanche": ("comanche", 1),
    "apacsok": ("wigwam", 0),
}


def letolt(u, ut, kesz):
    """Egy fájl letöltése; ha a szerver várakozást kér (Retry-After), kivárja."""
    for _ in range(5):
        r = subprocess.run(["curl", "-sL", "-D", ut + ".fej", "--max-time", "90", "-A", "research-client/1.0", u], capture_output=True, check=False).stdout
        with open(ut + ".fej", encoding="latin-1") as f:
            fej = f.read()
        os.remove(ut + ".fej")
        try:
            kesz(r)
            return True
        except (OSError, ValueError):
            m = re.findall(r"(?im)^retry-after:\s*(\d+)", fej)
            v = int(m[-1]) + 15 if m else 120
            print("várakozás", v, os.path.basename(ut), flush=True)
            time.sleep(v)
    print("HIÁNYZIK", ut, flush=True)
    return False


def main():
    os.makedirs(KI, exist_ok=True)
    with open(f"{WEB}/jeloltek.json", encoding="utf-8") as f:
        d = json.load(f)
    J = {}
    for k, (kat, i) in VAL.items():
        x = d[kat][i]
        J[k] = {"cim": re.sub(r"\.\w+$", "", x["cim"][5:]), "szerzo": x["szerzo"], "lic": x["lic"], "lap": x["lap"], "leiras": x["leiras"]}
    with open(f"{KI}/fotok.json", "w", encoding="utf-8") as f:
        json.dump(J, f, ensure_ascii=False, indent=1)
    alap = "https://commons.wikimedia.org/wiki/Special:FilePath/"
    for k, (kat, i) in VAL.items():
        x, ut = d[kat][i], f"{KI}/{k}.jpg"
        if os.path.exists(ut):
            continue

        def jpg(r, ut=ut):
            im = Image.open(io.BytesIO(r)).convert("RGB")
            im.thumbnail((1800, 1800))
            im.save(ut, quality=88)

        print(k, letolt(alap + urllib.parse.quote(x["cim"][5:]) + ("?width=1920" if x["w"] > 1920 else ""), ut, jpg), flush=True)
        time.sleep(6)


if __name__ == "__main__":
    main()
