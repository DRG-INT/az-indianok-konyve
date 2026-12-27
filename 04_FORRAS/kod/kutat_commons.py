"""Szabad licencű fotók keresése a Wikimedia Commonson; csak ellenőrizhető licencű képet jegyez fel."""

import json
import os
import re
import subprocess
import time
import urllib.parse
from pathlib import Path

KI = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../05_KUTATAS/web/commons")
KERD = {
    "klamath": "Klamath River",
    "kenu": "Birchbark canoe",
    "badlands": "Badlands National Park",
    "acoma": "Acoma Pueblo",
    "totem": "Totem pole",
    "haida": "Haida people",
    "nwart": "Northwest Coast art",
    "inuit": "Inuit",
    "whitesands": "White Sands National Park",
    "clovis": "Clovis point",
    "clovis2": "Clovis culture",
    "kukorica": "Flint corn",
    "maiz": "Maize",
    "vadrizs": "Wild rice",
    "povertypoint": "Poverty Point",
    "hopewell": "Hopewell tradition",
    "serpent": "Serpent Mound",
    "monks": "Monks Mound",
    "cahokia": "Cahokia",
    "bonito": "Pueblo Bonito",
    "chaco": "Chaco Culture National Historical Park",
    "cliffpalace": "Cliff Palace",
    "mesaverde": "Mesa Verde National Park",
    "taos": "Taos Pueblo",
    "wampum": "Wampum",
    "irok": "Iroquois",
    "brant": "Joseph Brant",
    "pokahontasz": "Pocahontas",
    "catlin": "George Catlin",
    "bison": "Bison hunting",
    "blackhills": "Black Hills",
    "mandan": "Mandan",
    "bodmer": "Karl Bodmer",
    "tecumseh": "Tecumseh",
    "sequoyah": "Sequoyah",
    "trail": "Trail of Tears",
    "cherokee": "Cherokee",
    "osceola": "Osceola",
    "redcloud": "Red Cloud",
    "sittingbull": "Sitting Bull",
    "ledger": "Ledger art",
    "joseph": "Chief Joseph",
    "geronimo": "Geronimo",
    "wounded": "Wounded Knee Massacre",
    "carlisle": "Carlisle Indian Industrial School",
    "iskola": "American Indian boarding schools",
    "kwak": "Kwakwakaʼwakw",
    "kwakart": "Kwakwakaʼwakw art",
    "codetalker": "Code talker",
    "alcatraz": "Occupation of Alcatraz",
    "standingrock": "Dakota Access Pipeline protests",
    "haaland": "Deb Haaland",
    "jelbeszed": "Plains Indian Sign Language",
    "phoenix": "Cherokee Phoenix",
    "hollo": "Raven Tales",
    "medicinewheel": "Medicine wheel",
    "bighorn": "Medicine Wheel/Medicine Mountain National Historic Landmark",
    "pipa": "Ceremonial pipe",
    "pipestone": "Pipestone National Monument",
    "potlatch": "Potlatch",
    "kachina": "Hopi Kachina figure",
    "wintercount": "Winter count",
    "petroglif": "Newspaper Rock State Historic Monument",
    "tlingit": "Tlingit",
    "mimbres": "Mogollon culture",
    "mimbres2": "Mimbres",
    "tipi": "Tipi",
    "walpi": "Walpi, Arizona",
    "hopi": "Hopi",
    "hogan": "Hogan",
    "wigwam": "Wigwam",
    "ojibwe": "Ojibwe",
    "hsi": "Head-Smashed-In Buffalo Jump",
    "celilo": "Celilo Falls",
    "szovet": "Navajo weaving",
    "navaho": "Navajo",
    "maria": "Maria Martinez",
    "nampeyo": "Nampeyo",
    "quill": "Quillwork",
    "beadwork": "Native American art",
    "mohawk": "Mohawk people",
    "picotte": "Susan La Flesche Picotte",
    "lacrosse": "Lacrosse",
    "lacrosse2": "History of lacrosse",
    "thorpe": "Jim Thorpe",
    "powwow": "Powwow",
    "matotope": "Four Bears",
    "curtis": "Edward S. Curtis",
    "ishi": "Ishi",
    "xantus": "John Xantus",
    "karlmay": "Karl May",
    "baktay": "Ervin Baktay",
    "monument": "Monument Valley",
    "pomo": "Pomo",
    "crow": "Crow people",
    "lakota": "Lakota people",
    "comanche": "Comanche",
    "plains": "Plains Indians",
    "bigbend": "Pueblo pottery",
    "dechelly": "Canyon de Chelly National Monument",
    "kivak": "Kiva",
    "tullahassee": "Etowah Indian Mounds",
    "moccasin": "Moccasin",
    "igloo": "Igloo",
    "kayak": "Kayak",
}
LIC = re.compile(r"^(cc0|cc by( |-)(sa )?|cc by-sa|cc-by|public domain|pd)", re.I)


def get(u):
    for n in range(5):
        r = subprocess.run(["curl", "-sL", "--max-time", "50", "-A", "research-client/1.0", u], capture_output=True, check=False).stdout
        try:
            d = json.loads(r)
            if "error" not in d:
                return d
            print("  API:", d["error"].get("code"), flush=True)
            time.sleep(30)
        except json.JSONDecodeError:
            time.sleep(45 + 30 * n)
    return {}


def main():
    os.makedirs(KI, exist_ok=True)
    ut = os.path.join(KI, "jeloltek.json")
    ki = json.loads(Path(ut).read_text(encoding="utf-8")) if os.path.exists(ut) else {}
    for k, q in KERD.items():
        if ki.get(k):
            continue
        u = (
            "https://en.wikipedia.org/w/api.php?action=query&format=json&generator=images&redirects=1&gimlimit=80&titles="
            + urllib.parse.quote(q)
            + "&prop=imageinfo&iiprop=url|size|extmetadata|mime&iiurlwidth=330"
        )
        L = []
        for p in sorted(get(u).get("query", {}).get("pages", {}).values(), key=lambda x: x.get("index", 99)):
            i = p.get("imageinfo", [None])[0]
            if not i:
                continue
            m = i.get("extmetadata", {})
            lic = m.get("LicenseShortName", {}).get("value", "")
            if not LIC.match(lic) or i["width"] < 900 or i["mime"] != "image/jpeg":
                continue

            def tiszta(s):
                return re.sub(r"\s+", " ", re.sub(r"<[^>]+>", "", s)).strip()

            L.append(
                {
                    "cim": p["title"],
                    "w": i["width"],
                    "h": i["height"],
                    "lic": lic,
                    "szerzo": tiszta(m.get("Artist", {}).get("value", ""))[:120],
                    "lap": i["descriptionurl"],
                    "url": i["url"],
                    "kis": i["thumburl"],
                    "leiras": tiszta(m.get("ImageDescription", {}).get("value", ""))[:200],
                }
            )
        ki[k] = L
        Path(ut).write_text(json.dumps(ki, ensure_ascii=False, indent=1), encoding="utf-8")
        print(k, len(L), flush=True)
        time.sleep(3)


if __name__ == "__main__":
    main()
