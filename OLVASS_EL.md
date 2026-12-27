# Az indiánok könyve

Írta: Lizicska Péter Pál. Észak-Amerika első népeinek múltja, gondolkodása és jelene.

## Mit hol találsz

| Mappa | Tartalom |
| --- | --- |
| `00_KESZ_KONYV` | A kész könyv: olvasó PDF borítóval és előzékkel, nyomdai belívek, egyfájlos HTML |
| `01_BORITO_ELOZEK` | Puha és keménytáblás borító, első és hátsó előzék |
| `02_ILLUSZTRACIOK` | 31 vektoros ábra és térkép (SVG) |
| `03_KEPEK_RENDEREK` | Rekonstrukciók (`kesz/`: fénykorrigált változat), `fotok/`: szabad licencű fényképek, szerzőkkel |
| `04_FORRAS` | Szöveg, betűk, szótár, tördelősablon, Python-kód |
| `05_KUTATAS` | Kutatási jegyzet és a nyers anyagok |

## Újraépítés

```bash
cd 04_FORRAS/kod
python3 -m venv .venv
.venv/bin/pip install -r requirements.txt
.venv/bin/python epit.py          # minden: ábrák, borító, PDF, HTML
.venv/bin/python epit.py gyors    # ábrák újrarajzolása nélkül
.venv/bin/python lint_szoveg.py   # helyesírás, tipográfia, hivatkozások
.venv/bin/python lint_kesz.py     # a kész PDF és HTML ellenőrzése
ruff check .
```

A szöveg a `04_FORRAS/szoveg` mappában van, fejezetenként egy fájlban. Javítás után elég az `epit.py gyors`.
A rekonstrukciókat a `renderek.sh` készíti, ehhez Blender kell.

## Nyomdának

- Vágott méret 170 x 240 mm. A belívek körben 3 mm kifutóval készültek, a vágás helyét a TrimBox jelöli.
- A gerinc lapvastagsága 0,12 mm-rel számolt. Más papírnál a `borito.py` elején, a `PAPIRVASTAG` értéknél kell átírni.
- A színek RGB-ben vannak. A CMYK-átalakítást a nyomda színprofiljával érdemes elvégezni.
- A keménytáblás borító behajtása 18 mm, a nyílás 8 mm; a méreteket a könyvkötővel egyeztetni kell.

## Képek jogai

A fényképek a Wikimedia Commonsról valók, a képjegyzék (K függelék) mindegyiknél megadja a szerzőt és a licencet.
A CC BY és a CC BY-SA kép csak a szerző nevével együtt használható, ezért a képjegyzék nem hagyható ki.
