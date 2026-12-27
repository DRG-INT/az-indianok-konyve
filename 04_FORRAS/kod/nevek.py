"""A név- és tárgymutató szócikkei: (megjelenített alak, keresőminta)."""

import re

_E = """Ácoma|Alcatraz|Apacs=\\b[Aa]pacs|Arapaho=[Aa]rapah|Argüelles, José=Argüelles|Baird, Jessie Little Doe=Baird|Bábu, kacsina=kacsin|hopi faragott bábuk|Baktay Ervin=Baktay|Beringia|Bentlakásos iskola=[Bb]entlakásos|Black Elk, Fekete Jávorszarvas=Black Elk|Bodmer, Karl=Bodmer|Bölény=[Bb]ölén[yn]|Bosque Redondo|Boarding: Carlisle=Carlisle|Borvendég Deszkáss Sándor=Borvendég|Cahokia|Catlin, George=Catlin|Celilo-zuhatag=Celilo|Chaco|Cherokee=[Cc]herokee|Cheyenne=[Cc]heyenne|Chickasaw=[Cc]hickasaw|Choctaw=[Cc]hoctaw|Clovis=[Cc]lovis|Comanche=[Cc]omanche|Creek (muscogee)=\\bcreek|Csínytevő=[Cc]sínytevő|Curtis, Edward S.=Curtis|Custer, George=Custer|Dawes-törvény=Dawes|Deer, Ada=Ada Deer|Béketeremtő (Peacemaker)=Béketeremtő|Deloria, Ella és Vine=Deloria|Dene=\\bdene\\b|Eastman, Charles (Ohiyesa)=Eastman|Ohiyesa|Fekete-hegyek=Fekete-hegy|Feketeláb=[Ff]eketeláb|Fort Laramie|Geronimo (Goyaałé)=Geronimo|Haaland, Deb=Haaland|Haida=\\b[Hh]aid[aá]|Halmok=\\bhal(om|mok)|Haudenosaunee, irokéz szövetség=[Hh]audenosaunee|irokéz|Head-Smashed-In|Hiawatha|Hidatsa=[Hh]idats|Himlő=[Hh]imlő|Hogán=[Hh]ogán|Hopewell|Hopi=\\b[Hh]opi|Hosszúház=[Hh]osszúh[áa]z|Inuit=[Ii]nuit|Ishi=\\bIshi\\b|Jelbeszéd=jelbesz|jelnyelv|Jigonhsasee|József főnök=József|Karl May=Karl May|Kenu=\\b[Kk]enu|Kígyóhalom=Kígyóhal|Kiva=\\b[Kk]iv[aá]|Klamath|Kódbeszélők=[Kk]ódbeszél|Könnyek útja=Könnyek|Krí=\\bkrí|Kukorica=[Kk]ukoric|Kutya=\\b[Kk]uty[aá]|Kvakvakaʼwakv=[Kk]vakvaka|Lakota, dakota (sziú)=\\b[Ll]akot|\\b[Dd]akota\\b|sziú|Lakrossz=[Ll]akrossz|Lazac=\\b[Ll]azac|Lenape=[Ll]enap|Little Bighorn|Ló=\\b[Ll]ov|\\b[Ll]ó\\b|Lumbee=[Ll]umbee|Makah=[Mm]akah|Mandan=[Mm]andan|Mankiller, Wilma=Mankiller|Manuelito|Martinez, Maria=Martinez|Menominee=[Mm]enominee|Mesa Verde|Métis=[Mm]étis|McGirt-ítélet=McGirt|Mimbres|Mohawk=\\b[Mm]ohawk|Nampeyo|Navahó=\\b[Nn]avah[óo]|Nemzetséganya=[Nn]emzetségany|Nez perce=[Nn]ez [Pp]erce|Ojibwe, anishinaabe=[Oo]jibwe|[Aa]nishinaabe|Omaha=\\b[Oo]maha|Osage=\\b[Oo]sage|Osceola|Ozette|Őrült Ló=Őrült Ló|Paquimé|Pawnee=[Pp]awnee|Picotte, Susan La Flesche=La Flesche|Pipa=\\b[Pp]ip[aá]|Pocahontas (Matoaka)=Pocahontas|Matoaka|Pomo=\\b[Pp]omo|Pontiac|Po'pay=Po.pay|Potlecs=[Pp]otlecs|Poverty Point|Pratt, Richard=Pratt|Powwow=[Pp]owwow|Pueblo népek=[Pp]ueblo|Quanah Parker=Quanah|Sacagawea|Sand Creek|Seminole=[Ss]eminole|Seneca=\\b[Ss]eneca|Sequoyah|Shawnee=[Ss]hawnee|Shoshone=[Ss]hoshone|South, Stephanie=Stephanie South|Standing Rock|Szerződések=[Ss]zerződés|Szótagírás=[Ss]zótagír|Taos|Tecumseh|Téli számlálás=[Tt]éli számlál|Thayendanegea (Joseph Brant)=Thayendanegea|Brant\\b|Thorpe, Jim=Thorpe|Tipi=\\b[Tt]ipi|Tisquantum (Squanto)=Tisquantum|Tlingit=[Tt]lingit|Totemoszlop, címeroszlop=[Cc]ímeroszlop|totemoszlop|Tök, bab, három nővér=három nővér|Ülő Bika=Ülő Bik|Vadrizs=[Vv]adrizs|Vörös Felhő=Vörös Felhő|Walpi|Wampanoag=[Ww]ampanoag|Wampum=[Ww]ampum|Watson Brake|We'wha=We.wha|White Sands|Wigwam=[Ww]igwam|Wounded Knee|Wovoka|Xántus János=Xántus|Yurok=[Yy]urok|Zuni=\\b[Zz]uni"""


def _lista():
    ki = []
    for d in _E.split("|"):
        if "=" in d and not d.startswith("(?"):
            ki.append(list(d.split("=", 1)))
        elif d[0].isupper() and d not in ("Ohiyesa", "Matoaka", "Brant\\b"):
            ki.append([d, d])
        else:
            ki[-1][1] += "|" + d
    ki = [["Carlisle, iskola", b] if a.startswith("Boarding") else [a, b] for a, b in ki]
    ki = [[a, re.sub(r"[aeo]$", lambda m: {"a": "[aá]", "e": "[eé]", "o": "[oó]"}[m[0]], b)] for a, b in ki]
    r = str.maketrans("áéíóöőúüűÁÉÍÓÖŐÚÜŰ", "aeiooouuuAEIOOOUUU")
    return sorted((tuple(x) for x in ki), key=lambda x: x[0].translate(r).replace("'", "").lower())


NEVEK = _lista()
