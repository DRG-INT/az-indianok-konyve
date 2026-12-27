"""Szakirodalmi adatok ellenőrzése a Crossref és az Europe PMC felületén."""

import json
import os
import subprocess
import urllib.parse
from pathlib import Path

KI = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../05_KUTATAS/web/tudomany")
KERD = [
    "Bennett Evidence of humans in North America during the Last Glacial Maximum Science 2021",
    "Pigati Independent age estimates resolve the controversy of ancient human footprints at White Sands Science 2023",
    "Holliday Paleolake geochronology supports Last Glacial Maximum age for human tracks at White Sands Science Advances 2025",
    "Raghavan Genomic evidence for the Pleistocene and recent population history of Native Americans Science 2015",
    "Moreno-Mayar Terminal Pleistocene Alaskan genome reveals first founding population of Native Americans Nature 2018",
    "Rasmussen The genome of a Late Pleistocene human from a Clovis burial site in western Montana Nature 2014",
    "Rasmussen The ancestry and affiliations of Kennewick Man Nature 2015",
    "Waters Stafford Redefining the age of Clovis Science 2007",
    "Saunders Watson Brake a Middle Archaic mound complex in northeast Louisiana American Antiquity 2005",
    "Ortmann Kidder Building Mound A at Poverty Point Geoarchaeology 2013",
    "Romain LiDAR views of the Great Hopewell Road Ohio",
    "White Fecal stanols show simultaneous flooding and seasonal precipitation change correlate with Cahokia's population decline PNAS 2019",
    "Kessler Age and origin of a Cahokian wooden monument at the Mitchell site PLOS ONE 2025",
    "Kennett Archaeogenomic evidence reveals prehistoric matrilineal dynasty Chaco Canyon Nature Communications 2017",
    "Bocinsky Exploration and exploitation in the macrohistory of the pre-Hispanic Pueblo Southwest Science Advances 2016",
    "Watson Early procurement of scarlet macaws and the emergence of social complexity in Chaco Canyon PNAS 2015",
    "Crown Hurst Evidence of cacao use in the Prehispanic American Southwest PNAS 2009",
    "Taylor Early dispersal of domestic horses into the Great Plains and northern Rockies Science 2023",
    "Farrell Effects of land dispossession and forced migration on Indigenous peoples in North America Science 2021",
    "Jones Virgin soils revisited William and Mary Quarterly 2003",
    "Feir Gillezeau Jones The slaughter of the bison and reversal of fortunes on the Great Plains Review of Economic Studies",
    "Steckel Prince Tallest in the world Native Americans of the Great Plains American Economic Review 2001",
    "Lin Coast Salish woolly dogs the history of indigenous dogs mutton Science 2023",
    "Sutherland Sun dance; Hämäläinen The rise and fall of Plains Indian horse cultures Journal of American History 2003",
    "Hämäläinen Lakota America Yale University Press 2019",
    "Hämäläinen The Comanche Empire Yale University Press 2008",
    "Pauketat Cahokia Ancient America's great city on the Mississippi Viking 2009",
    "Mann Fields A sign in the sky dating the League of the Haudenosaunee 1997",
    "Snow Dating the emergence of the League of the Iroquois",
    "Fenton The Great Law and the Longhouse University of Oklahoma Press 1998",
    "Calloway The Indian World of George Washington Oxford",
    "Calloway First Peoples documentary survey of American Indian history",
    "Richter Facing East from Indian Country Harvard",
    "White The Middle Ground Cambridge University Press 1991",
    "Ostler Surviving Genocide Yale University Press 2019",
    "Madley An American Genocide Yale University Press 2016",
    "Treuer The Heartbeat of Wounded Knee 2019",
    "Saunt Unworthy Republic Norton 2020",
    "Reséndez The Other Slavery 2016",
    "Blackhawk The Rediscovery of America Yale 2023",
    "Thornton American Indian Holocaust and Survival Oklahoma 1987",
    "Mooney The Ghost-dance religion and the Sioux outbreak of 1890",
    "Greene Thornton The Year the Stars Fell Lakota winter counts Smithsonian",
    "Liebmann Revolt archaeological history of Pueblo resistance 2012",
    "Ames Maschner Peoples of the Northwest Coast their archaeology and prehistory",
    "McGhee The last imaginary place Thule",
    "Child Boarding school seasons American Indian families 1900-1940",
    "Adams Education for Extinction University Press of Kansas",
    "Deloria Playing Indian Yale 1998",
    "Deloria Custer Died for Your Sins 1969",
    "Penny Kindred by Choice Germans and American Indians since 1800",
    "Handbook of North American Indians Smithsonian Sturtevant",
    "Kuitems Evidence for European presence in the Americas in AD 1021 Nature 2022",
    "Mt. Pleasant The productivity of Three Sisters intercropping agronomic Haudenosaunee",
    "Kimmerer Braiding Sweetgrass",
    "Stiger bison hunting Isenberg The Destruction of the Bison Cambridge 2000",
]


def curl(u):
    c = ["curl", "-sL", "--max-time", "45", "-A", "research-client/1.0"]
    if os.environ.get("PROXY"):
        c += ["-x", os.environ["PROXY"], "--cacert", os.environ["CA"]]
    return subprocess.run([*c, u], capture_output=True, check=False).stdout


os.makedirs(KI, exist_ok=True)
ki = []
for k in KERD:
    q = urllib.parse.quote(k)
    try:
        t = json.loads(curl(f"https://api.crossref.org/works?rows=2&select=DOI,title,author,issued,container-title,volume,issue,page,publisher&query.bibliographic={q}"))["message"]["items"]
    except (json.JSONDecodeError, KeyError):
        t = []
    print("Q", k[:60])
    for x in t:
        a = ", ".join(z.get("family", "?") for z in x.get("author", [])[:4])
        print(
            "   ",
            a,
            x["issued"]["date-parts"][0][0],
            "|",
            x.get("title", [""])[0][:120],
            "|",
            (x.get("container-title") or [x.get("publisher")])[0],
            x.get("volume"),
            x.get("issue"),
            x.get("page"),
            x["DOI"],
        )
        if x.get("DOI", "").startswith(("10.1126", "10.1038", "10.1073", "10.1371")) and x is t[0]:
            try:
                e = json.loads(curl(f"https://www.ebi.ac.uk/europepmc/webservices/rest/search?format=json&resultType=core&query=DOI:{x['DOI']}"))["resultList"]["result"]
                x["abstract"] = e[0].get("abstractText") if e else None
            except (json.JSONDecodeError, KeyError, IndexError):
                pass
    ki.append({"kerdes": k, "talalat": t})
Path(os.path.join(KI, "crossref.json")).write_text(json.dumps(ki, ensure_ascii=False, indent=1), encoding="utf-8")
