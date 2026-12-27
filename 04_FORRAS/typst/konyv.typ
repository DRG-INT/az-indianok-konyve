#import "/04_FORRAS/typst/sablon.typ": *
#show: konyv.with(cim: "Az indiánok könyve", szerzo: "Lizicska Péter Pál")
#csendes
#v(62mm)
#align(center, text(size: 20pt, weight: 700)[Az indiánok könyve])
#pagebreak()
#page(margin: 0mm)[#csendes #image("/03_KEPEK_RENDEREK/cimkep_all.jpg", width: 176mm, height: 246mm, fit: "cover")]
#csendes
#v(20mm)
#text(font: sans, size: 14pt, weight: 500)[Lizicska Péter Pál]
#v(20mm)
#block(par(first-line-indent: 0mm, justify: false, leading: 7.5mm, text(top-edge: "cap-height", bottom-edge: "baseline", size: 46pt, weight: 700, fill: voros)[Az indiánok\ könyve]))
#v(7mm)
#block(width: 105mm, par(first-line-indent: 0mm, justify: false, text(size: 17pt, hyphenate: false, style: "italic")[Észak-Amerika első népeinek múltja, gondolkodása és jelene]))
#v(1fr)
#palcak(25, m: 1.2mm, c: kek)
#v(3mm)
#par(first-line-indent: 0mm)[#text(font: sans, size: 10.5pt)[Minősítés: *doktrína* #h(4mm) 25 fejezet #h(4mm) 155 számozott tétel]]
#pagebreak()
#csendes
#v(1fr)
#[#set text(font: sans, size: 9.2pt)
#set par(first-line-indent: 0mm, justify: false, spacing: 1.1em)
*Az indiánok könyve* \ Észak-Amerika első népeinek múltja, gondolkodása és jelene

Írta: Lizicska Péter Pál

Első kiadás, 2026. december

A szöveg, a rajzok, a térképek és a rekonstrukciók: © Lizicska Péter Pál, 2026

A fényképek szerzőit és felhasználási feltételeit a képjegyzék sorolja fel. A CC BY és CC BY-SA jelölésű képek a megnevezett licenc szerint szabadon felhasználhatók. A térképek alapja a Natural Earth közkincs adatállománya.

Betűtípus: Alegreya és Alegreya Sans, Juan Pablo del Peral (Huerta Tipográfica); a cherokee jelek: Noto Sans Cherokee. Mindkettő SIL Open Font License.

A címlapkép előtti oldalon: rekonstrukció, esti tábor a síkságon.]
#pagebreak()

#csendes
#metadata("Tartalom")<fejcim>
#v(12mm)
#text(size: 25pt, weight: 700)[Tartalom]
#v(6mm)
#[#set par(first-line-indent: 0mm, justify: false)
#let s(l, a, b) = block(spacing: 2.5mm, grid(columns: (9mm, 1fr, 10mm), text(font: sans, weight: 700, fill: voros, a), link(label(l), b), align(right, text(font: sans, context counter(page).at(label(l)).first()))))
#let r(l, a, b) = block(above: 5mm, below: 3mm, sticky: true, text(font: sans, weight: 700, size: 11.4pt, fill: kek)[#link(label(l))[#a: #b]])
#s("elo-0", [], [Hogyan olvasd ezt a könyvet])
#s("elo-1", [], [A könyv szabályai])
#r("resz-1", [Első rész], [Föld és nép])
#s("fej-1", [1], [Kik az indiánok])
#s("fej-2", [2], [A föld hét arca])
#s("fej-3", [3], [Az első lábnyomok])
#s("fej-4", [4], [Három nővér])
#r("resz-2", [Második rész], [Történet])
#s("fej-5", [5], [Halmok és városok])
#s("fej-6", [6], [Kőházak a sivatagban])
#s("fej-7", [7], [A hosszúház népe])
#s("fej-8", [8], [Két világ partja])
#s("fej-9", [9], [A ló érkezése])
#s("fej-10", [10], [A Könnyek útja])
#s("fej-11", [11], [A síkság háborúja])
#s("fej-12", [12], [Az elvett gyerekek])
#s("fej-13", [13], [Visszatérés])
#r("resz-3", [Harmadik rész], [Szellemi világ])
#s("fej-14", [14], [Háromszáz nyelv])
#s("fej-15", [15], [Akik a világot csinálták])
#s("fej-16", [16], [Szertartás és látomás])
#s("fej-17", [17], [Jel, kép, emlékezet])
#r("resz-4", [Negyedik rész], [Hétköznapok])
#s("fej-18", [18], [Sátor, hogán, városház])
#s("fej-19", [19], [Bölény, lazac, vadrizs])
#s("fej-20", [20], [A kéz munkája])
#s("fej-21", [21], [Egy nap, egy élet])
#r("resz-5", [Ötödik rész], [Honnan tudjuk?])
#s("fej-22", [22], [Akik leírták])
#s("fej-23", [23], [Magyar indiánok])
#s("fej-24", [24], [Húsz tévhit])
#s("fej-25", [25], [Ami nyitva maradt])
#block(above: 5mm, below: 3mm, sticky: true, text(font: sans, weight: 700, size: 11.4pt, fill: kek)[Függelék])
#s("fug-A", [A], [Időrend])
#s("fug-B", [B], [Népek])
#s("fug-C", [C], [Szerződések, törvények, ítéletek])
#s("fug-D", [D], [Személyek])
#s("fug-E", [E], [Helyek])
#s("fug-F", [F], [Szószedet])
#s("fug-G", [G], [Kiejtés])
#s("fug-H", [H], [Hogyan kérdezz])
#s("fug-I", [I], [Tételek jegyzéke])
#s("fug-J", [J], [Források])
#s("fug-K", [K], [Képjegyzék])
#s("fug-L", [L], [Név- és tárgymutató])
]
#nagycim([Hogyan olvasd ezt a könyvet], none, ide: "elo-0")
Ha azt mondjuk, indián, a legtöbben lovas embert látunk tollkoronában, sátor előtt, valahol a prérin, valamikor a tizenkilencedik században. Ilyen ember valóban élt. De ugyanekkor élt halász a Csendes-óceán partján, aki cédrusdeszkából épített házban lakott, földműves a sivatagban, aki négyemeletes városban született, ügyvéd Georgiában, aki a legfelsőbb bíróságon perelte az államot, és szerkesztő, aki saját írással nyomtatott újságot. Ők is indiánok voltak.

Ez a könyv Észak-Amerika első népeiről szól: a mai Egyesült Államok és Kanada területéről, a legelső lábnyomoktól a jelenig. Több száz nemzet története ez, nem egyetlen népé. Ahol lehet, nevén nevezzük, melyikről van szó.

Mexikó és Közép-Amerika nagy civilizációi külön könyvet érdemelnek, ezért itt csak akkor kerülnek szóba, ha az út hozzájuk vezet: a kukorica, a kakaó, a labdajáték vagy az arapapagáj nyomában.

A könyv öt részből áll. Az első a földről, az emberekről és a kezdetekről szól. A második végigmegy a történeten a földhalmoktól a mai bíróságokig. A harmadik a szellemi világot mutatja be: nyelveket, történeteket, szertartásokat, jeleket. A negyedik a hétköznapokat. Az ötödik azt, honnan tudjuk mindezt, hogyan lett az indiánból magyar gyerekjáték, és mi az, amit tévesen szoktunk gondolni. A függelékben népek, nyelvek, szerződések, személyek és szavak kereshetők.

== Három fokozat

Erről a tárgyról sokan írnak nagy érzelemmel és kevés jelzéssel. Itt minden fejezet végén áll egy keret, amely szétválasztja, mit mennyire tudunk.

#strong[Biztos], amit több egymástól független forrás igazol: ásatás, kormeghatározás, okirat, szemtanú, szóbeli hagyomány és írott adat egybevágása.

#strong[Valószínű], amit a kutatók többsége elfogad, de új lelet vagy új olvasat még módosíthat.

#strong[Nyitott], amiről ma is vitatkoznak, vagy amiről nincs elég adat.

A szögletes zárójelbe tett számok a könyv végén álló forrásjegyzékre mutatnak.

== A nevekről

Sok nép két néven ismert. Az egyiket a szomszédai, a franciák vagy az angolok adták rá, a másikon ő hívja magát. Az irokézek saját neve #emph[Haudenosaunee], a hosszúház népe. A navahóké #emph[Diné], a nép. A sziú egy francia csonkítás; ők maguk lakoták, dakoták és nakoták. A könyvben mindkét alak előfordul: a magyarban meggyökerezett név azért, hogy az olvasó eligazodjon, a saját név azért, mert az az övék. A B függelék párba állítja őket.

Az #emph[indián] szót a magyar nyelv szokása szerint használjuk, sértő él nélkül. Az angol nyelvű országokban a helyzet bonyolultabb, erről az első fejezet szól.

== A képekről

A fényképek valódi helyeket, tárgyakat és embereket mutatnak, a szerzőjüket és a felhasználás feltételeit a képjegyzék sorolja fel. A régi portrék egy részét a fényképész beállította, és ahol ezt tudjuk, odaírjuk. A rajzok és térképek ehhez a könyvhöz készültek. A számítógépes rekonstrukciók olyasmit mutatnak, amit lefényképezni nem lehet, mindegyik alatt ott áll a #emph[rekonstrukció] szó. Szent tárgyról, temetésről és nem nyilvános szertartásról nem közlünk képet.

#nagycim([A könyv szabályai], none, ide: "elo-1")
A címoldalon ez áll: #emph[minősítés: doktrína]. A szó itt a legegyszerűbb értelmében szerepel. Doktrína az a tanítás, amely kimondja, mire támaszkodik, tételekre bontja, amit állít, és megmondja, mikor kell feladni egy tételt. Titkosságot nem jelent, hivatalos szerv jóváhagyását sem. Nyolc szabály köti a szöveget.

#strong[1\. szabály. A forrás előbb van, mint az állítás.] Amit új kutatás talált, annak a helyén ott a szám, és a szám mögött a forrás.

#strong[2\. szabály. Három fokozat van.] Biztos, valószínű, nyitott. A fejezetek végén álló tételek számot kapnak, és a függelékben egy helyen is megtalálhatók.

#strong[3\. szabály. Az új adat erősebb a régi mondatnál.] Ha egy jól igazolt lelet ellentmond egy tételnek, a tételt kell átírni.

#strong[4\. szabály. Nincs „az indián”.] Ha egy szokás a lakotáké, akkor a lakotákról írjuk le, nem egy egész földrészről.

#strong[5\. szabály. Jelen idő jár annak, aki él.] A szöveg nem beszél élő népekről úgy, mintha kihaltak volna.

#strong[6\. szabály. A szóbeli hagyomány forrás.] Ugyanúgy kérdezzük, mint az írottat: ki mondta, kinek, mikor, és mi erősíti meg.

#strong[7\. szabály. Ami nem nyilvános, az nem hiányzik.] Vannak szertartások és történetek, amelyeket a gazdáik nem kívánnak könyvben látni. Ilyenkor ezt írjuk le, és nem a kulcslyukon át látottakat.

#strong[8\. szabály. A rossz hír is adat.] A járványt, a kitelepítést, a mészárlást és az iskolai sírokat számmal és forrással közöljük, szépítés és hatásvadászat nélkül.

#place.flush()
#pagebreak(weak: true)
#resz([Első rész], [Föld és nép], 1, kek, ((1, [Kik az indiánok]), (2, [A föld hét arca]), (3, [Az első lábnyomok]), (4, [Három nővér]),))

#fejezet(1, "Kik az indiánok", [Egy tévedésből született szó alatt több száz nemzet él. Kezdjük azzal, hányan vannak, és minek hívják magukat.], c: kek)
2024 egyik őszi napján Oregon és Kalifornia határán, a Klamath folyó egy mellékágában lazacok úsztak felfelé. Több mint száz éve nem járt arra lazac, mert gátak állták az útját. A gátak lebontásáért a yurok, a karuk és a klamath nép emberei harcoltak két évtizeden át: tüntettek, pereltek, halat számoltak, tárgyaltak~#hiv(9). Ez a könyv sok helyen kezdődhetne, de ez a kép illik az elejére. Az indiánok története nem ért véget, éppen ma délután is történik.

#kep("/03_KEPEK_RENDEREK/fotok/klamath.jpg", 126mm, "1.1", [A Klamath folyó medre egy leeresztett víztározó helyén, frissen vetett növényzettel. Az utolsó gát 2024-⁠ben tűnt el, és a lazacok még abban az évben visszatértek.], vag: 81mm)

== Egy szó, amely eltévedt

Kolumbusz 1492-⁠ben azt hitte, hogy Ázsia keleti szélén jár, a tágabb értelemben vett Indiákon. Az ott élőket #emph[indios] néven írta le, és a név rajtuk maradt. A magyar szerencsés: nálunk az #emph[indián] és az #emph[indiai] két külön szó. Az angol #emph[Indian] mindkettőt jelenti, ezért ott hosszabb kifejezések születtek.

Az Egyesült Államokban a #emph[Native American] és az #emph[American Indian] egyaránt használatos, és sokan az utóbbit választják, mert ez áll a szerződéseikben és a szövetségi törvényekben. Kanadában a hivatalos kifejezés #emph[First Nations], első nemzetek. Ha viszont megkérdezünk valakit, ritkán kapunk ilyen gyűjtőnevet. Azt fogja mondani, hogy ő oglala lakota, White Earth-i ojibwe vagy a hopik közül való, és sokszor a nemzetségét is hozzáteszi.

Az inuitok és az unanganok (aleutok) nem számítják magukat indiánnak. Más időben érkeztek, más nyelvcsaládhoz tartoznak, és a kanadai törvény is külön említi őket. Ugyanígy külön nép a métis, amely francia és skót prémkereskedők meg krí és ojibwe asszonyok családjaiból lett önálló nemzetté. A könyvben mindkettő szerepel, a saját nevén.

== Hányan vannak

#kep("/02_ILLUSZTRACIOK/nepszam.svg", 126.0mm, "1.2", [A 2020-⁠as amerikai és a 2021-⁠es kanadai népszámlálás adatai~#hiv(63, 72).])

A 2020-⁠as amerikai népszámláláson 9,7 millióan jelölték meg, hogy részben vagy egészben amerikai indiánok vagy alaszkai őslakosok. Tíz évvel korábban ez a szám 5,2 millió volt~#hiv(72). Ennyi gyerek nem született. A növekedés nagy része abból származik, hogy megváltozott a kérdőív, és többen vállalták fel vagy írták be egy-egy ősüket. A csak ezt az egy kategóriát jelölők 3,7 millióan voltak.

Kanadában 2021-⁠ben 1 807 250 őslakost számoltak: 1 048 405 embert az első nemzetekből, 624 220 métist és 70 545 inuitot~#hiv(63). Az átlagéletkoruk 33,6 év, nyolc évvel alacsonyabb, mint a többi kanadaié. Fiatal népekről van szó.

== Nemzet a nemzetben

Az Egyesült Államok 2026 elején 575 őslakos nemzetet ismert el szövetségi szinten. A legutóbbi az észak-karolinai lumbee, amelyet az 1880-⁠as évek óta tartó kérelmezés után 2025 decemberében vett fel a kongresszus~#hiv(13). Kanadában több mint hatszáz első nemzetet tartanak nyilván.

Az elismerés nem kulturális kitüntetés. Azt jelenti, hogy az adott nemzet kormánya és az állam kormánya között hivatalos viszony van. A nemzetnek lehet alkotmánya, bírósága, rendőrsége, iskolája, adórendszere, és eldöntheti, ki a polgára. A navahók földje nagyobb, mint Horvátország, a kormánya Window Rockban székel, és saját törvényei vannak.

A polgárság szabálya nemzetenként más. A cherokee nemzet polgára az lehet, akinek az őse szerepel egy 1906-⁠ban lezárt névjegyzéken, a származás arányától függetlenül. Más nemzetek a vérségi hányadhoz kötik, vagyis ahhoz, hogy a felmenők mekkora része volt nyilvántartott tag. Ezt a mértéket a szövetségi hivatal vezette be, és ma sokan vitatják. Egy génteszt sehol nem elég: a sejtekből legfeljebb távoli rokonság olvasható ki, a nemzethez tartozás jogi és családi kérdés.

#kep("/02_ILLUSZTRACIOK/szuveren.svg", 126.0mm, "1.3", [Három kormány egy területen. A nyilak a szerződéses és törvényi viszonyokat mutatják.])

== Hol élnek

A többség városban vagy városok közelében. Az ötvenes években a szövetségi kormány programmal csábította a családokat Chicagóba, Denverbe, Los Angelesbe, azzal a reménnyel, hogy a városban majd feloldódnak. Részben az ellenkezője történt. A különböző nemzetekből való fiatalok egymásra találtak, és a hetvenes évek mozgalmai a városi közösségi házakban kezdődtek~#hiv(70).

A rezervátum szó magyarul úgy hangzik, mint egy természetvédelmi terület. Valójában fenntartott föld: az a rész, amelyet egy nemzet a szerződésben #emph[magának tartott meg], amikor a többiről lemondott. Nem kapta, hanem megtartotta. Ez a különbség ma is pereket dönt el.

#place.flush()
#biz((("1.1", [Az indián gyűjtőnév, több száz külön nemzet tartozik alá. 2026 elején az Egyesült Államok 575 őslakos nemzetet ismert el.]), ("1.2", [A 2020-⁠as népszámláláson 9,7 millióan jelölték magukat részben vagy egészben őslakosnak.]), ("1.3", [A nemzethez tartozás jogi viszony, nem génteszt eredménye.]),), (("1.4", [A 2010 és 2020 közötti ugrásszerű növekedés főként az önbesorolás és a kérdőív változásából fakad.]),), (("1.5", [Hogyan szabják meg a nemzetek a polgárságot, ha a vérségi hányad szabálya néhány nemzedék alatt kiüríti a névjegyzéket?]),))

#place.flush()
#fejezet(2, "A föld hét arca", [Tundra, esőerdő, préri, sivatag: a táj nem döntötte el, hogyan éljenek az emberek, de megszabta, miből választhatnak.], c: kek)
A néprajz a tizenkilencedik század vége óta kulturális területekre osztja Észak-Amerikát. A felosztás hasznos, amíg emlékszünk rá, hogy a vonalakat múzeumok húzták, vitrinek berendezéséhez. Az emberek átjártak rajtuk, házasodtak, kereskedtek, költöztek. A síksági lovas népek jó része három nemzedékkel korábban még erdőben élt és kukoricát termesztett.

#kep("/02_ILLUSZTRACIOK/kultura.svg", 126.0mm, "2.1", [Kulturális területek a tizennyolcadik század végén, néhány nép nevével. A határok valójában átmenetek.])

== Északkelet és a Nagy-tavak

Lombos erdő, sok eső, hideg tél. Az irokéz nyelvű népek nagy, cölöppel védett falvakban éltek, a nők földjein kukorica, bab és tök nőtt. Az algonkin nyelvű szomszédok, köztük az ojibwék, a lenapék és a wampanoagok a mozgékonyabb életet választották: tavasszal juharcukrot főztek, nyáron halásztak és kertet műveltek, ősszel vadrizst arattak, télen kisebb csoportokban vadásztak.

#kep("/03_KEPEK_RENDEREK/fotok/kenu.jpg", 101.4mm, "2.2", [Ojibwe nyírkéreg kenu, Minnesota, 1910 körül. Két ember a vállán viszi át a vízválasztón, és kéreggel, gyantával az erdőben javítható.])

#kep("/03_KEPEK_RENDEREK/fotok/kane.jpg", 126.0mm, "2.3", [Ojibwe tábor, Paul Kane festménye, 1840-⁠es évek.])

== Délkelet

Hosszú tenyészidő, folyók, halban gazdag árterek. A creekek (muszkogik), a cherokee-k, a choctaw-k és a chickasaw-k városokban éltek, tanácsházzal és játszótérrel. A dombokra épített központok hagyománya itt tartott a legtovább: Hernando de Soto spanyol katonái 1540 körül még működő templomhalmokat láttak.

== A síkság

A Mississippitől a Sziklás-hegységig fűtenger húzódik, közepén kevés esővel. Az emberek többsége évezredeken át a folyóvölgyekben lakott, és ott művelte a földet. A mandanok és a hidatsák földházas falvai kereskedelmi csomópontok voltak a Missouri mentén. A lóval a tizennyolcadik században új élet nyílt, erről a kilencedik fejezet szól.

#kep("/03_KEPEK_RENDEREK/fotok/badlands.jpg", 126mm, "2.4", [A Badlands Dél-Dakotában. Lakota neve, a mako sica, rossz földet jelent, és onnan került át az angolba.], vag: 81mm)

== Délnyugat

Magas fennsíkok, kanyonok, évi kétszáz-négyszáz milliméter eső. Itt áll az Egyesült Államok legrégebben folyamatosan lakott néhány települése. Ácoma egy százméteres sziklatömb tetején, a hopik falvai három fennsík ujján, Taos kétoldalt egy patak mellett. A pueblo népek mellett élnek a navahók és az apacsok, akiknek a nyelve az alaszkai és kanadai erdők felé mutat: őseik északról jöttek, valószínűleg a tizenötödik század körül.

#kep("/03_KEPEK_RENDEREK/fotok/acoma.jpg", 126mm, "2.5", [Ácoma, az égi város, Új-Mexikóban. Legalább a tizenkettedik század óta lakott.], vag: 81mm)

== Kalifornia

Mediterrán éghajlat, tölgyesek, óceánpart, hegység. Itt élt a kontinens legsűrűbb népessége Mexikótól északra, és itt beszéltek a legtöbb nyelven: nagyjából nyolcvanon, egy Németországnál valamivel nagyobb területen. A kukorica helyett a makk volt a kenyér. A nők megtörték, forró kövekkel vízálló kosárban főzték meg, és előtte átmosással kivonták belőle a keserű csersavat.

== Északnyugati part

Mérsékelt övi esőerdő a hegyek és a tenger között. A lazac minden évben jött, a cédrus pedig házat, csónakot, ruhát és oszlopot adott. A tlingitek, haidák és kvakvakaʼwakvok földet nem műveltek, mégis állandó, rangsorolt társadalomban éltek, nemesekkel, közrendűekkel és rabszolgákkal~#hiv(2). Ez a példa sokáig zavarta a tudósokat, mert a tankönyv szerint rangsor csak földművelésből születik.

#kep("/03_KEPEK_RENDEREK/fotok/totembc.jpg", 126.0mm, "2.6", [Címeroszlopok és festett házak a gitxsan nép ʼKsan falujában, Brit Columbiában. A faragás egy család történetét és jogait mondja el, nem istenszobor.])

== Észak

A kanadai tajgában a krík és a dene népek a karibu, a jávorszarvas és a hal után jártak, kis csoportokban, óriási területen. A fák határán túl az inuitok földje kezdődik. A thule kultúrából származnak, amely nagyjából ezer éve indult Alaszkából kelet felé, és néhány nemzedék alatt elérte Grönlandot. Kutyaszán, kajak, átfordítható szigony, varrótűvel összeöltött vízhatlan ruha: olyan felszerelés, amelyből egyetlen elem sem hiányozhat.

#kep("/03_KEPEK_RENDEREK/fotok/inuit.jpg", 126.0mm, "2.7", [Inuit asszonyok a parton, grönlandi bálna bőrét és zsírját, muktukot szeletelnek, 2002.])

== A nagy medence

A Sziklás-hegység és a Sierra Nevada között lefolyástalan félsivatag fekszik. A shoshonék, pajúték és washók egy éven belül több tájat jártak be: fenyőmagért a hegyekbe, halért a tavakhoz, nyúlért a síkra mentek. Egy ilyen évhez pontosan tudni kellett, melyik völgyben mikor érik valami.

#place.flush()
#biz((("2.1", [Észak-Amerikában a legkülönbözőbb életmódok éltek egymás mellett, a városlakó földművestől a tengeri vadászig.]), ("2.2", [A kulturális területek múzeumi segédfogalmak, nem határok.]), ("2.3", [Kaliforniában beszéltek a legtöbb nyelven.]),), (("2.4", [A navahók és az apacsok ősei a 15. század körül értek a Délnyugatra.]), ("2.5", [Az északnyugati parton a lazac és a raktározás tette lehetővé a rangsorolt társadalmat.]),), (("2.6", [Pontosan mikor és milyen úton jutottak a dene nyelvű csoportok a Délnyugatra?]),))

#place.flush()
#fejezet(3, "Az első lábnyomok", [Egy kiszáradt tó partján valaki kisgyereket vitt a karján, néha letette, aztán sietett tovább. Ez több mint húszezer éve történt.], c: kek)
Új-Mexikóban, a White Sands hófehér gipszhomokja mellett egy egykori tó agyagjában emberi lábnyomok maradtak meg. Több ezer van belőlük, sok a gyereké és a kamaszé. Az egyik sorozat több mint egy kilométeren át követhető: egy vékony ember ment sietve észak felé, a karján időnként egy kisgyerekkel, és néhány óra múlva ugyanott visszajött, már egyedül. Közben egy óriáslajhár keresztezte a nyomait, megállt, és felágaskodott, mintha szagolná, ki járt arra.

#kep("/03_KEPEK_RENDEREK/fotok/whitesands.jpg", 126mm, "3.1", [Megkövült emberi lábnyomok a White Sands Nemzeti Parkban. Egyetlen fiatal, talán lány tizenkét lépése.], vag: 81mm)

2021-⁠ben a nyomok fölött és alatt talált vízinövénymagvakból 21 és 23 ezer év közötti kort mértek~#hiv(6). A kritikusok azt mondták, a vízinövény régi szenet vehetett fel a tóból, ezért öregebbnek látszik. 2023-⁠ban a kutatók szárazföldi fenyők virágporával és kvarcszemcsék fénykibocsátásával is megismételték a mérést~#hiv(55), 2025-⁠ben pedig egy másik csoport a tó iszapjából, két újabb laboratóriumban~#hiv(27). Mindegyik ugyanabba az időszakba esik.

== Miért borult fel minden

A huszadik század nagy részében volt egy tetszetős magyarázat. Eszerint az első emberek körülbelül 13 ezer éve léptek be Alaszkából, a visszahúzódó jégtáblák között megnyílt folyosón, és a jellegzetes, hornyolt clovisi lándzsahegyekkel vadásztak mamutra. A hegyek valódiak, a dátumuk is jó: 13 050 és 12 750 évvel ezelőttre esnek~#hiv(75). Csak nem ők voltak az elsők.

#kep("/03_KEPEK_RENDEREK/fotok/clovis.jpg", 126.0mm, "3.2", [Clovisi lándzsahegyek. A tövük közepén végigfutó horony, amelybe a nyél illett, egyetlen jól irányzott ütéssel készült.])

A chilei Monte Verde 14 500 éves táborhelye, a texasi Buttermilk Creek, az oregoni Paisley-barlangok emberi ürüléke mind régebbi. White Sands pedig a jégkorszak leghidegebb szakaszába viszi vissza az időt, amikor a szárazföldi folyosót kilométeres jég zárta el.

#kep("/02_ILLUSZTRACIOK/korai.svg", 126.0mm, "3.3", [A legkorábbi lelőhelyek és a jég. A vízszintes sáv a kormeghatározás tartománya.])

== Hogyan jöttek

A tenger szintje a jégkorszak csúcsán több mint száz méterrel alacsonyabb volt. Szibéria és Alaszka között nem keskeny híd, hanem Magyarországnál több mint tízszer nagyobb, füves, cserjés föld terült el, Beringia. Itt emberek élhettek évezredeken át.

#kep("/02_ILLUSZTRACIOK/beringia.svg", 126.0mm, "3.4", [Út a jég körül. A sárga folt Beringia ma tenger alatt fekvő földje, a piros szaggatott vonal a valószínű parti út.])

A genetika ezt a képet erősíti. Az amerikai őslakosok ősei nagyjából 23 ezer éve vagy valamivel később váltak el a szibériai és kelet-ázsiai rokonaiktól~#hiv(56). Egy 11 500 éves alaszkai csecsemő genomja olyan ágat mutatott meg, amely Beringiában maradt, míg mások délre mentek~#hiv(45). A déli ág aztán gyorsan kettévált, és ebből származik a két Amerika legtöbb őslakos népe.

A legvalószínűbb út a part mentén vezetett, csónakkal és gyalog, a tengeri moszaterdők halai, kagylói és fókái mentén. A régi partvonal azonban ma víz alatt van, a bizonyíték nagy része is ott lehet.

A dene nyelvű népek és az inuitok ősei később, külön hullámokban érkeztek.

== A clovisi gyerek és a kennewicki ember

Montanában 1968-⁠ban egy földgép clovisi eszközöket fordított ki a földből, okkerrel borítva, és velük egy kisfiú csontjait. 12 600 éves genomja azt mutatta, hogy a mai amerikai őslakosok nagy része közeli rokona~#hiv(58). 2014-⁠ben a helyi nemzetek képviselőivel együtt újra eltemették.

A Columbia folyónál 1996-⁠ban talált kennewicki ember története keserűbb volt. A 8500 éves csontvázat a környező népek Ősöregnek nevezték és eltemették volna, néhány kutató viszont a koponya alakjából arra következtetett, hogy nem indián. Húsz évig pereskedtek. A DNS végül a colville-i és más mai őslakos népekhez kötötte~#hiv(57), és 2017-⁠ben eltemették. A tanulság egyszerű: a családnak igaza volt, és a vizsgálat is ezt mutatta meg, amikor végre közösen végezték.

== A másik emlékezet

A hopik szerint a mostani a negyedik világ, amelybe egy nyíláson át másztak fel. A diné történet egymás fölé rakott, különböző színű világokról szól. A haudenosaunee elbeszélésben egy asszony zuhan le az égből, és a teknős hátára terített iszapból lesz a föld. Ezek a történetek nem útvonalleírások, és a gazdáik sem úgy használják őket. Azt mondják ki, hogy ez a föld nem lakóhely, hanem szülő. Húszezer év után nehéz ezt túlzásnak nevezni.

#place.flush()
#biz((("3.1", [Emberek éltek Észak-Amerikában a clovisi kultúra előtt.]), ("3.2", [A mai őslakos népek a jégkorszaki első telepesek leszármazottai, őseik Északkelet-Ázsiából jöttek.]), ("3.3", [A clovisi gyermek és a kennewicki ember genetikailag a mai őslakosok rokona.]),), (("3.4", [A White Sands lábnyomai 21–23 ezer évesek.]), ("3.5", [Az első csoportok legalább részben a csendes-óceáni part mentén haladtak dél felé.]),), (("3.6", [Mikor lépett az első ember Amerika földjére?]), ("3.7", [Mennyi ideig éltek Beringiában?]), ("3.8", [Miért ilyen ritka a 16 ezer évnél idősebb lelőhely?]),))

#place.flush()
#fejezet(4, "Három nővér", [Kukorica, bab, tök. Három növény, amely együtt jobban él, mint külön, és egy földrész étrendjét változtatta meg.], c: kek)
Egy haudenosaunee asszony május végén kis földhalmokat kapált össze, karnyújtásnyira egymástól. Mindegyik tetejébe néhány szem kukoricát tett. Amikor a hajtás arasznyi lett, babot ültetett mellé, később tököt a halmok közé. A három növényt nővéreknek hívják, és a kert úgy működik, ahogyan egy jó család.

#kep("/02_ILLUSZTRACIOK/nover.svg", 126.0mm, "4.1", [A három nővér halma. A kukorica karó, a bab nitrogénforrás, a tök élő talajtakaró.])

A kukorica szárán felkúszik a bab. A bab gyökérgumóiban élő baktériumok megkötik a levegő nitrogénjét, és a talajt táplálják. A tök nagy levele beárnyékolja a földet, így nem szárad ki, és elnyomja a gyomot; a szúrós szára a mosómedvét is távol tartja. A tányéron ugyanez folytatódik: a kukoricából hiányzó lizint a bab pótolja. Egy agronómiai vizsgálat szerint a haudenosaunee kertek hektáronként több energiát és fehérjét adtak, mint ha ugyanazokat a növényeket külön vetették volna~#hiv(46).

== A kukorica hosszú útja

A kukorica Dél-Mexikóból származik, ahol egy vadfűből, a teoszintéből nemesítették, mintegy kilencezer éve. A Délnyugatra nagyjából négyezer éve érkezett. Az északkeleti erdőkbe csak akkor juthatott el, amikor kialakultak a rövidebb nyárhoz és hosszabb nappalhoz szokott fajták, és igazi főétellé ott csak ezer évvel ezelőtt vált. A bab még később jött, 1300 körül. A híres hármas tehát fiatalabb, mint gondolnánk.

#kep("/03_KEPEK_RENDEREK/fotok/kukorica.jpg", 126mm, "4.2", [Keményszemű kukorica. A színes szemek nem díszítésre valók: minden falu megőrizte a saját fajtáit.], vag: 81mm)

A szem héját lúggal kell feltárni, különben hiányzik belőle a felvehető niacin, és aki csak kukoricán él, beteg lesz. Délen meszet, északon fahamut használtak. Amikor a kukorica Európába és az amerikai Délre a recept nélkül érkezett, a pellagra százezreket betegített meg.

== Amit előtte termesztettek

Kelet-Észak-Amerika a világ egyik önálló bölcsője a növénytermesztésnek. Itt nemesítették a napraforgót, egy tökfajtát, a mocsári parlagfüvet és a libatop egy nagy magvú változatát, négy-ötezer éve. A napraforgó meghódította a világot. A többi visszavadult vagy eltűnt, amikor a kukorica kiszorította, és csak száraz sziklaeresz alatt talált magraktárakból ismerjük.

== Kert, amely nem látszott kertnek

A gyarmatosítók üres vadont láttak. Leírásaikban mégis újra meg újra megjelenik, hogy az erdő olyan, mint egy park: szekérrel át lehet hajtani rajta. Ez égetés műve volt. A kis, gyakori, alacsony tűz megtisztítja az aljnövényzetet, friss füvet ad a szarvasnak, erősíti a bogyós bokrokat, és elveszi a nagy tűzvész tüzelőjét. A karuk és yurok erdőgazdák ma ismét égethetnek Kaliforniában, mert egy évszázadnyi tiltás után a hatóságok is belátták, hogy a fel nem égetett erdő egyszer egészen leég.

Ugyanez a gondosság látszik a vadrizstavaknál. Az anishinaabe arató a csónakból két könnyű pálcával veri le a szemet, és hagyja, hogy a java visszahulljon a vízbe. A jövő évi vetés így magától megtörténik.

#kep("/03_KEPEK_RENDEREK/fotok/vadrizs.jpg", 126mm, "4.3", [Feldolgozott vadrizs, Minnesota. Szárítás, pörkölés, taposás, szelelés: a csónaktól a tálig négy munka.], vag: 81mm)

== Mit adtak a világnak

Kukorica, napraforgó, tök, bab, juharszirup, áfonya, tőzegáfonya, pekándió, bölényhús, vadrizs: ezek északról. Délebbről burgonya, paradicsom, paprika, kakaó, vanília, dohány. A magyar konyha ma elképzelhetetlen paprika és kukorica nélkül. Egy őszi kukoricatábla az Alföldön éppúgy az indián földművesek öröksége, mint egy pueblo kertje.

Az út visszafelé is járt: búza, barack, juh, disznó, méhek, és velük a gyomok meg a kórokozók. A navahók juhot kaptak, és olyan szövésmesterséget építettek köré, amely nélkül ma el sem képzeljük őket.

#place.flush()
#biz((("4.1", [A kukorica Mexikóból jutott északra, és a Délnyugaton mintegy négyezer éve termesztik.]), ("4.2", [Kelet-Észak-Amerika önállóan is háziasított növényeket, köztük a napraforgót.]), ("4.3", [A tájat szándékos égetéssel alakították.]),), (("4.4", [A kukorica, bab és tök hármasa az északkeleti erdőkben csak 1300 körül állt össze.]), ("4.5", [A közös vetés tápértéke hektáronként nagyobb, mint a külön vetésé.]),), (("4.6", [Mekkora területet formált az emberi tűz Kelet-Észak-Amerikában? Ezen ökológusok és régészek máig vitatkoznak.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Második rész], [Történet], 2, voros, ((5, [Halmok és városok]), (6, [Kőházak a sivatagban]), (7, [A hosszúház népe]), (8, [Két világ partja]), (9, [A ló érkezése]), (10, [A Könnyek útja]), (11, [A síkság háborúja]), (12, [Az elvett gyerekek]), (13, [Visszatérés]),))

#fejezet(5, "Halmok és városok", [Mire Rómát megalapították, a Mississippi mentén már ezeréves földművek álltak. Mire a tatárok Magyarországra értek, a legnagyobb indián város túl volt a fénykorán.], c: voros)
Louisianában, egy fakitermelés után, 1981-⁠ben egy helybeli asszony, Reca Bamburg Jones szokatlanul szabályos rendet látott a dombokban. A tizenegy halom, amelyet egy ovális gát köt össze, 5400 éves. Watson Brake öregebb, mint Gíza piramisai, és olyan emberek építették, akik nem termesztettek semmit: halásztak, vadásztak, vízicsigát gyűjtöttek~#hiv(60).

A régi tankönyvi sorrend szerint előbb jön a földművelés, aztán a felesleg, aztán a főnök, és csak legvégül a nagy építkezés. Watson Brake kihagyta az első hármat.

#kep("/02_ILLUSZTRACIOK/halmok.svg", 126.0mm, "5.1", [Földhalmok egymás mellett, azonos léptékben. A gízai Nagy Piramis körvonala összehasonlításul.])

== Poverty Point

Kétezer évvel később és száz kilométerrel arrébb hat, egymásba illesztett félkör alakú földgát épült, összesen tizenegynéhány kilométer hosszan, és mellettük egy huszonkét méter magas halom. A rétegek között nincs esőmosta felület és gyökérnyom, ezért a kutatók szerint a nagy halom 230 ezer köbméter földjét három hónapon belül összehordták~#hiv(51). Kosárban, háton. Ehhez több ezer embernek kellett összegyűlnie, etetnie egymást, és egyetértenie abban, mit csinál.

A helyszínre rezet hoztak a Nagy-tavaktól és követ több mint ezer kilométerről. Hogy miért, azt nem tudjuk. Írás nem maradt, sír alig, palota egy sincs.

#kep("/03_KEPEK_RENDEREK/fotok/povertypoint.jpg", 126mm, "5.2", [Poverty Point egyik halma, Louisiana. A lejtőn ma fű nő, háromezer-négyszáz éve frissen hordott föld volt.], vag: 81mm)

== Hopewell

Az időszámításunk kezdete körüli ötszáz évben az Ohio folyó völgyében földgeometria született: négyzetek, körök, nyolcszögek, akkora területen, hogy belülről senki nem látja át őket egyben. A newarki nyolcszög tengelye arra a pontra mutat, ahol a hold tizennyolc és fél évenként a legészakabbra kel. Nyolc ilyen együttes 2023-⁠ban felkerült a világörökségi listára.

A sírokba obszidián került a Yellowstone vidékéről, cápafog és kagyló a tengerpartról, csillám az Appalache-hegységből. Ebből nem következik birodalom. A lakóhelyek kicsik voltak, néhány család egy tisztáson. Úgy tűnik, az emberek messziről zarándokoltak ide, és vittek magukkal valamit, ami megmutatta, honnan jöttek.

#kep("/03_KEPEK_RENDEREK/fotok/hopewell.jpg", 117.2mm, "5.3", [Csillámból kivágott kígyó, Hopewell-kultúra, Ohio. A csillámlemezt több száz kilométerről hozták.])

#kep("/03_KEPEK_RENDEREK/fotok/serpent.jpg", 126mm, "5.4", [A Kígyóhalom Ohióban, mintegy négyszáz méter hosszú. A korát ma is vitatják.], vag: 81mm)

== Cahokia

1050 körül a mai St. Louis mellett, ahol a Missouri a Mississippibe ömlik, néhány évtized alatt város lett egy falucsoportból. A főteret, amely nagyobb harminc futballpályánál, előbb simára egyengették. Fölötte áll a Szerzetesek halma, harminc méter magas, az alapja vetekszik a gízai Nagy Piramiséval. Mintegy 120 halom vette körül, és cölöpökből körbe állított napóra jelezte a napfordulót.

#kep("/02_ILLUSZTRACIOK/cahokia.svg", 126.0mm, "5.5", [Cahokia középső része, vázlatos alaprajz. A földművek helye a régészeti térképeket követi, egyszerűsítve.])

A csúcson tíz-húsz ezer ember élhetett benne~#hiv(53). Ennyien Londonban is csak valamivel többen laktak akkor. A mai Egyesült Államok területén egyetlen város sem lett nála nagyobb egészen a tizennyolcadik század végéig.

#kep("/03_KEPEK_RENDEREK/kesz/cahokia.jpg", 126mm, "5.6", [Rekonstrukció: Cahokia nagy tere, a Szerzetesek halma és a cölöpfal 1200 körül, madártávlatból.], vag: 81mm)

A 72-⁠es halom alatt egy férfi feküdt húszezer kagylógyöngyből kirakott, madár formájú leplen. Körülötte más sírok, köztük több tucat fiatal nőé, akiket egyszerre temettek el, minden jel szerint áldozatként. Cahokia nem volt békés paradicsom. Rangsorolt város volt, hatalommal és erőszakkal, ahogy a világ más korai városai is.

Kedvelt játékuk, a csanki, túlélte a várost. Egy kőkorongot gurítottak el, és lándzsákat hajítottak utána: az nyert, aki a legközelebb dobott ahhoz a ponthoz, ahol a korong megáll. Szenvedélyesen fogadtak rá, évszázadokkal később is.

#kep("/03_KEPEK_RENDEREK/fotok/monks.jpg", 126mm, "5.7", [A Szerzetesek halma ma. A nevét a trappista szerzetesekről kapta, akik a 19. század elején a szomszédos halmon éltek.], vag: 81mm)

== A csend

1175 körül cölöpfal épült a belváros köré, kétszer is megújították. 1200 után a népesség fogyni kezdett, 1350-⁠re a város kiürült. A közeli tó iszapjában megőrzött emberi ürülék nyomai ugyanezt a görbét rajzolják ki, és mellettük nagy áradás meg száraz nyarak jele látszik 1150 körül~#hiv(77). 2025-⁠ben egy közel öttonnás oszlop évgyűrűiből kiderült, hogy a fát 1124 körül vágták ki, és legalább 180 kilométerről szállították ide~#hiv(37). Ez volt a csúcs. Egy nemzedékkel később már senki nem állított ekkorát.

Az utódok nem tűntek el. Az osage, a quapaw, az omaha és más, dhegiha nyelvű népek hagyománya ide, a két folyó találkozásához vezet vissza. A templomhalmos városok pedig délen, Etowahban, Moundville-ben és tucatnyi más helyen tovább virágoztak.

#place.flush()
#biz((("5.1", [Észak-Amerikában több mint ötezer éve épültek nagy földművek, eleinte földművelés nélkül élő közösségek kezén.]), ("5.2", [Cahokia a mai Egyesült Államok területének legnagyobb városa volt az európaiak előtt.]), ("5.3", [A halmokat a mai őslakos népek ősei emelték.]),), (("5.4", [Cahokia lakossága a csúcson tíz-húsz ezer fő volt.]), ("5.5", [A hanyatlásban árvíz, aszály és belső feszültség is szerepet játszott.]), ("5.6", [Poverty Point nagy halma néhány hónap alatt készült el.]),), (("5.7", [Milyen nyelven beszéltek Cahokiában?]), ("5.8", [Mire szolgáltak Poverty Point gátjai?]), ("5.9", [Mikor épült a Kígyóhalom?]),))

#place.flush()
#fejezet(6, "Kőházak a sivatagban", [Chaco kanyonjában négyemeletes épületek álltak, amikor Európában a legtöbb falu sárból volt. Aztán az emberek elmentek, és pontosan tudjuk, hova.], c: voros)
Új-Mexikó északnyugati sarkában van egy sekély, fátlan kanyon, ahol évente alig húsz centiméter eső esik, és a tél fagyos. Éppen itt épült fel 850 és 1150 között a Délnyugat legnagyobb épületegyüttese. A legnagyobb ház, a Pueblo Bonito mintegy 650–800 szobából állt, helyenként négy szintben, félkör alakban egy tér köré rendezve.

#kep("/03_KEPEK_RENDEREK/fotok/bonito.jpg", 126.0mm, "6.1", [Pueblo Bonito a Chaco-kanyonban, a sziklaperemről. A kerek mélyedések a kivák, a közösségi termek.])

#kep("/02_ILLUSZTRACIOK/bonito.svg", 126.0mm, "6.2", [Pueblo Bonito alaprajza, egyszerűsítve. A középfal majdnem pontosan észak-déli irányú.])

A gerendákhoz fa kellett. A kanyonban nem volt. A becslések szerint 200 ezernél több fatörzset cipeltek ide 75 kilométernél messzebbi hegyekből, igavonó állat és kerék nélkül. A falak vékony homokkőlapokból készültek, olyan pontosan rakva, hogy ma is csábítják a szemet, pedig eredetileg vakolat fedte őket.

== Csokoládé és papagájok

Hengeres cserépedények alján 2009-⁠ben kakaó nyomát találták meg~#hiv(14). A legközelebbi kakaófa kétezer kilométerre délre nőtt. A szobákból skarlátarák csontjai is előkerültek: a madarakat élve hozták Mexikó trópusi részéről, és egyes szobákban nevelték őket, a legkorábbiakat már 900 körül~#hiv(76).

Az egyik szobában tizennégy embert temettek el, generációkon át, türkizgyöngyök ezrei között. A DNS azt mutatta, hogy anyai ágon rokonok voltak: háromszázharminc éven át ugyanaz a családvonal kapta a legrangosabb helyet~#hiv(36). A mai pueblo népek közül több ma is anyai ágon számolja a nemzetséget.

#kepalvo("/03_KEPEK_RENDEREK/fotok/bogre.jpg", 78.0mm, "6.3", [Fekete-fehér bögre a Mesa Verde vidékéről, Utah, a 13. századból.])

== Utak a semmibe

Chacóból nyílegyenes, kilenc méter széles utak indulnak ki. Dombot nem kerülnek, lépcsőt vágtak a sziklába. Kerék nélkül ilyen szélességnek nincs gyakorlati értelme. A pueblo népek szerint az út emlék és kapcsolat, a szellemek is járnak rajta. A Fajada-szirt tetején három kőlap úgy engedi át a napfényt, hogy délben, a nyári napfordulón fénytőr hasít ketté egy vésett spirált. A kőlapok 1989-⁠re elmozdultak a sok látogató miatt, azóta a szirtre nem lehet felmenni.

== Lakások a sziklafalban

1190 után a mai Colorado délnyugati részén, Mesa Verdén az emberek a fennsík tetejéről a sziklaereszek alá költöztek. A Sziklapalota mintegy 150 szobából és több mint húsz kivából áll. Télen besüt a nap, nyáron árnyékban van. A legvalószínűbb ok mégsem a kényelem, hanem a félelem: ekkoriban égett falvak és erőszakos halál nyomai sűrűsödnek a környéken.

#kep("/03_KEPEK_RENDEREK/fotok/cliffpalace.jpg", 126mm, "6.4", [A Sziklapalota Mesa Verdén, Colorado. Kevesebb mint száz évig lakták.], vag: 81mm)

#kep("/02_ILLUSZTRACIOK/kiva.svg", 126.0mm, "6.5", [Kiva metszetben. A padlón lévő kis nyílás, a szipapu a világba való feljövetel helyére emlékeztet.])

A 13. század végén rövid idő alatt az egész vidék kiürült. A fák évgyűrűi 1276 és 1299 között súlyos aszályt mutatnak. Maga az aszály azonban nem magyaráz meg mindent: ezernyi év évgyűrűit és lelőhelyeit összevetve látszik, hogy a pueblo társadalmak többször is felbomlottak és újraszerveződtek, amikor a kukoricatermesztésre jó területek összezsugorodtak~#hiv(8).

== Nem tűntek el

A régi útikönyvek „eltűnt anaszázikról” beszélnek. A szó navahó eredetű, és nagyjából ősi idegeneket jelent, a pueblo népek ezért nem kedvelik. Az emberek pedig nem tűntek el. Délre és keletre költöztek, a Rio Grande mentére, Zuniba, Ácomába, a hopi fennsíkokra, és ma is tudják, melyik nemzetség melyik romból jött.

#kep("/03_KEPEK_RENDEREK/fotok/taos.jpg", 126mm, "6.6", [Taos Pueblo. A vályogépületeket minden évben újratapasztják, és ma is laknak bennük.], vag: 81mm)

Taosban a főépület legalább hatszáz éve áll. Áram és vezetékes víz nincs benne, mert a közösség így döntött.

#kep("/03_KEPEK_RENDEREK/fotok/kiva.jpg", 126mm, "6.7", [Helyreállított kiva egy sziklaeresz alatt, Bandelier, Új-Mexikó. A létra a tetőnyíláson át vezet le.], vag: 81mm)

== Paquimé, a papagájok városa

A mexikói Chihuahuában, háromszáz kilométerre délre a mai határtól áll Paquimé, spanyol nevén Casas Grandes. Többszintes vályogházak, vízvezeték, labdapálya, és agyagból épített ketrecek, amelyekben arákat neveltek. A mexikói régészeti intézet papagájháznak nevezi az egyik épületet, mert több száz madár maradványát találták meg itt~#hiv(32). A város a tizennegyedik században élte fénykorát, amikor Chaco már üresen állt, és türkizt, kagylót, rezet közvetített észak és dél között.

A határ, amelyet ma folyó és kerítés jelez, tehát a régi világnak nem a széle volt, hanem a közepe.

#kep("/03_KEPEK_RENDEREK/fotok/paquime.jpg", 126mm, "6.8", [Paquimé vályogból épített madárketrecei: egymás melletti, szűk rekeszek az arák számára.], vag: 81mm)

== Akik vizet vezettek

A mai Phoenix alatt a hohokam nép több mint ezer éven át kézzel ásott csatornákat, összesen sok száz kilométer hosszan, a lejtést néhány centiméter pontossággal tartva. Amikor a 19. század végén a telepesek öntözni kezdtek, a régi árkokat takarították ki. Innen a város neve: a hamvaiból feltámadó madár.

#place.flush()
#biz((("6.1", [Chaco nagy házait 850 és 1150 között a mai pueblo népek ősei építették.]), ("6.2", [A kanyonba kakaó és élő arák érkeztek Mexikó távoli vidékeiről.]), ("6.3", [Mesa Verde vidéke a 13. század végén kiürült, lakói délre és keletre költöztek.]),), (("6.4", [Chaco vezető rétegében anyai ágon öröklődött a rang.]), ("6.5", [A kivándorlásban aszály, háborúskodás és vallási változás együtt hatott.]),), (("6.6", [Hányan laktak állandóan Chacóban: néhány százan vagy több ezren?]), ("6.7", [Milyen hatalom tartotta össze a vidéket?]),))

#place.flush()
#fejezet(7, "A hosszúház népe", [Öt nép abbahagyta egymás gyilkolását, és olyan szövetséget kötött, amely ma is ülésezik.], c: voros)
A történetet így mesélik. Volt idő, amikor az öt nép, a mohawk, az oneida, az onondaga, a cayuga és a seneca véget nem érő vérbosszúban élt. Ekkor a huronok földjéről, fehér kőcsónakban megérkezett a Béketeremtő. Az első, aki elfogadta a szavát, egy asszony volt, Jigonhsasee, aki addig minden harcost szó nélkül megvendégelt a házában. A második egy férfi, akit Hiawathának hívnak, és aki elveszítette a lányait. A gyász annyira megülte az elméjét, hogy az erdőben bolyongott, és kagylókat fűzött fel. A Béketeremtő elvette tőle a gyöngyfüzéreket, és velük mondta ki a vigasz szavait: letörlöm a könnyedet, hogy láss, kitisztítom a füledet, hogy hallj, kinyitom a torkodat, hogy beszélj.

Az utolsó ellenálló Tadodaho volt, az onondagák rettegett főnöke, akinek a haja kígyókból állt. Nem ölték meg. Kifésülték a kígyókat a hajából, és ő lett a tanács elnöke. A tisztség neve máig Tadodaho.

#kep("/03_KEPEK_RENDEREK/fotok/wampum.jpg", 126.0mm, "7.1", [Hiawatha öve, régi felvételen. Négy négyzet és egy fa: öt nép, egy szövetség. Az öv ma az Onondaga Nemzetnél van.])

== A Nagy Törvény

A szövetség alapja a #emph[Kaianere’kó:wa], a Nagy Törvény, amelyet szóban, több nap alatt mondanak el. Az öt nép egyetlen hosszúháznak képzeli magát, amely kelet-nyugati irányban fekszik a mai New York államon át. A mohawkok a keleti ajtó őrzői, a senecák a nyugatié, középen, Onondagában ég a tanácstűz. 1722-⁠ben délről csatlakozott a tuscarora nép, azóta hat nemzetről beszélünk.

#kep("/02_ILLUSZTRACIOK/liga.svg", 126.0mm, "7.2", [A tanács rendje. A döntés körbejár, és csak egyhangúlag születik meg.])

A tanácsban hagyomány szerint ötven főnök ül. Mindegyiket egy nemzetség legidősebb asszonya, a nemzetséganya jelöli, és ő is hívja vissza, ha háromszori figyelmeztetés után sem viselkedik méltóan. A döntés egyhangú: ha valaki nem ért egyet, tovább beszélnek. A nők szavazata tehát nem kedvesség volt, hanem alkotmányos rend, évszázadokkal azelőtt, hogy bármelyik európai országban felmerült volna.

#kep("/03_KEPEK_RENDEREK/fotok/nemzetseganya.jpg", 126.0mm, "7.3", [Wakerahkáhtste Louise McDonald Herne (középen), a mohawk nemzet medve nemzetségének anyja, egy 2024-⁠es washingtoni béketalálkozón.])

== Mikor kezdődött

A hagyomány szerint a senecák akkor csatlakoztak, amikor a nap elsötétült a kukoricaérés idején. Két kutató az 1142. augusztus 31-⁠i napfogyatkozást javasolta~#hiv(42). Más történészek szerint a régészet inkább a tizenötödik-tizenhatodik századot támogatja, amikor a szétszórt falvak nagy, védett településekké olvadnak össze~#hiv(22). A kérdés azért kényes, mert ebből következik, mennyi idős Észak-Amerika legrégebbi működő szövetsége. Egy biztos: jóval öregebb, mint az Egyesült Államok.

== A ház

Egy hosszúház húsz-negyven méteres volt, néha hatvannál is több. Meghajlított fiatal fákból készült a váza, szilfakéreg a burkolata. Középen folyosó futott, tűzhelyek sorával, és minden tűznél két család élt, egymással szemben. A ház az asszonyoké volt. Ha egy férfi megnősült, ő költözött a felesége anyjának házába, és a gyerekek az anya nemzetségébe tartoztak: a medvéhez, a farkashoz, a teknőshöz vagy másikhoz.

#kep("/03_KEPEK_RENDEREK/kesz/hosszuhaz.jpg", 126mm, "7.4", [Rekonstrukció: hosszúházas falu cölöpfallal, kukoricaföldekkel, kora ősszel.], vag: 81mm)

#kep("/02_ILLUSZTRACIOK/hosszuhaz.svg", 126.0mm, "7.5", [Hosszúház belseje felülnézetben és metszetben.])

== Béke és háború

A szövetség befelé békét jelentett, kifelé hatalmat. A tizenhetedik században, holland és angol lőfegyverrel a kézben, a haudenosaunee csapatok szétverték a huron, az erie és a semleges nép szövetségét. A hódpréem kereskedelme hajtotta őket, és a járványok: a meghaltak helyét elfogott és örökbe fogadott emberekkel töltötték be. Egyes falvakban a lakók többsége másutt született.

Az amerikai függetlenségi háború szétszakította a hosszúházat. A mohawkok nagy része Thayendanegea, angol nevén Joseph Brant vezetésével az angolok oldalán harcolt, az oneidák többsége a felkelőkén. 1779-⁠ben George Washington parancsára Sullivan tábornok negyven várost égetett fel, a gyümölcsösökkel és a raktárakkal együtt. A senecák azóta is úgy nevezik az elnököt, minden elnököt: #emph[Hanödaga:yas], a városok elpusztítója.

#kepalvo("/03_KEPEK_RENDEREK/fotok/brant.jpg", 78.0mm, "7.6", [Thayendanegea (Joseph Brant) mohawk vezető, Gilbert Stuart festménye, 1786.])

== Volt-e hatása az amerikai alkotmányra

1988-⁠ban a kongresszus határozatban köszönte meg a szövetség példáját. Annyi igaz, hogy Benjamin Franklin ismerte és idézte a hat nemzet szövetségét, és Canasatego onondaga szónok már 1744-⁠ben egységet ajánlott a gyarmatoknak. Azt viszont a történészek többsége nem fogadja el, hogy az 1787-⁠es alkotmány szövege a Nagy Törvényt másolná. Van benne egy beszédes különbség: a nők szerepét senki nem vette át.

A szövetség útlevelet ad ki, amellyel lakrosszcsapata a világ sok országába beutazott. Két évszázadnyi nyomás után is saját magát tartja államnak, és a tanács ma is összeül Onondagában.

#place.flush()
#biz((("7.1", [A haudenosaunee szövetség ma is működő politikai közösség, jóval régebbi az Egyesült Államoknál.]), ("7.2", [A főnököket a nemzetséganyák jelölik és hívják vissza.]), ("7.3", [A tanács egyhangúan dönt.]),), (("7.4", [A szövetség legkésőbb a tizenhatodik századra összeállt.]), ("7.5", [A tizenhetedik századi háborúkat a prémkereskedelem és a járványok okozta emberveszteség együtt hajtotta.]),), (("7.6", [Az 1142-⁠es napfogyatkozás valóban a csatlakozás napja volt?]), ("7.7", [Mekkora hatást tett a szövetség példája az amerikai alapítókra?]),))

#place.flush()
#fejezet(8, "Két világ partja", [A találkozás elején az európaiak voltak a vendégek. Éhesek, betegek, kevesen. A vendéglátók úgy gondolták, el lehet bánni velük.], c: voros)
1021-⁠ben valaki fémszerszámmal fákat vágott ki Új-Fundland északi csúcsán. Az évet onnan tudjuk, hogy a fák gyűrűiben megmaradt egy 993-⁠as napvihar nyoma, és attól lehet számolni~#hiv(38). A vikingek telepe, L’Anse aux Meadows néhány évig állt. A sagák szerint azért mentek el, mert a helyiek többen voltak és harcoltak.

Ötszáz évvel később más volt a helyzet. A halászok, kereskedők, rabszolgavadászok hajói mögött egész gyarmatosító államok álltak, és velük jött valami, amit senki nem látott.

== A láthatatlan hajóutas

A himlő, a kanyaró, az influenza, a tífusz Eurázsiában évezredek óta gyerekbetegség volt vagy azzá szelídült. Amerikában mindenkit egyszerre ért, gyereket, szülőt, nagyszülőt, így nem maradt, aki vizet hozzon és kukoricát főzzön. 1616 és 1619 között Új-Anglia partvidékén egy járvány helyenként a lakosság kilenctizedét vitte el. Amikor a #emph[Mayflower] utasai 1620-⁠ban partra szálltak, egy kihalt wampanoag falu, Patuxet helyére építkeztek, készen talált szántókra.

A himlő nem magától győzött. Ott pusztított a legjobban, ahol háború, éhezés, rabszolgavadászat vagy kényszerű összeköltözés törte meg az embereket~#hiv(35). A Délkeleten a tizenhetedik század végén tízezreket hurcoltak el angol ültetvényekre és a szigetekre. Az indiánok rabszolgasága kevesebbet emlegetett történet, pedig a kontinens több vidékén évszázadokig tartott~#hiv(59).

#kep("/02_ILLUSZTRACIOK/nepesseg.svg", 126.0mm, "8.1", [Az őslakos népesség a mai Egyesült Államok területén. A 19. század előtti számok becslések, a sáv a bizonytalanságot mutatja~#hiv(68, 72).])

== Pokahontasz, aki nem az volt

1607-⁠ben Jamestown angoljai egy szervezett ország közepén szálltak partra. Tsenacommacah harminc törzsének legfőbb főnöke, akit az angolok Powhatannak hívtak, élelmet adott nekik, és alattvalóként kezelte őket. A lánya, Matoaka, becenevén Pocahontas, ekkor tíz-tizenegy éves lehetett. Hogy megmentette-e John Smith életét, azt csak Smith állította, tizenhét évvel később.

Ami biztos: 1613-⁠ban az angolok elrabolták és túszként tartották. Megkeresztelték, feleségül ment John Rolfe dohánytermesztőhöz, Londonban bemutatták a királyi udvarban, és 1617-⁠ben, hazaindulás előtt Gravesendben meghalt. Húszéves volt vagy alig több.

#kepalvo("/03_KEPEK_RENDEREK/fotok/pokahontasz.jpg", 78.0mm, "8.2", [Matoaka, azaz Pocahontas. Festmény az 1616-⁠os londoni metszet után, az egyetlen, amely életében készült róla.])

== Hálaadás és utána

Tisquantum, a patuxeti férfi, akit angol kapitány rabolt el és adott el Spanyolországban, Londonon át hazajutott, és üres falut talált. Ő tolmácsolt a telepeseknek. Az 1621-⁠es őszi lakoma valóban megtörtént, nagyjából kilencven wampanoag és ötven angol részvételével. Szövetség volt, nem idill: a wampanoagok vezetője, Ousamequin segítséget keresett a járvány után erősebbé vált szomszédai ellen.

1637-⁠ben angol csapatok a Mystic folyónál felgyújtottak egy pequot falut, és több száz embert, többségében nőt és gyereket megöltek. Ousamequin fia, Metacomet 1675-⁠ben nagy szövetséget szervezett a gyarmatok ellen. A háborúban a lakosság arányához mérve több telepes halt meg, mint bármelyik későbbi amerikai háborúban, az őslakosoknak pedig talán a negyven százaléka. Metacomet fejét huszonöt évig közszemlén tartották Plymouthban.

== 1680, a pueblók éve

Új-Mexikóban a spanyolok 1598-⁠tól uralkodtak. Kukoricaadót és munkát követeltek, a ferences barátok elégették a kacsinák maszkjait, és 1675-⁠ben negyvenhét vallási vezetőt varázslás vádjával megkorbácsoltak. Az egyikük egy Ohkay Owingeh-i férfi volt, Po’pay.

Öt évvel később futárok indultak csomós zsinórral a falvakba. Minden nap kibontottak egy csomót. Az utolsó 1680. augusztus elején fogyott el, és mintegy két tucat, különböző nyelvet beszélő közösség egyszerre támadt. Négyszáz spanyol halt meg, köztük huszonegy szerzetes, a többi kétezer El Pasóig menekült. Tizenkét évig Új-Mexikó újra a pueblóké volt~#hiv(39). Amikor a spanyolok 1692-⁠ben visszatértek, a régi kényszermunkarendszert már nem merték visszaállítani, a kacsinák pedig ma is táncolnak.

Ez Észak-Amerika legsikeresebb felkelése. Po’pay szobra 2005 óta az amerikai törvényhozás épületében áll, a csomós zsinórral a kezében.

== A hódprém világa

Északon más viszony alakult ki. A franciáknak nem föld kellett, hanem prém, és azt csak az indiánok tudták szerezni. A Nagy-tavak vidékén így évszázadnyi időre létrejött egy köztes tér, ahol egyik fél sem tudott parancsolni a másiknak: a vitás ügyeket ajándékkal, házassággal, félreértésekből született közös szokásokkal intézték~#hiv(78). Egy hódprémért üstöt, baltát, takarót, puskát adtak. Az üst megkönnyítette az életet, a puska felborította az egyensúlyt, a pálinka szétmart mindent.

Amikor 1763-⁠ban Franciaország kivonult, az angolok megszüntették az ajándékozást. Pontiac odawa vezető és szövetségesei még abban az évben nyolc erődöt foglaltak el. A király erre kijelentette, hogy az Appalache-hegységtől nyugatra a föld az indiánoké, és csak a korona vásárolhat belőle. A földspekulánsok, köztük Washington, nem örültek~#hiv(10). Tizenhárom évvel később a Függetlenségi Nyilatkozat a sérelmek közé vette a dolgot, és „könyörtelen indián vademberekről” írt.

#place.flush()
#biz((("8.1", [A járványok Észak-Amerika őslakosságának nagy részét elpusztították.]), ("8.2", [Az 1680-⁠as pueblo felkelés kiűzte a spanyolokat Új-Mexikóból, tizenkét évre.]), ("8.3", [A vikingek 1021-⁠ben jártak Új-Fundlandon.]), ("8.4", [Pocahontast az angolok 1613-⁠ban túszként fogták el.]),), (("8.5", [A járványok pusztítását a háború, a rabszolgavadászat és az éhezés sokszorozta meg.]), ("8.6", [A mai Egyesült Államok és Kanada népessége 1492-⁠ben több millió volt.]),), (("8.7", [Mekkora volt pontosan a népesség 1492-⁠ben? A becslések kétmilliótól tizennyolcmillióig terjednek.]),))

#place.flush()
#fejezet(9, "A ló érkezése", [Két évszázad elég volt hozzá, hogy a gyalogos vadászokból a világ legjobb lovasai legyenek. Aztán még egy, hogy mindent elveszítsenek, csak a lovat nem.], c: voros)
A ló Amerikában fejlődött ki, átvándorolt Ázsiába, itt pedig a jégkorszak végén kihalt. A spanyolok hajóin tért haza. A síkság népei #emph[szent kutyának], #emph[jávorkutyának], #emph[nagy kutyának] nevezték el, mert addig a kutya húzta a rudakra kötött terhet.

A régi elbeszélés szerint a lovak az 1680-⁠as pueblo felkelés után szabadultak el és terjedtek észak felé. 2023-⁠ban több mint nyolcvan kutató, köztük lakota, comanche és pawnee szakemberek vizsgálták meg régi lócsontok korát, DNS-ét és fogazatát. Kiderült, hogy Wyomingban és Nebraskában már a tizenhetedik század első felében tartottak, etettek, gyógyítottak és szertartással temettek lovakat, évtizedekkel a felkelés és bármelyik európai szemtanú előtt~#hiv(67). A népek szóbeli hagyománya ezt eddig is állította.

#kep("/02_ILLUSZTRACIOK/lo.svg", 126.0mm, "9.1", [A ló útja észak felé. Az évszámok közelítő értékek, a sárga terület az, ahol a 2023-⁠as vizsgálat 1650 előtti lovakat talált.])

== Mi változott meg

Egy ló négyszer annyit visz, mint egy kutya, és kétszer olyan messzire. A sátor nagyobb lett, a tartalék több, az öregeket nem kellett hátrahagyni. A bölényvadászat, amely addig gyalogos hajtóvadászat volt sziklaperemhez vagy karámhoz, néhány perces vágtává rövidült.

A testmagasság jól mutatja, mit evett egy nép. A tizenkilencedik század közepén a síksági férfiak átlagosan 172–173 centiméter magasak voltak, ekkor valószínűleg a legmagasabbak a világon~#hiv(64).

#kep("/03_KEPEK_RENDEREK/fotok/catlin.jpg", 104.2mm, "9.2", [Comanche harcosok vadló befogása közben, George Catlin festménye az 1830-⁠as évekből.])

Az éremnek volt másik oldala. A ló vagyon volt, a vagyon pedig egyenlőtlenség. A legelő eltartott egy csordát vagy a bölényeket, de a kettőt együtt aszályos években nem. A hideg északon a lovak telente pusztultak, délen elszaporodtak, és mindkét helyen másfajta társadalom született~#hiv(31).

#kep("/03_KEPEK_RENDEREK/fotok/loverseny.jpg", 123.7mm, "9.3", [Lóverseny a sziúknál, Fort Pierre közelében, Karl Bodmer rajza után, 1833–34.])

== Comanche birodalom

A comanche-ok a hegyekből jöttek le a déli síkságra 1700 körül. Száz évvel később ők szabták meg, ki kereskedhet Texas és Új-Mexikó között. Lovat neveltek és raboltak, bölényt vadásztak, foglyokat ejtettek és adtak el, és több ezer embert fogadtak be. Spanyol kormányzók ajándékokkal vásárolták meg a békéjüket. 1786 februárjában Ecueracapa, akit Vasingnek is hívtak, ünnepélyesen bevonult Santa Fébe Juan Bautista de Anza kormányzóhoz. Spanyol zászlót és szablyát kapott, a népe pedig piacot Pecosban és Taosban. A békét Új-Mexikóban nagyjából harmincöt éven át mindkét fél megtartotta, amíg a spanyol uralom tartott~#hiv(48). Egy történész egyenesen birodalomnak nevezi, amit felépítettek~#hiv(30).

#kep("/03_KEPEK_RENDEREK/fotok/comanche.jpg", 126.0mm, "9.4", [Ako comanche harcos a lovával, 1892.])

== Lakota Amerika

A lakoták még a tizenhetedik században is a mai Minnesota tavai mellett éltek. Fegyvert a kelettől kaptak, lovat a nyugattól, és ott álltak, ahol a kettő összeért. A tizennyolcadik század végére átkeltek a Missourin. A Fekete-hegyeket, lakotául #emph[Pahá Sápa], hét csillaggal és a teremtéssel kötik össze, és #emph[a világ szívének] nevezik.

#kep("/03_KEPEK_RENDEREK/fotok/blackhills.jpg", 126mm, "9.5", [A Fekete-hegyek Dél-Dakotában.], vag: 81mm)

Amikor Lewis és Clark 1804-⁠ben a Missourin felhajózott, a lakoták megállították őket, és vámot kértek. A két kapitány haragosan írt róluk a naplójába. Valójában egy növekvő hatalom vámosaival találkoztak~#hiv(29).

A hajón az utat végül egy tizenhat év körüli shoshone asszony tette járhatóvá, Sacagawea, akit gyerekként elraboltak, és most csecsemővel a hátán tolmácsolt. Amikor lovakat kellett venni a shoshonéktól, a főnökben a saját bátyját ismerte fel.

== A földházak vége

A Missouri kanyarjaiban a mandanok nagy, kerek földházakban laktak, kétszáz éve kereskedtek mindenkivel, és kukoricát adtak el télen a lovas népeknek. 1837 júniusában a #emph[St. Peter’s] nevű gőzhajó himlőt hozott. A mandanok az év elején körülbelül ezerhatszázan voltak. Őszre talán százhuszonöten maradtak.

#kep("/03_KEPEK_RENDEREK/fotok/bodmer.jpg", 126.0mm, "9.6", [Mandan földház belseje, Karl Bodmer rajza után, az 1830-⁠as évekből. A lovat éjszakára a házba vitték.])

A túlélők a hidatsákkal és az arikarákkal költöztek össze. Három nemzetük ma is egy, Észak-Dakotában. A magjaikból egy huszadik század eleji kertész, Buffalo Bird Woman pontos leírást hagyott hátra, és ezt a fajtát ma ismét vetik.

#place.flush()
#biz((("9.1", [A lovak spanyol eredetűek, és északon már a 17. század első felében őslakos közösségek tartották őket.]), ("9.2", [Az 1837-⁠es himlőjárvány a mandanok több mint kilenctizedét megölte.]), ("9.3", [A comanche-ok a 18. század végére a déli síkság vezető hatalmává váltak.]),), (("9.4", [A lovas bölényvadászat a 19. század közepén a világ egyik legjobban táplált népességét tartotta el.]), ("9.5", [A lakoták a 18. században költöztek a Missouritól nyugatra.]),), (("9.6", [Fenntartható lett volna-e a lovas életmód a hódítás nélkül? A bölények fogyása egyes vidékeken már a nagy irtás előtt elkezdődött.]),))

#place.flush()
#fejezet(10, "A Könnyek útja", [Egy nép megtanult írni, alkotmányt fogadott el, újságot adott ki, és megnyerte a perét a legfelsőbb bíróságon. Aztán katonák jöttek, és elvitték a házából.], c: voros)
A fiatal Egyesült Államok első nagy veresége nem az angoloktól származott. 1791 novemberében Mihsihkinaahkwa miami és Weyapiersenwah shawnee vezető szövetséges serege a Wabash folyónál meglepte St. Clair tábornok táborát. Több mint hatszáz katona halt meg, az akkori amerikai hadsereg nagy része. Indián sereg ennél nagyobb győzelmet soha nem aratott az Egyesült Államokon.

== Tecumseh terve

Húsz évvel később egy shawnee vezető újra megpróbálta. Tecumseh a Nagy-tavaktól a Mexikói-öbölig járta a falvakat, és azt mondta: a föld közös, egyetlen nép sem adhatja el, mert mindegyiké. A fivére, Tenskwatawa, a Próféta, vallási megújulást hirdetett. Az 1812-⁠es háborúban az angolokkal szövetkeztek. 1813 októberében a Thames folyónál Tecumseh elesett, és vele a legnagyobb szövetség esélye is.

#kepalvo("/03_KEPEK_RENDEREK/fotok/tecumseh.jpg", 78.0mm, "10.1", [Tecumseh shawnee vezető, későbbi, elképzelt képmás. Hiteles, életében készült portréja nem ismert.])

== Sequoyah hatvannégy éjszakája

A cherokee nép nem harcolt, hanem tanult. Sequoyah ezüstműves volt, angolul nem olvasott. Látta, hogy a fehérek beszélő leveleket küldenek egymásnak, és elhatározta, hogy ilyet a saját nyelvén is lehet. Előbb minden szóhoz jelet keresett, és belegabalyodott. A felesége állítólag elégette a papírjait. Végül rájött, hogy a nyelv nem végtelen sok szóból, hanem véges számú szótagból épül.

1821-⁠re készen volt a nyolcvanhat jel, később nyolcvanöt maradt. Bizonyításul a kislányával, Ayokával leveleztek két szobából, a tanács előtt. A szótagírást néhány hét alatt meg lehetett tanulni, és pár éven belül a cherokee-k között többen olvastak a saját nyelvükön, mint a szomszédos fehérek angolul. Egyetlen, írni nem tudó ember alkotott írást, amely egy egész népnek kellett, és ma is használják.

#kepalvo("/03_KEPEK_RENDEREK/fotok/sequoyah.jpg", 78.0mm, "10.2", [Sequoyah, kezében a szótagírás táblája. Henry Inman festménye, 1830 körül, egy elveszett eredeti után.])

#kep("/02_ILLUSZTRACIOK/szotag.svg", 126.0mm, "10.3", [A cherokee szótagírás részlete. A sor a mássalhangzót, az oszlop a magánhangzót adja. A latin betűkre hasonlító jelek hangértéke egészen más.])

1827-⁠ben alkotmányt fogadtak el, 1828-⁠ban megjelent a #emph[Cherokee Phoenix], az első indián újság, két nyelven. Volt iskolájuk, bíróságuk, ültetvényük. A gazdagabbak, a déli szomszédokhoz hasonlóan, fekete rabszolgákat is tartottak. Ezt sem szabad kihagyni.

== A törvény ereje

Aztán 1829-⁠ben Georgia hegyeiben aranyat találtak. Georgia állam érvénytelennek nyilvánította a cherokee törvényeket. Andrew Jackson elnök 1830. május 28-⁠án aláírta a kitelepítési törvényt, amely a képviselőházban öt szavazattal ment át. Sokan szavaztak ellene, és nők ezrei írtak alá tiltakozó íveket északon~#hiv(61).

A cherokee-k pereltek. 1832-⁠ben a legfelsőbb bíróság kimondta: a cherokee nemzet elkülönült közösség, ahol Georgia törvényeinek nincs erejük. Az ítélet ma is a szövetségi indián jog alapköve. Csak éppen senki nem hajtotta végre. A Jacksonnak tulajdonított mondatot, hogy a bíró hajtsa végre maga, valószínűleg később költötték. A tettei elég világosak voltak nélküle is.

#kep("/02_ILLUSZTRACIOK/kitelepites.svg", 126.0mm, "10.4", [A kitelepítések fő útvonalai az 1830-⁠as években, vázlatosan. Öt nagy nemzet mellett tucatnyi kisebbet is elűztek, északról is.])

1835-⁠ben egy kis csoport, felhatalmazás nélkül, aláírta New Echotában a föld átadását. John Ross főnök több mint tizenötezer aláírással tiltakozott. A szenátus egyetlen szavazattal, a szükséges kétharmaddal, jóváhagyta a szerződést.

== 1838 telén

Május végén hétezer katona kezdte összeszedni a családokat. Az asztaltól, a mezőről vitték őket, a házukat néha már a szemük láttára fosztották ki. Nyáron táborokban tartották őket, ahol vérhas pusztított. Ősszel és télen indultak el, nagyjából ezer-ezerötszáz kilométeres útra, gyalog és szekéren, nyugatra.

A nagyjából tizenhatezer emberből a táborokban, az úton és közvetlenül utána talán négyezren haltak meg. A szám becslés, más kutatók kevesebbet vagy többet mondanak. Cherokee nyelven #emph[nunna daul tsuny], az út, ahol sírtak.

#kep("/03_KEPEK_RENDEREK/fotok/trail.jpg", 126mm, "10.5", [New Echota, a cherokee nemzet egykori fővárosa Georgiában, az emlékművel. Innen indult a kitelepítés papírja.], vag: 81mm)

A choctaw-k 1831 telén mentek, elsőként. Franciaországból Alexis de Tocqueville látta őket átkelni a Mississippin, a jégzajlásban, újszülöttekkel és haldoklókkal, és azt írta, a sokaságban senki nem sírt, senki nem panaszkodott. A creekeket láncra verve is hajtották. A seminolék Floridában mocsári háborút vívtak; Osceolát fehér zászló alatt fogták el. Néhány száz seminole soha nem adta meg magát, az utódaik ma is a félszigeten élnek.

#keppar(("/03_KEPEK_RENDEREK/fotok/osceola.jpg", 56.9mm, "10.6", [Osceola, George Catlin festménye, 1838. Néhány nappal később meghalt a fogságban.]), ("/03_KEPEK_RENDEREK/fotok/johnross.jpg", 64.1mm, "10.7", [John Ross, a cherokee nemzet főnöke 1828-⁠tól 1866-⁠ig. Washingtonban évekig küzdött a kitelepítés ellen.]))

Összesen nyolcvan-százezer embert űztek nyugatra az 1830-⁠as években és utána, és közülük sok ezren haltak meg~#hiv(52).

== Akik maradtak, és akik megérkeztek

Észak-Karolina hegyeiben néhány száz cherokee elbújt vagy kivételt kapott. Utódaik a mai keleti cherokee nemzet. Oklahomában a megérkezettek néhány év alatt újraalapították az iskoláikat, és 1851-⁠ben főiskolát nyitottak nőknek, elsők között a Mississippitől nyugatra.

1847-⁠ben, amikor a choctaw-k maguk is alig heverték ki a kitelepítést, hallottak az ír éhínségről, és pénzt gyűjtöttek az íreknek. Kevés pénz volt, de az írek nem felejtették el. 2020-⁠ban, a járvány idején, ír emberek ezrei adakoztak a navahóknak és a hopiknak, erre hivatkozva.

#place.flush()
#biz((("10.1", [Az 1830-⁠as törvény alapján a szövetségi kormány tízezreket telepített ki erőszakkal a Mississippitől nyugatra.]), ("10.2", [A legfelsőbb bíróság 1832-⁠ben elismerte a cherokee nemzet önállóságát, a végrehajtás elmaradt.]), ("10.3", [Sequoyah önállóan alkotta meg a cherokee szótagírást.]),), (("10.4", [A cherokee kitelepítésben mintegy négyezren haltak meg.]), ("10.5", [Az 1830-⁠as években és utána összesen nyolcvan-százezer embert mozdítottak el.]),), (("10.6", [Meghiúsulhatott volna a kitelepítés, ha a képviselőházi szavazás öt vokssal másként alakul?]),))

#place.flush()
#fejezet(11, "A síkság háborúja", [Negyven évig tartott, és a fegyvereknél többet ért benne az éhség. A síkság népei csatákat nyertek, és elveszítették a bölényt.], c: voros)
1851-⁠ben, a mai Wyomingban, Fort Laramie mellett tízezer ember táborozott: lakoták, cheyenne-ek, arapahók, varjú (apsáalooke) indiánok, shoshonék és mások. A kormány egyetlen dolgot kért, szabad utat a telepesek szekereinek. Cserébe elismerte, melyik föld kié. A térképet, amelyet Pierre-Jean De Smet jezsuita az indián vezetők elbeszélése alapján rajzolt, ma is előveszik a bíróságokon.

Aztán Coloradóban aranyat találtak.

#kep("/02_ILLUSZTRACIOK/csatak.svg", 126.0mm, "11.1", [A síkság háborúinak néhány helyszíne, 1862–1890.])

== Minnesota és Sand Creek

1862 nyarán a minnesotai dakoták éheztek, mert a járandóságuk késett. A kereskedő azt mondta, egyenek füvet. A kirobbanó háborúban több száz telepes és ismeretlen számú dakota halt meg. December 26-⁠án Mankatóban, egyszerre, 38 férfit akasztottak fel. Ez az Egyesült Államok legnagyobb egyidejű kivégzése. A tárgyalások némelyike öt percig tartott.

1864\. november 29-⁠én, hajnalban, John Chivington ezredes önkéntesei rátámadtak Fekete Üst cheyenne és arapaho táborára a Sand Creeknél. A táboron amerikai zászló lobogott, mert azt ígérték, az megvédi. Mintegy 150–230 embert öltek meg, kétharmaduk nő, gyerek és öreg volt. Silas Soule százados megtagadta a tűzparancsot, és tanúskodott a kongresszus előtt. Néhány hónappal később meggyilkolták.

== Vörös Felhő háborúja

1866-⁠ban a hadsereg erődöket épített a Bozeman-ösvényen, a lakoták legjobb vadászföldjének közepén. Vörös Felhő két éven át blokád alatt tartotta őket. A csalogatásban egy fiatal oglala is részt vett, Őrült Ló. 1868-⁠ban a kormány feladta az erődöket, és új szerződést kötött Fort Laramie-ben: a Fekete-hegyek és Dél-Dakota egész nyugati fele a sziú nemzeté, „kizárólagos és háborítatlan használatra”.

#keppar(("/03_KEPEK_RENDEREK/fotok/redcloud.jpg", 55.3mm, "11.2", [Maȟpíya Lúta, Vörös Felhő. Az egyetlen síksági vezető, aki háborúban kényszerítette szerződésre az Egyesült Államokat.]), ("/03_KEPEK_RENDEREK/fotok/sittingbull.jpg", 65.7mm, "11.3", [Tȟatȟáŋka Íyotake, Ülő Bika, 1880-⁠as évek.]))

== Little Bighorn

1874-⁠ben Custer alezredes expedíciója aranyat jelentett a Fekete-hegyekből. A kormány meg akarta venni a hegyeket, a lakoták nem adták el. Ekkor elrendelték, hogy 1876. január végéig minden szabad csoport jelentkezzen a hivatalokban, különben ellenségnek számít.

Június 25-⁠én Custer nagyjából hatszáz lovassal rátámadt a Little Bighorn, lakota nevén Zsíros Fű folyónál egy több ezer fős lakota, cheyenne és arapaho táborra. Ülő Bika, a hunkpapák szent embere, néhány héttel korábban a naptáncon látomást látott: katonák hullanak a táborba, fejjel lefelé, mint a sáskák. Custer közvetlen csapatából, mintegy kétszáztíz emberből, senki nem élte túl.

#kep("/03_KEPEK_RENDEREK/fotok/ledger.jpg", 126.0mm, "11.4", [Cheyenne főkönyvi rajz a Maffet-féle könyvből, 1880 körül: egy harcos saját kezű képe egy összecsapásról.])

A győzelem ára nagy volt. A kongresszus kimondta, hogy nem ad élelmet, amíg a Fekete-hegyeket át nem engedik. 1877-⁠ben elvették. A szerződés szerint a felnőtt férfiak háromnegyedének alá kellett volna írnia, és ez meg sem közelítette a valóságot. Őrült Ló 1877 májusában megadta magát, szeptemberben egy katona ledöfte. Hiteles fényképe nem ismert. Ez az ő döntése volt.

== A bölény

#kep("/02_ILLUSZTRACIOK/bolenyszam.svg", 126.0mm, "11.5", [A bölények becsült száma Észak-Amerikában, logaritmikus skálán~#hiv(33, 34).])

1800 körül harmincmillió bölény élhetett a síkságon. A vasút, az ipari szíjgyártás, az aszály és a versengő csordák együtt fogyasztották, de a végét a hivatásos vadászok hozták, akik a hetvenes években naponta százat is lelőttek a bőréért. A hadsereg vezetői nem titkolták, hogy örülnek neki. 1889-⁠ben néhány száz szabad állat maradt.

A veszteség máig mérhető. A bölényből élő népek körében egy nemzedék alatt centiméterekkel csökkent a testmagasság és megugrott a gyermekhalál, és ezek a közösségek még ma is szegényebbek, mint azok, amelyek másból éltek~#hiv(20).

#kep("/03_KEPEK_RENDEREK/fotok/koponyak.jpg", 110.0mm, "11.6", [Bölénykoponyák Detroitban, 1892. Műtrágyát és csontszenet őröltek belőlük.])

== Nem fogok többé harcolni

1877-⁠ben a nez perce nép egy részét el akarták vinni a Wallowa-völgyből. Hinmatóowyalahtq̓it, ismertebb nevén József főnök és társai nyolcszáz emberrel, kétharmaduk nő, gyerek és öreg, elindultak Kanada felé. Közel négy hónap alatt 1900 kilométert tettek meg, a hadsereg négy oszlopával a nyomukban. Hatvanöt kilométerre a határtól kapták el őket. A megadáskor tolmács útján elhangzott mondat, „a nap mostani állásától soha többé nem harcolok”, világhírű lett. Hogy mennyi belőle József szava, és mennyi a lejegyző tiszté, azt nem tudjuk.

#kepalvo("/03_KEPEK_RENDEREK/fotok/joseph.jpg", 78.0mm, "11.7", [József főnök, Edward S. Curtis felvétele, 1903.])

== Délnyugat

A navahókat 1864-⁠ben Kit Carson serege kiéheztette: felgyújtotta a kukoricát, kivágta a barackfákat. Több mint nyolcezer embert hajtottak ötszáz kilométerre, Bosque Redondóba, ahol sós volt a víz. Negyedük meghalt. 1868-⁠ban azonban valami szokatlan történt: a vezetők, Barboncito és Manuelito, kialkudták, hogy hazamehessenek. A navahó az a ritka nép, amely a kitelepítésből visszatért a saját földjére.

Az apacsok közül Geronimo volt az utolsó. 1886 szeptemberében, amikor harmincvalahány emberével megadta magát, ötezer katona kereste. Huszonhét évig tartották a népét hadifogságban, azokat is, akik a hadseregnek felderítettek.

#keppar(("/03_KEPEK_RENDEREK/fotok/geronimo.jpg", 62.5mm, "11.8", [Geronimo és emberei a megadásuk előtt, 1886 márciusában, C. S. Fly felvétele. Harcoló indián csapatról készült ritka fénykép.]), ("/03_KEPEK_RENDEREK/fotok/dechelly.jpg", 58.5mm, "11.9", [Canyon de Chelly, a navahók földje, Edward S. Curtis felvétele, 1904.]))

== Wounded Knee

1889\. január elsején, napfogyatkozás idején egy nevadai pajúte férfi, Wovoka látomást látott. Ha az emberek becsületesen élnek, nem harcolnak, és járják a körtáncot, visszatérnek a halottak és a bölények~#hiv(44). A szellemtánc végigsöpört a rezervátumokon. A hatóságok lázadást láttak benne. 1890. december 15-⁠én a letartóztatására küldött rendőrök megölték Ülő Bikát.

Két héttel később, december 29-⁠én a hetedik lovasezred a Wounded Knee pataknál körbevett egy fegyverletétel alatt álló, zömmel miniconjou lakota csoportot. Egy puska elsült, és a katonák a dombról gyorstüzelő ágyúkkal lőttek a táborba. 250–300 embert öltek meg, a felénél is több nő és gyerek volt, némelyiket három kilométerre a tábortól. A katonák közül tizenkilencen a legmagasabb kitüntetést kapták érte. A lakoták azóta is kérik a visszavonását, a védelmi miniszter 2025 szeptemberében úgy döntött, hogy a kitüntetések maradnak~#hiv(3).

#kep("/03_KEPEK_RENDEREK/fotok/wounded.jpg", 126mm, "11.10", [Wounded Knee, 1940 körül, John Vachon felvétele. A tömegsír a templom mellett van.], vag: 81mm)

#place.flush()
#biz((("11.1", [A síksági népek leverésében a bölény kiirtása döntő volt.]), ("11.2", [Az 1868-⁠as Fort Laramie-i szerződés a Fekete-hegyeket a sziú nemzetnek ismerte el, és az Egyesült Államok ezt megszegte.]), ("11.3", [Sand Creeknél és Wounded Kneenél a hadsereg döntően védteleneket ölt meg.]),), (("11.4", [József főnök megadási beszéde szerkesztett szöveg.]), ("11.5", [Wounded Kneenél 250–300 lakota halt meg.]),), (("11.6", [Ki lőtt először Wounded Kneenél?]), ("11.7", [Volt-e a bölények irtásának hivatalos, írott parancsa? Ilyet nem találtak, a támogató nyilatkozat viszont sok.]),))

#place.flush()
#fejezet(12, "Az elvett gyerekek", [Amikor a fegyverek elhallgattak, a föld és az iskola következett. A föld kisebb lett, az iskola pedig messze volt.], c: voros)
Luther Standing Bear lakota fiú volt, amikor 1879-⁠ben a vonat Carlisle-ba, Pennsylvaniába vitte. Azt hitte, meghalni megy, és bátran akart. Az iskolában egy tábla állt, tele jelekkel. Azt mondták, bökjön rá az egyikre. Így lett Luther. Másnap levágták a haját. A lakotáknál a hajat gyászban vágják le.

Az iskola 39 éve alatt legalább 7800 gyerek fordult meg benne, régebbi munkák tízezret is írnak. Legalább 232 meghalt ott~#hiv(11).

#keppar(("/03_KEPEK_RENDEREK/fotok/carlisle.jpg", 63.6mm, "12.1", [Chiricahua apacs gyerekek a carlisle-i iskolába érkezésük napján, 1886-⁠ban.]), ("/03_KEPEK_RENDEREK/fotok/tomtorlino.jpg", 57.4mm, "12.2", [Ugyanez a csoport négy hónappal később. Az iskola az ilyen képpárokkal reklámozta magát.]))

Az iskola alapítója, Richard Henry Pratt százados szerint meg kell ölni az indiánt, hogy megmentsük az embert. Ő ezt jóindulatnak szánta. A maga korában tényleg azok közé tartozott, akik szerint az indiánok ugyanarra képesek, mint bárki. Csak közben el kellett hagyniuk mindent, ami voltak~#hiv(1).

== Számok

A szövetségi belügyminisztérium 2024-⁠es jelentése 417 iskolát sorolt fel 37 államban, 1819 és 1969 között~#hiv(74). Legalább 973 gyerek haláláról találtak iratot, 74 temetőt azonosítottak. A jelentés maga írja, hogy ez alsó határ. Kanadában 150 ezernél több gyerek járt bentlakásos iskolába, az utolsó az 1990-⁠es években zárt be. A halottak emlékkönyvében több mint négyezer név áll, és 2025-⁠ben újabb 1143-⁠at ellenőriztek~#hiv(47, 71).

A gyerekek fél napig tanultak, fél napig dolgoztak: mostak, varrtak, földet műveltek. A saját nyelvükért verés vagy szappan járt. Terjedt a tuberkulózis és a trachoma. A jelentések a testi és szexuális bántalmazást is részletesen leírják.

Mégsem volt mindenki áldozat minden órában. A gyerekek titokban a saját nyelvükön suttogtak, csapatot szerveztek, megszöktek, barátságot kötöttek más nemzetekből valókkal. A levelek, amelyeket a szülőknek írtak, humorosak és szomorúak, és a családok a huszadik században nemegyszer a maguk javára is fordították az intézményt~#hiv(12). A közös angol nyelv, amelyet a nemzetek feloldására szántak, végül a közös politika nyelve lett.

2008-⁠ban a kanadai miniszterelnök, 2024. október 25-⁠én az amerikai elnök kért bocsánatot, utóbbi az arizonai Gila River közösségben~#hiv(4). Sokan sírtak, és sokan azt mondták, kevés.

== A föld feldarabolása

1887-⁠ben a Dawes-törvény a közös földet családi parcellákra osztotta: 65 hektár egy családfőnek. Ami az osztás után megmaradt, azt eladták a telepeseknek. A cél az volt, hogy az indián magántulajdonos földműves legyen. Az eredmény más lett.

#kep("/02_ILLUSZTRACIOK/fold.svg", 126.0mm, "12.3", [Az őslakos nemzetek földje az Egyesült Államokban, 1887 és 1934. A sötét rész, ami megmaradt.])

1887-⁠ben 56 millió hektárnyi földjük volt. 1934-⁠re 19 millió maradt, és abból nyolcmillió félsivatag. Egy friss, 380 nemzet adatait összevető vizsgálat szerint az őslakos népek történelmi földjük közel 99 százalékát elveszítették, és az új helyeken ma több a szélsőséges hőség és kevesebb az ásványkincs~#hiv(19).

A néhány kivétel is veszélyes volt. Az oklahomai osage nemzet megtartotta a jogot a föld alatti kincsre, és amikor kőolajat találtak, az 1920-⁠as években fejenként a világ leggazdagabb népe lettek. Gyámokat rendeltek ki melléjük, és elkezdtek meghalni: méreg, golyó, robbantás. Legalább két tucat, valószínűleg jóval több embert öltek meg az örökségéért.

== Tiltott szertartások

1883-⁠tól a szövetségi szabályzat büntetendő cselekménynek nyilvánította a naptáncot és a gyógyítók működését. Kanada 1885-⁠től 1951-⁠ig tiltotta a potlecset és más szertartásokat. 1921 karácsonyán Alert Bayben rendőrök törtek be egy potlecsre, huszonkét embert börtönöztek be, a maszkokat pedig múzeumoknak és gyűjtőknek adták el. A kvakvakaʼwakvok hetven éve kérik vissza őket, egyenként, és a nagy részük már hazatért.

#kep("/03_KEPEK_RENDEREK/fotok/maszk.jpg", 86.0mm, "12.4", [Kvakvakaʼwakv átváltozó maszk. Zsinórral nyílik szét, és a külső arc mögött egy másik jelenik meg.])

== Polgárok, akiket nem kérdeztek

1924-⁠ben minden indián amerikai állampolgár lett. Tizenkétezernél is többen harcoltak addigra az első világháborúban, polgárjog nélkül. Néhány államban még évtizedekig nem szavazhattak, Új-Mexikóban és Arizonában 1948-⁠ig. A haudenosaunee tanács levélben köszönte meg a törvényt, és közölte, hogy nem kér belőle, mert ők már valaminek a polgárai.

#place.flush()
#biz((("12.1", [Az amerikai és kanadai bentlakásos iskolák célja a nyelvek és kultúrák megszüntetése volt.]), ("12.2", [Az amerikai jelentés 417 iskolát és legalább 973 gyermekhalált azonosított. 1887 és 1934 között az őslakos földek kétharmada idegen kézre került.]), ("12.3", [A szertartásokat évtizedekig törvény tiltotta.]),), (("12.4", [A halálesetek valódi száma többszöröse az igazoltnak.]), ("12.5", [Az osage gyilkosságok áldozatai jóval többen voltak a hivatalosan elismert két tucatnál.]),), (("12.6", [Hány gyermek halt meg összesen?]), ("12.7", [Hány sír vár még azonosításra?]),))

#place.flush()
#fejezet(13, "Visszatérés", [A huszadik század elején múzeumi emlékként könyvelték el őket. Száz évvel később nyelvet tanítanak, folyót szabadítanak, és pereket nyernek.], c: voros)
1900-⁠ban az amerikai népszámlálás 237 ezer indiánt talált. A fényképészek „az eltűnő faj” után siettek, hogy megörökítsék. A faj azonban nem tűnt el. Ez a fejezet arról szól, hogyan nem, és hogyan formálta közben az országot is, amely eltemette~#hiv(7).

== Egy nyelv, amelyet nem fejtettek meg

1942-⁠ben a tengerészgyalogság navahó fiatalokat vett fel, hogy a nyelvükből titkos kódot készítsenek. Huszonkilencen dolgozták ki az első változatot. A tengeralattjáró vashal lett, a bombázó várandós madár, és minden betűhöz szót rendeltek, hogy a neveket is le lehessen betűzni. A japán hadsereg más kódokat feltört, ezt nem.

A háború végére mintegy négyszázan szolgáltak. Olyan iskolákból jöttek, ahol ezért a nyelvért büntették őket. A kód 1968-⁠ig titkos volt, addig a családjuknak sem mondhatták el. Kevésbé ismert, hogy az első ilyen beszélők choctaw katonák voltak, 1918-⁠ban, Franciaországban.

#kep("/03_KEPEK_RENDEREK/fotok/codetalker.jpg", 108.6mm, "13.1", [Navahó kódbeszélők a Csendes-óceánon, Saipan szigetén, 1944-⁠ben.])

== A megszüntetés politikája

1953-⁠ban a kongresszus elhatározta, hogy lezárja az ügyet: felbontja a nemzetekkel fennálló viszonyt. Több mint száz közösséget „megszüntettek”, köztük a wisconsini menomineekat, akik addig a saját fűrészmalmukból éltek. Néhány év alatt a legszegényebb megyévé váltak. Egy fiatal menominee szociális munkás, Ada Deer, Washingtonba utazott, és ajtóról ajtóra járt, amíg 1973-⁠ban vissza nem állították a nemzetet.

== Alcatraz és Wounded Knee

1969\. november 20-⁠án nyolcvankilenc ember, többségük diák, csónakkal átkelt a San Francisco-i öböl elhagyott börtönszigetére. Bejelentették, hogy megveszik huszonnégy dollárért, üveggyöngyben és piros vászonban. A foglalás tizenkilenc hónapig tartott, és egy nemzedéket ébresztett fel.

#kep("/03_KEPEK_RENDEREK/fotok/alcatraz.jpg", 88.5mm, "13.2", [Alcatraz, az 1969–71-⁠es foglalás felirataival.])

1973 februárjában az Amerikai Indián Mozgalom és oglala lakoták elfoglalták Wounded Knee falut. Hetvenegy napig álltak szemben a szövetségi ügynökökkel, két tüntető meghalt. A mozgalomnak voltak árnyoldalai, erőszak, belső gyilkosságok is. De 1975-⁠ben törvény mondta ki, hogy a nemzetek maguk irányíthatják iskoláikat és kórházaikat, 1978-⁠ban egy másik a vallásgyakorlás szabadságát, és egy harmadik azt, hogy őslakos gyermeket elsősorban a rokonságánál vagy a nemzeténél kell elhelyezni.

== A Fekete-hegyek ára

1980-⁠ban a legfelsőbb bíróság megállapította, hogy a Fekete-hegyeket jogtalanul vették el a sziú nemzettől, és kártérítést ítélt meg. „Érettebb és rútabb példája a tisztességtelen eljárásnak valószínűleg nincs a történelmünkben”, idézte az ítélet egy alsóbb bíróság mondatát~#hiv(66). Az összeg 106 millió dollár volt. A lakoták nem vették fel. A pénz kamatozik, ma már jóval egymilliárd fölött jár. A dél-dakotai rezervátumok az ország legszegényebb vidékei közé tartoznak, a válasz mégis ugyanaz: a hegyek nem eladók.

== Jogok és folyók

2020-⁠ban a legfelsőbb bíróság öt-négy arányban kimondta, hogy a creek nemzet rezervátumát soha nem szüntették meg, tehát Oklahoma keleti fele büntetőjogi szempontból ma is indián föld. Az ítélet így kezdődik: „A Könnyek útjának végén egy ígéret állt.” 2023-⁠ban a bíróság az őslakos gyermekek védelméről szóló törvényt is fenntartotta~#hiv(65).

2016-⁠ban Standing Rock lakotái egy olajvezeték ellen gyűltek össze a Missouri partján. Tízezren csatlakoztak hozzájuk, több mint háromszáz nemzetből. A vezeték megépült, a per tovább folyik, a jelszó pedig megmaradt: #emph[Mní wičhóni], a víz élet.

#kep("/03_KEPEK_RENDEREK/fotok/standingrock.jpg", 126mm, "13.3", [Tüntetés a Standing Rock-i sziúk mellett San Franciscóban, 2016. A felirat: tiszteljétek a szerződéses jogokat.], vag: 81mm)

A Klamath folyón viszont a gátak mentek el. Négyet bontottak le 2023 és 2024 között, a világ eddigi legnagyobb ilyen munkájában, 676 kilométernyi vízi út nyílt meg. A yurok törzs magtárosai közben kétmilliárdnyi őshonos növénymagot gyűjtöttek a kiszáradt tómederbe. A lazacok már az első őszön jöttek~#hiv(9).

== Ma

2021-⁠ben Deb Haaland, a Laguna Pueblo polgára lett a belügyminiszter: annak a minisztériumnak az élén állt, amely egykor az iskolákat fenntartotta. A bölények száma a törzsi csordákban meghaladta a huszonötezret, 2025-⁠ben több mint ezerötszáz állat költözött haza~#hiv(33).

#keppar(("/03_KEPEK_RENDEREK/fotok/haaland.jpg", 37.6mm, "13.4", [Deb Haaland, a Laguna Pueblo polgára, az első őslakos amerikai miniszter.]), ("/03_KEPEK_RENDEREK/fotok/polgarok.jpg", 83.4mm, "13.5", [Cheyenne békefőnökök egy oklahomai felvonuláson. A tolldísz itt tisztség, nem jelmez.]))

A gondok közben valódiak. A várható élettartam a legalacsonyabb az összes népcsoport közül. A navahó háztartások jelentős részében nincs vezetékes víz. Őslakos nőket az átlagnál sokkal gyakrabban ér erőszak, és az eltűnéseket hiányosan rögzítik. A kaszinókról híres jövedelem erősen egyenetlen: néhány nagyváros melletti nemzeté óriási, a távoli rezervátumoké gyakran semmi.

Mégis, ha 1900-⁠ban valaki azt mondja, hogy százhuszonöt évvel később navahó kormány ül Window Rockban, és ojibwe óvodákban ojibwéül számolnak, azt hiszik, tréfál.

#place.flush()
#biz((("13.1", [A népesség az 1900-⁠as mélypont óta folyamatosan nő.]), ("13.2", [A legfelsőbb bíróság 1980-⁠ban jogtalannak mondta a Fekete-hegyek elvételét, a sziú nemzetek a pénzt nem fogadták el.]), ("13.3", [A Klamath négy gátját 2024-⁠re lebontották, és a lazac visszatért.]),), (("13.4", [Az 1969 és 1973 közötti foglalások hozzájárultak az 1975 utáni önrendelkezési törvényekhez.]),), (("13.5", [Visszakerülhet-e a Fekete-hegyek egy része a sziú nemzetekhez?]), ("13.6", [Meddig terjed a rezervátum joga Oklahomában? Ezen ma is pereskednek.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Harmadik rész], [Szellemi világ], 3, okker, ((14, [Háromszáz nyelv]), (15, [Akik a világot csinálták]), (16, [Szertartás és látomás]), (17, [Jel, kép, emlékezet]),))

#fejezet(14, "Háromszáz nyelv", [Két szomszéd falu nyelve távolabb állhatott egymástól, mint a magyar az angoltól. Némelyikük egyetlen szóval mond ki egy egész mondatot.], c: okker)
Amikor az első európaiak partra szálltak, Mexikótól északra nagyjából háromszáz nyelvet beszéltek, több mint ötven családban és magányos nyelvként. Európa összes nyelve ehhez képest néhány családba fér.

#kep("/02_ILLUSZTRACIOK/nyelvek.svg", 126.0mm, "14.1", [Néhány ma is élő nyelv beszélőinek becsült száma. Az adatok önbevalláson alapulnak, és a források eltérnek~#hiv(73).])

== Családok nagy távolságban

Az algonkin nyelvek a Sziklás-hegységtől az Atlanti-óceánig húzódnak: krí, ojibwe, feketeláb, cheyenne, wampanoag. A kaliforniai yurok nyelv, ezer kilométerekkel arrébb, távoli rokonuk. A dene család Alaszkától a mexikói határig ér, benne a navahóval. Az irokéz családba tartozik a mohawk és délen a cherokee. A sziú nyelvek a síkság nagy részét fedik, az uto-azték család pedig összeköti a comanche-t és a hopit az aztékok nyelvével.

Egyes nyelveknek nincs ismert rokonuk. A zuni ilyen, magányos, mint Európában a baszk.

== Hogyan épül egy szó

Sok nyelv poliszintetikus: egy ige magába szívja az alanyt, a tárgyat, az irányt, sőt a főnevet is. A magyar olvasónak ez nem egészen idegen. Az #emph[elvihetnélek] egyetlen szó, és van benne én, te, irány, lehetőség és feltétel. A mohawk vagy a cherokee ezt sokkal tovább viszi.

A navahó igének azt is tudnia kell, milyen alakú a dolog, amelyet mozgatunk. Más ige kell, ha kerek és kemény, más, ha hosszú és merev, megint más, ha szövetszerű, élő vagy pépes. Aki navahóul kér egy almát meg egy takarót, két különböző #emph[adni] igét mond.

Az algonkin nyelvek élő és élettelen főneveket különböztetnek meg, és a határ nem ott húzódik, ahol várnánk. Ojibwéül a kő élő lehet, a dob és a pipa is.

== A hó, amelyből nem négyszáz van

A városi legenda szerint az eszkimóknak száz szavuk van a hóra. Franz Boas 1911-⁠ben négy tövet említett, aztán minden újságíró hozzátett néhányat. Az inuit nyelvekben a tőhöz végtelen sok rag és képző illeszthető, így a „hóra való szavak” száma ugyanúgy értelmetlen kérdés, mint a magyarban a „házra való szavaké”. Az igaz viszont, hogy a jég és a hó szakmai szókincse nagyon gazdag. Mindenkié az, aki az életét bízza rá.

== Beszéd kézzel

A síkság népei között ismerték a kézjelbeszédet. Két ember, akinek a nyelve kínaiul lett volna a másiknak, kereskedhetett, tárgyalhatott, viccet mesélhetett. Valódi nyelv volt, saját mondattannal, siket családok első nyelveként is szolgált, és ma is van néhány beszélője. 1930-⁠ban tizennégy nép vezetői gyűltek össze Montanában, hogy filmre vegyék.

#kep("/03_KEPEK_RENDEREK/fotok/jelbeszed.jpg", 110.1mm, "14.2", [Kézjelek a síkság jelnyelvéből, egy 1900-⁠as újság képe.])

Az északnyugati parton a chinook zsargon töltötte be ugyanezt a szerepet: néhány száz szó chinookból, nootkából, franciából és angolból, kétszáz éven át a halpiac, a bíróság és a szerelem nyelve.

== Csend és visszatérés

A legtöbb nyelvnek ma csak idős beszélői vannak. Ez az iskolák műve. Ha egy gyereket hat éven át megvernek a nyelvéért, felnőttként nem fogja megtanítani a sajátjának, éppen azért, mert szereti.

De van ellenpélda. A wampanoag nyelvet 150 évig senki nem beszélte. Jessie Little Doe Baird az 1990-⁠es években azt álmodta, hogy ismerős arcú emberek szólnak hozzá érthetetlen nyelven. Később rájött, hogy a saját nyelve az. Nyelvészetet tanult, és az 1663-⁠ban wampanoagul nyomtatott Bibliából, régi levelekből, végrendeletekből felépítette a nyelvtant. A lánya lett az első anyanyelvi beszélő hét nemzedék óta.

A mohawk és az ojibwe bölcsődékben a gyerekek egész nap a saját nyelvüket hallják. A navahóul szinkronizált első film a Csillagok háborúja volt, 2013-⁠ban. Van cherokee billentyűzet a telefonon, Sequoyah jeleivel.

#kepalvo("/03_KEPEK_RENDEREK/fotok/phoenix.jpg", 78.0mm, "14.3", [Nyomdagép a cherokee múzeumban, Észak-Karolinában: ilyenen készült a Cherokee Phoenix.])

#place.flush()
#biz((("14.1", [Mexikótól északra nagyjából háromszáz nyelvet beszéltek, több tucat családban.]), ("14.2", [A navahó a legtöbb beszélőjű köztük az Egyesült Államokban.]), ("14.3", [A síksági jelnyelv teljes értékű közvetítő nyelv volt.]),), (("14.4", [A nyelvek zömét egy-két nemzedéken belül elveszítjük, ha nem születnek új anyanyelvi beszélők.]),), (("14.5", [Van-e közös őse az amerikai nyelvcsaládoknak? A javasolt nagy egységeket a legtöbb nyelvész nem fogadja el.]), ("14.6", [Rokon-e a dene család a szibériai kettel?]),))

#place.flush()
#fejezet(15, "Akik a világot csinálták", [A teremtő ritkán komoly öregember. Gyakrabban holló, prérifarkas vagy nyúl: ravasz, falánk, és nélküle még mindig sötétben ülnénk.], c: okker)
Ezeket a történeteket télen mesélik. Sok népnél szabály, hogy csak az első hótól az utolsóig, mert nyáron a kígyók és a medvék is hallanák. Ha ezt a fejezetet júliusban olvasod, az elbeszélők nevében elnézést kérünk. Rövid kivonatokat adunk, a helyüket és a gazdájukat megnevezve. A teljes szöveg az övék.

== Az asszony, aki lezuhant

Haudenosaunee történet. Fönt, az égi világban, kidőlt egy fa, és a helyén lyuk támadt. Egy várandós asszony áthajolt rajta, és kiesett. Alatta csak víz volt. Vízimadarak kapták el a szárnyukon, és nem tudták, hova tegyék. A teknős felajánlotta a hátát. A vidra, a hód lebukott földért, és nem érte el a feneket. A pézsmapocok lement, sokáig nem jött, végül holtan felbukkant, a mancsában egy csipet iszappal. Az asszony ezt terítette szét a teknős hátán, és körbetáncolta, a nap járása ellenében. Így nőtt meg a föld.

Sokan ezért hívják Észak-Amerikát Teknős-szigetnek.

== A holló fényt lop

Tlingit és haida történet. Egy öregember dobozban tartotta a világosságot, a dobozt egy másikban, azt megint egy másikban, mert félt, hogy ha világos lesz, kiderül, csúnya-e a lánya. A Holló fenyőtűvé változott, beleesett a lány ivóvizébe, és unokaként született meg. A nagyapa rajongott érte. A kisfiú addig sírt, amíg odaadták neki játszani a csillagokat, aztán a holdat. Kiengedte őket a füstnyíláson. Végül megkapta a nappal dobozát, madárrá változott, és kiröpült vele. Addig fehér volt, a füstlyukban lett fekete.

#kep("/03_KEPEK_RENDEREK/fotok/hollo.jpg", 126mm, "15.1", [A holló és az első emberek. Bill Reid haida művész cédrusszobra, Vancouver: az emberek egy kagylóból bújnak elő.], vag: 81mm)

== Prérifarkas és a csillagok

Navahó történet. Fekete Isten türelmesen, rend szerint rakta fel a csillagokat az égre, mindegyiket a helyére, hogy az emberek olvasni tudják belőlük a törvényt. A Prérifarkas unta a várakozást. Elkapta a takaró sarkát, és az egész maradékot felszórta. Ezért van olyan sok csillag, amelynek nincs neve és rendje.

A csínytevő egyszerre teremtő és botrány. Lazacot hoz az embereknek, és ellopja a szomszéd ebédjét. Megtanít valamire azzal, hogy ő maga rosszul csinálja. A gyerekek nevetnek, és közben megjegyzik, mit nem szabad.

#kep("/02_ILLUSZTRACIOK/csinyek.svg", 126.0mm, "15.2", [Ki a csínytevő? Néhány nép főszereplője, a térképen.])

== Fehér Bölény Asszony

Lakota történet. Két vadász találkozott egy fehér ruhás asszonnyal. Az egyik megkívánta, és csontvázzá vált. A másiknak azt mondta: készítsék fel a tábort, megyek. Pipát hozott, elmagyarázta, hogy a szára az ég, a feje a föld, és hogy aki rágyújt, minden élővel együtt imádkozik. Hét szertartást ígért. Amikor elment, négyszer meghempergett a fűben, és négyszer változtatott színt, végül fehér bölényborjúként tűnt el.

A lakoták szerint a pipa ma is megvan, őrzője van, és tizenkilencedik nemzedéke ugyanaz a család.

== Kukoricaanya

Cherokee és más délkeleti népek mesélik, sokféle alakban. Selu, a kukorica asszonya, a testéből ráz elő ennivalót. A fiai meglesik, boszorkánynak hiszik, és meg akarják ölni. Ő tudja ezt, és elmondja nekik, mit tegyenek a testével: húzzák végig a földön hétszer. Ahol a vére a földet éri, kukorica nő. Csakhogy a fiúk lusták, csak hét kis helyen teszik meg. Ezért nem nő mindenütt kukorica, és ezért kell érte dolgozni.

== Mit kezdjünk velük

Három dolgot érdemes megjegyezni.

Az első, hogy a történetnek helye van. Ha egy apacs azt mondja, „ott, ahol a víz a fehér sziklára folyik”, az hallgató tudja, melyik tett történt ott, és ki szégyellheti magát miatta. A táj emlékezetsegítő és erkölcstan is.

A második, hogy többféle változat egyszerre igaz. Ha megkérdeznek egy hopi elbeszélőt, melyik falu története a helyes, azt feleli, a sajátja, és hogy a másik falué is, ott.

A harmadik, hogy emlék is lehet bennük. Az oregoni klamath nép elbeszélte, hogyan omlott be a hegy, amikor az alvilág és az égi világ ura megküzdött. A Mazama vulkán 7700 éve robbant fel, a helyén a Kráter-tó van. A hamu alatt szandálokat találtak. Valaki látta.

#place.flush()
#biz((("15.1", [A teremtéstörténetek népenként különböznek, közös indián mitológia nincs.]), ("15.2", [A csínytevő alakja sok nép elbeszéléseiben központi.]), ("15.3", [A történetek egy részét csak télen szabad elmondani.]),), (("15.4", [A klamath elbeszélés a Mazama kitörésének emlékét őrzi, több mint hét évezreden át.]),), (("15.5", [Meddig őrizhet meg a szóbeli hagyomány egy valódi eseményt?]), ("15.6", [Hogyan választható szét benne az emlék és a jelentés?]),))

#place.flush()
#fejezet(16, "Szertartás és látomás", [A vallás szónak a legtöbb indián nyelvben nincs megfelelője. Van viszont szó arra, hogy valami rendben van, és arra is, hogyan kell helyreállítani.], c: okker)
A navahók szava a #emph[hózhǫ́]. Szépségnek fordítják, de benne van a rend, az egészség, a jó viszony is. Ha valaki beteg, az azt jelenti, hogy kibillent. A gyógyító, a #emph[hataałii], nem gyógyszert ad először, hanem énekel, akár kilenc éjszakán át. Közben színes homokból, virágporból, szénporból képet szór a hogán padlójára. A beteg ráül a képre, a szent alakok közé, és azonos lesz velük. Utána a képet elsöprik.

Ezért nincs ebben a könyvben fénykép valódi homokképről. Akik eladásra készítenek ilyet, szándékosan megváltoztatnak rajta valamit.

== Mindenkinek a saját ideje

Sok népnél a fiatal egyedül indult el látomást keresni. Négy nap és négy éjszaka egy dombon, étel és víz nélkül. A cél nem a szenvedés volt, hanem a figyelem. Ha jött valami, egy állat, egy hang, egy ének, azt az öregek segítettek megérteni, és egész életre kötött.

A lakota Black Elk kilencévesen, betegen látott egy hatalmas látomást hat nagyapával és táncoló lovakkal. Idősen elmondta John Neihardt költőnek, és könyv lett belőle, 1932-⁠ben~#hiv(49). A világhírű, legtöbbet idézett mondatok egy részét azonban Neihardt írta, köztük azt, hogy meghalt egy nép álma. Black Elk ráadásul ekkor már évtizedek óta katolikus hitoktató volt, és láthatólag mindkettőt komolyan vette. Az emberek összetettebbek, mint a könyvek hátoldala.

== Naptánc

A síkság népei nyár közepén, bölénybőség idején gyűltek össze. Középre szent fát állítottak, és a táncosok napokon át böjtöltek és táncoltak. Némelyikük a mellén átszúrt nyárssal kötötte magát a fához, és addig húzódott hátra, amíg a bőr elszakadt. Aki csak a vért látja benne, félreérti: az ember azt adja oda, ami tényleg az övé, a saját testét, és azt másokért adja.

A szertartást több mint fél évszázadig tiltották. Ma nyaranta sok helyen megtartják, és fényképezni tilos.

#kep("/03_KEPEK_RENDEREK/fotok/medicinewheel.jpg", 126mm, "16.1", [A Bighorn-hegység kőkereke, Wyoming, közel háromezer méter magasan. Huszonnyolc küllője van.], vag: 81mm)

== Izzasztóház és pipa

Meghajlított fűzfavessző, takaróval befedve, középen gödör a forró köveknek. Sötét, szűk, forró, mint egy anyaméh. Az izzasztókunyhó Alaszkától Mexikóig ismert, és ma börtönökben, kórházakban is működik.

A „békepipa” csak az egyik feladata volt a pipának. A füst a leheletet láthatóvá teszi, ezért aki pipával a kezében ígér, annak a szavát mindenki látja. Szerződés, ima, vendégfogadás egyaránt így kezdődött. A vörös pipakő jórészt egyetlen helyről származik, a minnesotai Pipestone bányájából, amelyet ma is kizárólag őslakosok fejthetnek, kézi szerszámmal.

#kep("/03_KEPEK_RENDEREK/fotok/pipa.jpg", 126mm, "16.2", [A vörös pipakő bányája Minnesotában. Ma is csak őslakosok fejthetik, kézi szerszámmal.], vag: 81mm)

== Potlecs

Az északnyugati parton egy főnök akkor volt nagy, ha mindenét elajándékozta. A potlecs névadás, temetés, oszlopállítás alkalmából rendezett napokig tartó lakoma volt, ahol a rendező takarókat, kenukat, rézlemezeket adott a vendégeknek. A vendég, azzal, hogy elfogadta, tanúsította a házigazda jogát a névhez, az énekhez, a folyószakaszhoz. Közjegyző, bank és színház egyszerre.

#kep("/03_KEPEK_RENDEREK/fotok/potlatch.jpg", 109.3mm, "16.3", [Klallam potlecs Port Townsendben, James G. Swan akvarellje, 1859.])

A kanadai hatóságok pazarlásnak látták, és betiltották. Ma, amikor egy főnök háza megtelik vendéggel, az ajándékok közt műanyag tál, törülköző és pénz is van, és a tanúság ugyanannyit ér.

== Kacsinák

A hopik szerint a kacsinák a San Francisco-csúcsokon laknak, és az év felében a falvakban járnak. Esőt, magot, fegyelmet hoznak. Amikor egy férfi felveszi a maszkot, nem eljátssza a kacsinát, hanem helyet ad neki. A gyerekek faragott bábut kapnak, hogy megtanulják felismerni mindet; több száz van belőlük.

#kep("/03_KEPEK_RENDEREK/fotok/kachina.jpg", 126mm, "16.4", [Hopi faragott bábuk a phoenixi Heard Múzeumban. A gyerekeknek adott bábu tanít, nem játék és nem bálvány.], vag: 81mm)

== Új vallások

A tizenkilencedik század végén Oklahomában terjedt el a peyote-vallás, amely a mexikói határvidék kaktuszát keresztény imával és egész éjszakás énekléssel kapcsolta össze. 1918-⁠ban bejegyzett egyház lett, Őslakos Amerikai Egyház néven, éppen azért, hogy a törvény védje. Tagjai szigorúan kerülik az alkoholt.

A kereszténység maga is régi és belső dolog: mohawk katolikusok, krí metodisták, orosz ortodox unanganok élnek itt nemzedékek óta. Kateri Tekakwitha, a tizenhetedik századi mohawk lány, 2012 óta az egyház szentje.

== A jövendölés, amelyet nem ők írtak

1987\. augusztus 16-⁠án és 17-⁠én világszerte tömegek gyűltek össze hegyeken és piramisoknál, hogy együtt meditáljanak. A Harmonikus Konvergencia szervezője José Argüelles volt, művészettörténész, a tizenhárom holdas naptár későbbi megalkotója. A saját ihletői között két hopi vént is megnevezett, Dan Katchongvát és Thomas Banyacyát~#hiv(62). Életrajzírója és munkatársa, Stephanie South könyveiben, valamint az általuk alapított Law of Time alapítvány honlapján az „őslakos népek” ma is gyakran szerepelnek, mint az új idő tanúi~#hiv(23).

Érdemes megnézni, mit mondanak erről maguk az érintettek. A hopi jövendölésekről szóló alapos vallástörténeti munka szerzője egyetlen olyan jóslatot sem talált, amelyet az esemény #emph[előtt] jegyeztek volna le, és kimutatta, hogy a híres változatokat a huszadik század közepén, a hopik egyik belső politikai csoportja vitte a nagyvilág elé~#hiv(24).

Hasonló a „szivárványharcosok” sokat idézett hopi vagy krí próféciája. A forrása egy 1962-⁠es, keresztény térítő szellemű könyv, nem egy nemzet hagyománya~#hiv(50).

Argüelles naptára önálló alkotás, és aki örömét leli benne, annak nem kell lemondania róla. Csak a címkét kell helyesen kiállítani: huszadik századi amerikai szellemi mozgalom, amely indián képeket használ. A hopik szertartási évéhez, amelyet a nap kelési helye szerint a horizonton olvasnak le, nincs köze.

== Ami nem eladó

A nyolcvanas évek óta iparág nőtt arra, hogy idegenek pénzért árulnak „indián szertartást”. 1993-⁠ban lakoták, dakoták és nakoták közös nyilatkozatban utasították el ezt. A hopik falvaiban tábla kéri, hogy ne fényképezz, ne rajzolj, ne jegyzetelj. Nem barátságtalanság. Egy misén sem illik a pap kezéből kivenni a kelyhet, hogy jobban megnézzük.

#place.flush()
#biz((("16.1", [Az Egyesült Államok és Kanada évtizedekig tiltotta a szertartásokat, ezek titokban tovább éltek.]), ("16.2", [A potlecs jogi tanúságtétel is volt.]), ("16.3", [A Black Elk visszaemlékezéseit közlő könyv több híres mondata a lejegyző költőtől származik.]),), (("16.4", [A közismert hopi világvége-jóslatok mai alakja a huszadik század közepén született.]), ("16.5", [A peyote-vallás gyors terjedésében szerepe volt a rezervátumi élet válságának.]),), (("16.6", [Mennyire idősek a mai szertartások?]), ("16.7", [A Bighorn kőkerekét ki építette, és valóban a csillagokhoz igazították-e?]),))

#place.flush()
#fejezet(17, "Jel, kép, emlékezet", [Egy év egyetlen kép. Egy szerződés kétezer gyöngy. Az emlékezet nem papíron múlik, hanem azon, van-e valaki, aki felel érte.], c: okker)
Lone Dog, yanktonai dakota férfi minden télen összeült az öregekkel, és megkérdezte tőlük: miről nevezzük el az évet. Aztán egyetlen képet festett a bölénybőrre, az előző mellé, csigavonalban. Az első 1800-⁠ból való, az utolsó 1871-⁠ből.

#kep("/03_KEPEK_RENDEREK/fotok/wintercount.jpg", 125.9mm, "17.1", [Lone Dog téli számlálása, későbbi másolaton. Középről indul, és balra csavarodik kifelé.])

#kep("/02_ILLUSZTRACIOK/teli.svg", 126.0mm, "17.2", [Hogyan olvasd a téli számlálást: hét év jelentése. A rajzok egyszerűsített vázlatok.])

Az 1833-⁠as év minden síksági számlálásban ugyanaz: hullanak a csillagok. Aznap, november 13-⁠án hajnalban a Leonidák meteorraj óránként több tízezer hullócsillagot szórt az égre. Ez az egy kép elég ahhoz, hogy az összes bőrt a mi naptárunkhoz kössük~#hiv(25). A többi évben himlő, békekötés, különös vendég, egy lólopás, egy éhes tél.

Az őrző nem csak a képet tartotta számon. Mindegyikhez órákig tudott beszélni.

== Wampum

A wampum fehér és lila gyöngy, a tengerparti kagyló és csiga héjából csiszolva és átfúrva. A telepesek pénznek nézték, és egy ideig ők maguk is annak használták. A haudenosaunee népeknél szó volt, amely tárggyá vált. Nem lehetett érvényesen követet küldeni nélküle.

#kep("/02_ILLUSZTRACIOK/wampum.svg", 126.0mm, "17.3", [Két híres öv mintájának vázlata. Fent Hiawatha öve az öt néppel, középen Onondaga fája. Lent a Kétsoros wampum: két hajó egy folyón.])

A Kétsoros wampum két lila csíkja két hajó. Az egyikben a haudenosaunee, a másikban az érkezők törvényei és szokásai. Egymás mellett haladnak, ugyanazon a folyón, és egyik sem próbálja kormányozni a másikat. A hagyomány szerint 1613-⁠ban kötötték a hollandokkal. A hozzá kapcsolt papír okirat hamisítvány, a szerződés maga és az elve azonban a tizenhetedik század óta kimutatható.

== Sziklába írva

A Délnyugat sziklafalain több tízezer vésett kép van: spirálok, kezek, vadjuhok, lovasok. Az utóbbiak kormeghatározást is adnak, mert ló csak 1600 után lehet rajtuk. A legtöbb jelentését nem tudjuk. A leszármazott népek egy részét ismerik, és döntenek arról, mit mondanak el.

#kep("/03_KEPEK_RENDEREK/fotok/petroglif.jpg", 126mm, "17.4", [Az Újságszikla Utahban. Kétezer éven át véstek rá, egymás mellé és egymás fölé.], vag: 81mm)

A Nagy-tavaknál az anishinaabe midewiwin társaság nyírkéreg tekercsei énekek és tanítások sorrendjét rögzítették. Nem szót írtak, hanem emléket: aki megtanulta az éneket, a képről tudta, melyik következik.

== Főkönyvek

Az 1870-⁠es években, amikor bölénybőr már alig volt, a síksági harcosok a katonák és kereskedők számadáskönyveibe rajzoltak, színes ceruzával, a nyomtatott oszlopokon keresztül. Hetvenkét foglyot 1875-⁠ben a floridai Fort Marion erődbe vittek, és ott több száz rajz született. Az első oldalakon lovas csata. A későbbieken vonat, gőzhajó, iskolapad, és saját maguk, egyenruhában, háttal.

#kep("/03_KEPEK_RENDEREK/fotok/ledger2.jpg", 106.6mm, "17.5", [Medveszív cheyenne rajza a floridai Fort Marion börtönéből, 1875: cápafogás. A foglyok papírt és ceruzát kaptak, és elrajzolták, mi történt velük.])

== A totemoszlop, amit nem kell félreolvasni

Az oszlopon lévő medve, holló, kardszárnyú delfin egy család címere. Azt mondja el, honnan jön a család, milyen jogai vannak, kinek tartozik. Van oszlop, amely halottat őriz, van, amely vendéget fogad, és van, amely megszégyenít: az adós alakja addig áll az oszlopon, amíg nem fizet. A „legalul lévő a legkevésbé fontos” szólás téves, az alsó alak gyakran a leggondosabban faragott, mert azt látják közelről.

#kepalvo("/03_KEPEK_RENDEREK/fotok/totem.jpg", 78.0mm, "17.6", [A Gʼpsgolox-oszlop másolata Stockholmban. Az eredetit 2006-⁠ban visszakapta a haisla nép, a másolat az ő ajándékuk.])

Az oszlop fából van, hatvan-száz évig áll. Amikor kidől, sok helyen hagyják, hogy visszatérjen a földbe. A múzeum, amely hazahozta és üveg mögé tette, valamit megmentett, és valamit megállított.

== Kosár és fazék

A kép a használati tárgyakon is ott van. A mimbres fazekasok ezer éve olyan finom nyulakat, halakat, születéseket festettek a tálak belsejébe, hogy ma is megállítanak. A tálat a halott arcára borították, előtte középen kilyukasztották.

#kep("/03_KEPEK_RENDEREK/fotok/mimbres.jpg", 97.9mm, "17.7", [Mimbres tál, Új-Mexikó, 1000–1150 körül.])

A kaliforniai pomo kosárfonók fűszálnál vékonyabb gyökérrel dolgoztak, centiméterenként tucatnyi öltéssel. A minta egy pontján apró hibát hagytak: ajtót, amelyen a szellem kijár.

#place.flush()
#biz((("17.1", [A téli számlálások pontosan keltezhetők az 1833-⁠as meteorhullás alapján.]), ("17.2", [A wampumövek szerződéseket rögzítettek.]), ("17.3", [A totemoszlop családi címer és jogi állítás, nem bálvány.]),), (("17.4", [A Kétsoros wampum elve a 17. századi holland kapcsolatokból ered, az 1613-⁠as okirat viszont hamis.]), ("17.5", [A főkönyvi rajzok többségét férfi harcosok készítették.]),), (("17.6", [Mit jelentenek a legrégebbi sziklavésetek?]), ("17.7", [Hány wampumöv lappang még magángyűjteményben?]),))

#place.flush()
#pagebreak(weak: true)
#resz([Negyedik rész], [Hétköznapok], 4, zold, ((18, [Sátor, hogán, városház]), (19, [Bölény, lazac, vadrizs]), (20, [A kéz munkája]), (21, [Egy nap, egy élet]),))

#fejezet(18, "Sátor, hogán, városház", [Nincs indián ház. Van negyvenféle, és mindegyik pontos válasz arra, honnan fúj a szél és mi nő a közelben.], c: zold)
#kep("/02_ILLUSZTRACIOK/hazak.svg", 126.0mm, "18.1", [Nyolc ház, nagyjából azonos léptékben.])

== Tipi

A tipi nem egyszerű kúp. Hátrafelé meredekebb, elöl lankásabb, hogy a nyugati szélnek a háta feszüljön, és a tűz ne középen, hanem kissé előre, a füstnyílás alatt égjen. Két hosszú rúd kívülről mozgatja a füstszárnyakat: szél szerint állítják, mint egy vitorlát. Télen belső bélést kötnek be, a kettő közt felszálló levegő húzza ki a füstöt.

#kep("/02_ILLUSZTRACIOK/tipi.svg", 126.0mm, "18.2", [A tipi részei. A három- vagy négyrudas alapváz népenként változik.])

A borítás tizenkét-húsz bölénybőr volt, vászon csak a bölények eltűnése után. A sátor az asszonyé: ő varrta, ő állította fel, negyedóra alatt, két ember segítségével. Az ajtó keletre néz, a felkelő nap felé.

#kepalvo("/03_KEPEK_RENDEREK/fotok/tipi.jpg", 78.0mm, "18.3", [Pikani feketeláb tipik a víz mellett, Edward S. Curtis felvétele, 1910.])

== Földház

A Missouri menti népek igazi háza nem a sátor volt. Négy vastag oszlop, rá gerendák, fűzvessző, fű és vastag földréteg. Tizenkét méter átmérőjű, télen meleg, nyáron hűvös, a tetején lehet üldögélni és szárítani a kukoricát. Körülbelül tíz évig tartott ki, mert az oszlopok elkorhadtak. A tipit csak vadászúton használták.

== Pueblo

Kő és vályog, egymásra rakott szobákkal, létrával. A földszinten eredetileg nem volt ajtó, a tetőn át lehetett bemenni, és veszély esetén felhúzták a létrát. A vastag fal nappal felszívja a hőt, éjjel visszaadja. A falat a nők vakolták, tenyérrel, minden évben.

#kep("/03_KEPEK_RENDEREK/fotok/walpi.jpg", 126mm, "18.4", [Walpi, hopi falu az Első-fennsík csúcsán, Ansel Adams felvétele, 1941.], vag: 81mm)

#kep("/03_KEPEK_RENDEREK/fotok/hogan.jpg", 126mm, "18.5", [Navahó hogánok Monument Valleyben, tapasztott földdel borítva.], vag: 81mm)

== Hogán

A navahó hogán ma nyolcszögletű rönkház, a régi alak három villás rúdra támasztott földkunyhó. Ajtaja keletre nyílik. Belül a nap járása szerint közlekednek. A legtöbb családnak ma van rendes háza, és mellette hogánja: a szertartáshoz az kell.

== Deszkaház

Az északnyugati parton a cédrusfából fémszerszám nélkül is lehetett deszkát hasítani, élő fáról, úgy, hogy a fa megmaradt. A ház nagyobb volt, mint sok korabeli európai templom, tizenöt-húsz méter széles, benne négy-hat család, rang szerint, legbelül a főnök. A homlokzat a család arca.

#kep("/03_KEPEK_RENDEREK/kesz/deszkahaz.jpg", 126mm, "18.6", [Rekonstrukció: cédrusdeszka házak és oszlopok az esőerdő szélén, borús reggelen.], vag: 81mm)

== Wigwam

Az algonkin népek kupolája meghajlított fiatal fákból és nyírkéregből készült. Költözéskor a vázat otthagyták, a kérget tekercsben vitték. A #emph[wigwam] egyszerűen házat jelent.

#kep("/03_KEPEK_RENDEREK/fotok/wigwam.jpg", 123.4mm, "18.7", [Ojibwe kéregház Grand Portage-ban, Eastman Johnson festménye, 1857.])

#kep("/03_KEPEK_RENDEREK/fotok/apacsok.jpg", 126mm, "18.8", [Apacs asszonyok egy vászonnal fedett kunyhó, wickiup előtt, Arizona, 1880-⁠as évek.], vag: 81mm)

== Iglu

Az inuitok nagy része soha nem lakott benne egész évben. Kanada középső sarkvidékén téli vadászszállás volt, tömör szélfútta hóból, csigavonalban rakva, hogy sose dőljön be. Belül a fekvőhely magasabban van, mint a bejárat, így a hideg levegő lefolyik róla. Kint mínusz negyven, bent fagypont körül. Másutt kőből, gyepből, bálnacsontból építettek.

#kep("/03_KEPEK_RENDEREK/kesz/iglu.jpg", 126mm, "18.9", [Rekonstrukció: iglu este, belülről olajmécses világítja meg.], vag: 81mm)

== Mai házak

Egy mai rezervátumon lakókocsi, vályogház és új faház áll egymás mellett. A legnagyobb gond a lakáshiány: gyakran tízen-tizenöten élnek egy háromszobás házban. Navahó földön napelem jelent áramot olyan családoknak, akikhez soha nem ért el a vezeték. Az őslakos építészek pedig iskolát terveznek, amelyben a folyosó úgy vezet, ahogy a nap jár.

#place.flush()
#biz((("18.1", [A tipi csak a síkság háza volt, és ott is sok nép földházban lakott az év nagy részében.]), ("18.2", [A tipi, a hosszúház és a hogán a nők tulajdona volt.]), ("18.3", [Az iglu csak egyes inuit csoportok téli szállása.]),), (("18.4", [A deszkaházak mérete a rangot is mutatta.]), ("18.5", [A hogán keleti ajtaja és belső rendje a teremtéstörténethez igazodik.]),), (("18.6", [Mióta van tipi a síkságon? Kőkarikák több ezer évesek is akadnak, de nem mindegyik sátor nyoma.]),))

#place.flush()
#fejezet(19, "Bölény, lazac, vadrizs", [Mindenütt van egy élőlény, amelytől a többi függ. Ezt az emberek tudták, és úgy is bántak vele, mint egy rokonnal, aki el is mehet.], c: zold)
== A zuhatag

A kanadai Alberta egyik homokkőfala alatt tíz méter vastag csontréteg fekszik. Hatezer éven át itt hajtották a bölényeket a szakadékba. A legfürgébb fiatalok borjúbőrben, bőgve csalogatták a csordát a kőrakásokkal kijelölt sávba, mások farkasbőrben kerültek mögé. Az állat, ha rohan, nem látja a peremet. A helynek, Head-Smashed-In, a feketelábúak szerint egy fiú a névadója, aki alulról akarta végignézni.

#kep("/03_KEPEK_RENDEREK/fotok/hsi.jpg", 126mm, "19.1", [A Head-Smashed-In bölényzuhatag, Alberta.], vag: 81mm)

#kep("/02_ILLUSZTRACIOK/boleny.svg", 126.0mm, "19.2", [Mi lett a bölényből. A síksági népek nyolcvannál több felhasználását tartják számon.])

Egy ilyen vadászat után száz ember dolgozott napokig. A húst vékonyra szelték és szárították, zsírral és bogyóval összegyúrták: ez a pemmikán, amely évekig eláll. Kétszáz évvel később ez hajtotta a kanadai prémkereskedelem csónakjait is.

== A folyó, amely eltart

A Columbia zuhatagainál, Celilóban, legalább tízezer éve halásztak. A férfiak deszkaállványokról, hosszú nyelű hálóval merték ki a lazacot a tajtékból, a nők szárították és porrá törték. A folyó piacán bölénybőr, kagyló, rabszolga, obszidián cserélt gazdát. 1957. március 10-⁠én bezárták a The Dalles gát zsilipjeit, és a zuhatag négy és fél óra alatt eltűnt. Az öregek a partról nézték.

#kep("/03_KEPEK_RENDEREK/fotok/halaszat.jpg", 126mm, "19.3", [Halászok a Celilo-zuhatagnál, Russell Lee felvétele, 1941.], vag: 81mm)

Az első lazacot sok népnél ma is szertartással fogadják. Megeszik közösen, és a csontokat visszaadják a víznek, hogy a halak elmondják a többieknek, jól bántak velük. Közben néhány napig nem halásznak. Aki ezt babonának nézi, gondoljon bele: így az első raj mindig feljut ívni.

== Egy anishinaabe év

#kep("/02_ILLUSZTRACIOK/evkor.svg", 126.0mm, "19.4", [Az év köre a Felső-tónál. A belső gyűrű a tartózkodási helyet mutatja.])

Március végén juharfát csapolnak. Száz liter nedvből két-három liter szirup lesz, a cukor egész évre fűszer és gyógyszer. Májusban a folyószájakhoz mennek, süllőre és tokhalra. Nyáron nagy falvak, kert, bogyószedés, házasságkötések. Szeptember a vadrizsé, neve #emph[manoomin]. Késő ősszel fehérhal, télen szarvas és jávorszarvas, kis csoportokban, és a hosszú esték a történeteké. Ez a rend nem szegénység, hanem beosztás.

== Bálna

A Makah nép Washington állam csücskében nyolcfős cédruskenuval ment ki szürke bálnára, kagylóhegyű szigonnyal, fókabőr úszókkal. A szigonyos előtte hónapokig fürdött hideg patakban és imádkozott. 1500 körül, egy éjszaka, sárlavina temette be Ozette falut, és levegőtől elzárva megőrzött 55 ezer tárgyat: kosarakat, takarókat, faragott bálnauszonyt, hétszáz tengerividra-foggal kirakva. A makah nép saját múzeumot épített nekik.

1855-⁠ös szerződésük kimondja a bálnavadászat jogát. 1999-⁠ben, hetven év szünet után, elejtettek egyet. A világ egyik fele ünnepelt, a másik halálos fenyegetéseket küldött.

#kep("/03_KEPEK_RENDEREK/kesz/kenu.jpg", 126mm, "19.5", [Rekonstrukció: nyírkéreg kenu hajnali ködben, a Felső-tó egyik öblében.], vag: 81mm)

#kep("/03_KEPEK_RENDEREK/fotok/kajak.jpg", 126.0mm, "19.6", [Grönlandi inuit vadász kajakban, szigonnyal, 2006.])

== Vaj nincs, zsír van

Az északnyugati parton a gyertyahal olaját bölényszarukanállal csorgatták mindenre, és olyan messzire vitték a hegyeken át, hogy az ösvényeket zsírutaknak hívták. A sarkvidéken a fókaháj adta a fényt, a meleget és a C-vitamint is, nyersen. A Délnyugaton kék kukoricalisztből papírvékony lepényt sütöttek forró kőlapon, a #emph[pikit].

A híres „indián sült kenyér” viszont fiatal. A navahók Bosque Redondóban kapott lisztből, zsírból, cukorból kezdték el sütni, mert más nem volt. A fogságé, és a túlélésé is. Ma őslakos szakácsok egy része ezért nem teszi az étlapra, és inkább bölényt, vadrizst, cédrust, juhart szolgál fel.

#kep("/03_KEPEK_RENDEREK/fotok/lepeny.jpg", 126mm, "19.7", [Sült kenyér mai feltéttel.], vag: 81mm)

#place.flush()
#biz((("19.1", [A Head-Smashed-In zuhatagot mintegy hatezer éven át használták.]), ("19.2", [A Celilo-zuhatag a kontinens egyik legrégebbi, folyamatosan használt halászóhelye volt, 1957-⁠ben elárasztották.]), ("19.3", [A sült kenyér a 19. századi fogság idején született.]),), (("19.4", [Az első lazac szertartása a halállomány fennmaradását is szolgálta.]), ("19.5", [Ozette-et földrengés okozta sárlavina temethette be.]),), (("19.6", [Mennyire volt takarékos a bölényhajtás? Egyes lelőhelyeken minden csontot feltörtek, másokon az állatok nagy részét otthagyták.]),))

#place.flush()
#fejezet(20, "A kéz munkája", [Egy tárgyat háromszor készítenek el: egyszer fejben, egyszer kézzel, és egyszer akkor, amikor valaki használatba veszi.], c: zold)
== Szőnyeg, amely pajzs volt

A navahók a szövést a hagyomány szerint Pókasszonytól tanulták, a történészek szerint a pueblo férfiaktól, valószínűleg a tizenhetedik században. A kettő nem zárja ki egymást. A keret függőleges, a szövő a földön ül előtte, és rajz nélkül dolgozik. A régi vezéri takarót olyan sűrűre verték, hogy nem eresztette át az esőt, és száz bölénybőrt adtak érte. A vasúttal jöttek a turisták, és a takaróból szőnyeg lett.

#keppar(("/03_KEPEK_RENDEREK/fotok/navaho.jpg", 56.3mm, "20.1", [Navahó úgynevezett főnöki takaró, 19. század. Messzi síksági népek is lovakat adtak érte.]), ("/03_KEPEK_RENDEREK/fotok/juhnyaj.jpg", 64.7mm, "20.2", [Navahó juhnyáj, Edward S. Curtis felvétele, 1904. A gyapjúval kezdődik a szőttes.]))

A szélen sokszor egy vékony szál fut ki a keretből. A #emph[szellem útjának] hívják: a szövő így hagyja, hogy a figyelme kijöjjön a munkából, és legyen ereje a következőhöz.

== Fekete a feketén

#kep("/03_KEPEK_RENDEREK/fotok/maria.jpg", 126mm, "20.3", [Maria Martinez fekete edénye, San Ildefonso Pueblo, 1945 körül.], vag: 81mm)

1910 körül régészek ősi, fényes fekete cserepet mutattak Maria Martineznek San Ildefonso Pueblóban, és megkérdezték, tudna-e ilyet. Korong nélkül, agyaghurkából építette fel az edényt, kővel fényesítette, a férje, Julian festette. Az égetés közben, a legforróbb ponton, porrá zúzott lótrágyával fojtották el a tüzet. Az oxigén elfogyott, a vörös agyag korommal és vassal feketére vált. 1919 körül rájöttek, hogyan maradjon a festett rész matt, a többi tükörfényes.

Maria sokáig nem írta alá a munkáit, aztán a falubeliek edényeit is szignálta, hogy azokat is jobban megfizessék. Az első hopi, aki múzeumi hírnevet szerzett, Nampeyo volt, ő háromszáz évvel korábbi cserepekről tanult.

#keppar(("/03_KEPEK_RENDEREK/fotok/nampeyo2.jpg", 62.3mm, "20.4", [Nampeyo magtartó edénye, 1905 körül. A mintát ősi cserepekről tanulta.]), ("/03_KEPEK_RENDEREK/fotok/nampeyo.jpg", 58.7mm, "20.5", [Nampeyo, hopi-tewa fazekas a munkáival, 1900 körül.]))

== Tüske és gyöngy

Az üveggyöngy előtt sündisznótüske volt. Megfestették növényi levekkel, szájban puhították, laposra harapták, és bőrre varrták, sávokban, háromszögekben. Aki új ruhát varrt valakinek, minden öltésnél jó szándékkal gondolt rá, így a ruha védett.

#kepalvo("/03_KEPEK_RENDEREK/fotok/tullhimzes.jpg", 78.0mm, "20.6", [Krí mokaszin sündisznótüske-hímzéssel, 1795 előtt.])

A velencei és cseh üveggyöngy a tizennyolcadik században érkezett. A minták tovább éltek, csak a szín lett több. A nagy-tavi népek virágokat, a síkságiak mértani mintát varrtak belőle, és a kettő közt ma is messziről megmondható, ki honnan jött.

#kep("/03_KEPEK_RENDEREK/fotok/gyongy.jpg", 126mm, "20.7", [Gyöngyhímzéses mokaszin a shoshone Washakie főnök hagyatékából, 1900 körül.], vag: 81mm)

#kep("/03_KEPEK_RENDEREK/fotok/parfles.jpg", 126.0mm, "20.8", [Festett nyersbőr táska, parfleche, lakota munka, 1890 körül. A szárított húst és a ruhát ebben vitték.])

== Kutya, amelyről takaró lesz

A Salish-tenger partján az asszonyok külön kutyafajtát tartottak a gyapjáért, szigeteken, hogy ne keveredjen. Minden nyáron lenyírták, a gyapjút hegyi kecske szőrével fonták össze. A gyári takaró és a gyarmati rendelkezések után a fajta kihalt. 2023-⁠ban egy 1859-⁠ben elpusztult kutya, Mutton irhájából kiderült, hogy a fajta mintegy ötezer éve vált el más kutyáktól~#hiv(40). Az öregasszonyok unokái ezt addig is mesélték.

#kep("/03_KEPEK_RENDEREK/fotok/chilkat.jpg", 126mm, "20.9", [Chilkat takaró, Mary Ebbetts Hunt (Anisalaga) tlingit szövőnő munkája.], vag: 81mm)

== Kenu

#kep("/02_ILLUSZTRACIOK/kenu.svg", 126.0mm, "20.10", [A nyírkéreg kenu szerkezete keresztmetszetben.])

Egyetlen nagy nyírfa kérgét kora nyáron le lehet fejteni egy darabban. A földön kiterítik, belülről cédrusbordák feszítik, lucfenyő gyökerével varrják, gyantával és zsírral tömítik. Fordítva dolgoznak: előbb van a héj, aztán a váz. Egy ötméteres kenu huszonöt-harminc kiló, és fél tonnát visz. Az európaiak évszázadokig utazták be vele a kontinenst, és nem tudtak nála jobbat.

A sarkvidéki kajak ennél is személyesebb: a gazdája testméretéhez készült, karnyújtásban és araszban mérve.

#kep("/03_KEPEK_RENDEREK/fotok/haidakenu.jpg", 126mm, "20.11", [Haida kenu ünnepi úton. Egyetlen óriás cédrusból faragják.], vag: 81mm)

#kep("/03_KEPEK_RENDEREK/fotok/kosar.jpg", 126mm, "20.12", [Pomo szertartási kosár Kaliforniából, 1905-⁠ös gyűjtésből. A legszorosabb darabok a vizet is megtartották.], vag: 81mm)

== Magasépítők

1886-⁠ban, a Szent Lőrinc-folyó hídjánál mohawk munkásokat vettek fel kőfejtőnek, és kiderült, hogy szívesen járnak a gerendákon. 1907-⁠ben a québeci híd leszakadt, harminchárom kahnawakei férfi halt meg. Az asszonyok azt kérték, ne dolgozzanak többé mind egy hídon. Szétszóródtak, és felépítették az Empire State Buildinget, a Rockefeller Centert, a World Trade Centert. Nem igaz, hogy nem félnek a magasban. Azt mondják, ugyanúgy félnek, csak jobban kezelik.

#kep("/03_KEPEK_RENDEREK/fotok/mohawk.jpg", 126mm, "20.13", [Mohawk acélmunkások a Chrysler-toronyház építésén, New York, 1920-⁠as évek vége.], vag: 81mm)

#place.flush()
#biz((("20.1", [A navahó szövés, a pueblo fazekasság és a nyugati parti faragás ma is élő mesterség.]), ("20.2", [Maria és Julian Martinez 1919 körül dolgozta ki a matt-fényes fekete kerámiát.]), ("20.3", [A salish gyapjas kutya önálló, ősi fajta volt.]),), (("20.4", [A navahók a pueblo szövőktől tanultak, a 17. században vagy valamivel korábban.]),), (("20.5", [Kik és hol készítették a gyűjteményekben névtelenül őrzött tárgyakat? Sok múzeumi cédulán csak a törzs neve áll, a mesteré nem.]),))

#place.flush()
#fejezet(21, "Egy nap, egy élet", [Milyen volt gyereknek, asszonynak, öregnek lenni? Az emlékiratok meglepően derűsek, és tele vannak rokonokkal.], c: zold)
Charles Eastman, dakota nevén Ohiyesa, később Boston orvosi egyetemét végezte el, és ő látta el a Wounded Knee-i sebesülteket. A gyerekkoráról azt írta, hogy minden reggel kikérdezték: melyik oldalán világosabb a fák kérge, milyen madarat hallott, mi a neve a tónak~#hiv(18). Ha rosszul felelt, nem szidták, csak azt mondták, nézze meg jobban.

== A bölcső

Az újszülöttet deszkára vagy fonott keretre pólyálták, moha vagy gyékénypihe volt a pelenka. Az anyja a hátára vette, nyeregkápára akasztotta, fának támasztotta, így a baba ülve látta, amit a felnőttek. A verés ritka volt. A vendégségbe érkező európaiak panaszkodtak is rá, hogy az indiánok elkényeztetik a gyerekeiket.

A nevet a legtöbb helyen többször is kapta az ember. Volt csecsemőneve, gyerekneve, és olyan, amit kiérdemelt, örökölt vagy álmában kapott.

#kep("/02_ILLUSZTRACIOK/rokonsag.svg", 126.0mm, "21.1", [Anyaági nemzetség, vázlat. A gyerek a színét az anyjától kapja, a legfontosabb férfi rokona az anyja fivére.])

#kep("/03_KEPEK_RENDEREK/fotok/hopihaj.jpg", 126mm, "21.2", [Hopi asszony egy hajadon lány haját rendezi, 1900. A két oldalsó korong a férjhez mehető lányok viselete volt.], vag: 81mm)

== Kié a ház

A haudenosaunee, navahó, hopi, cherokee, tlingit és sok más népnél a leszármazás anyai ágon ment. A gyerek az anyja nemzetségéhez tartozott, a föld és a ház a nőké volt. Ha egy hopi asszony el akart válni, a férfi holmiját kitette az ajtó elé. A síkság és a Nagy-tavak több népe apai ágon számolt, a lakoták mindkettőn.

A szerepek sokfélék voltak. Több nép külön szóval nevezi azt, aki férfi testben női vagy nő testben férfi munkát vállalt, illetve harmadik helyet foglalt el a kettő között; a zuni We’wha, neves fazekas és szövő, 1886-⁠ban az elnökkel is találkozott Washingtonban. Harcoló asszonyok is voltak. A cheyenne Buffalo Calf Road Woman a Rosebud-csatában kivágtatott a lelőtt lovú bátyjáért, és a cheyenne-ek azóta úgy hívják a napot: amikor a lány megmentette a fivérét.

#keppar(("/03_KEPEK_RENDEREK/fotok/picotte.jpg", 49.5mm, "21.3", [Susan La Flesche Picotte omaha orvos, az első őslakos nő orvosi diplomával, 1889-⁠ben.]), ("/03_KEPEK_RENDEREK/fotok/koltozes.jpg", 71.5mm, "21.4", [Költöző asszonyok a síkságon, Charles M. Russell festménye, 1898.]))

== Játék

A lakrossz algonkin és irokéz földről származik. Néha falvak álltak ki egymás ellen, több száz játékossal, kilométeres pályán, napokig. Háború helyett is játszották, és gyógyító játéknak is nevezik: a Teremtőnek tetszik. A hálós botot a franciák püspökbothoz hasonlították, innen a neve.

#kep("/03_KEPEK_RENDEREK/fotok/lacrosse.jpg", 115.8mm, "21.5", [Labdajátékosok ütővel, George Catlin litográfiája, 1840-⁠es évek.])

A gyerekek hóval locsolt kígyópályán csúsztattak botot, babát öltöztettek, apró tipit állítottak. A csontjáték, amelyben ki kell találni, melyik kézben van a jelölt darab, ma is éjszakákon át tart, énekkel.

A világ legjobb atlétája 1912-⁠ben egy sauk és fox férfi volt, Jim Thorpe, Wa-Tho-Huk, Fényes Ösvény. Stockholmban megnyerte az öttusát és a tízpróbát, az utóbbit állítólag két különböző, szemétből előszedett cipőben, mert a sajátját ellopták. Az érmeit egy apró szabály miatt elvették. 2022-⁠ben, száztíz évvel később adták vissza neki teljesen.

#kepalvo("/03_KEPEK_RENDEREK/fotok/thorpe.jpg", 76.7mm, "21.6", [Jim Thorpe az 1912-⁠es stockholmi olimpián.])

== A bátorság

A síkságon a legnagyobb tett nem az ölés volt, hanem ha valaki megérintett egy élő ellenséget, és sértetlenül elvágtatott. Franciául #emph[coup], ütés a neve. Tollat kapott érte, és joga volt elmesélni, tanúk előtt, akik helyesbítették. A tollkorona minden tolla ilyen tett. Aki ma jelmezként veszi fel, olyan, mintha idegen kitüntetéseket tűzne ki.

A háború ezzel együtt háború volt. Skalpoltak, foglyot kínoztak és rabszolgát tartottak, mint más földrészeken is. A skalpolás megvolt a gyarmatosítás előtt, de tömeges iparrá akkor lett, amikor a gyarmati hatóságok fejpénzt fizettek a skalpokért, asszonyokéért és gyerekekéért is.

== Az öregek

A legtöbb nyelvben az #emph[öreg] tiszteleti szó. A döntéseknél a hetedik nemzedékre szokás gondolni, a haudenosaunee gondolat szerint. Ez a gyakorlatban úgy fest, hogy valaki megkérdezi: jó, és a te dédunokád dédunokája mit iszik majd?

== Powwow

A mai összejövetelek, a powwow-k estéje mindig ugyanúgy kezdődik: a nagy bevonulással. Elöl a sasfarktollas botok és a zászlók, mögöttük veteránok, aztán a táncosok korosztályonként. A dob a szív. A csörgőruha több száz bádogkúpja esőhangot ad. A tánc 1918 körül született, az ojibwéknél, amikor egy beteg kislány apja álmában látta, mitől gyógyul meg a gyereke.

#kep("/03_KEPEK_RENDEREK/fotok/powwow.jpg", 126mm, "21.7", [Táncosok egy mai powwow-n, a huron-wendat Wendakében, Québecben.], vag: 81mm)

Vendég is mehet. Az asztalnál lesz sült kenyér és sok kávé. Ha a műsorvezető azt mondja, mindenki tánca következik, az valóban mindenkire vonatkozik.

#place.flush()
#biz((("21.1", [Sok nép anyai ágon számolja a leszármazást, és a ház a nőké volt.]), ("21.2", [A lakrossz észak-amerikai indián eredetű.]), ("21.3", [A síksági tolldísz minden tolla igazolt tettet jelentett.]), ("21.4", [A skalpolás megvolt az európaiak előtt, a fejpénz tömegessé tette.]),), (("21.5", [A csörgőruhatánc az 1918-⁠as influenzajárvány idején terjedt el az ojibwéknél.]),), (("21.6", [Mekkora volt a várható élettartam az európaiak előtt? A csontleletek vidékenként nagyon eltérő képet adnak.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Ötödik rész], [Honnan tudjuk?], 5, tinta, ((22, [Akik leírták]), (23, [Magyar indiánok]), (24, [Húsz tévhit]), (25, [Ami nyitva maradt]),))

#fejezet(22, "Akik leírták", [A tudásunk nagy része idegenek jegyzetfüzetéből származik. Érdemes tudni, ki tartotta a ceruzát, és ki beszélt.], c: voros)
== Szemtanúk

George Catlin ügyvéd volt, aki 1830-⁠ban otthagyta az irodát, és hat év alatt több mint ötszáz képet festett ötvennél több népről. Karl Bodmer svájci festő 1833–34 telén a mandanok között élt; olyan pontosan rajzolta le a tolldíszeket, hogy ma is ezekről készítenek másolatot. Három évvel később jött a himlő, és a falu, amelyet lerajzolt, nem volt többé.

#kepalvo("/03_KEPEK_RENDEREK/fotok/catlin2.jpg", 78.0mm, "22.1", [Wi-jún-jon assziniboin vezető, ahogy Washingtonba indult, és ahogy hazatért. George Catlin, 1837–39.])

A jezsuiták évente küldött jelentései, a kereskedők számlái, a katonák naplói mind egy-egy ablak. Mindegyik ferde. A papok pogányt láttak, a kereskedő vevőt, a katona ellenséget. A nők munkájáról alig írtak, mert nem kérdezték őket.

== Curtis és a kiretusált óra

Edward S. Curtis 1907 és 1930 között húsz kötetben, több mint kétezer képpel örökítette meg a szerinte eltűnő népeket. Gyönyörű képek. Néhányról azonban kivette a kocsit, az esernyőt vagy az ébresztőórát, és volt, akire ő adta rá a ruhát. A képei ma egyszerre bizonyítékok és díszletek. A leszármazottak közben szeretik őket, mert sokszor ez a nagyapjuk egyetlen arcképe.

#kep("/03_KEPEK_RENDEREK/fotok/curtis.jpg", 126mm, "22.2", [Curtis képe egy pikani sátorban. Az egyik nyomaton a két férfi között álló ébresztőórát kiretusálta.], vag: 81mm)

== A néprajz

Franz Boas, a mai néprajz egyik alapítója, megmutatta, hogy a kultúrák nem lépcsőfokok egy létrán. Kvakvakaʼwakv anyagának nagy részét George Hunt gyűjtötte, tlingit anya és angol apa gyermeke, több tízezer oldalon. A neve sokáig a lábjegyzetben állt.

Ella Deloria yankton dakota nyelvész a rokonaitól írta le a dakota nyelvet, belülről. Az unokaöccse, Vine Deloria Jr. 1969-⁠ben megjelent könyvében kegyetlenül megtréfálta az antropológusokat, akik nyaranta megszállják a rezervátumot~#hiv(17). Azóta sok helyen a közösség dönti el, ki kutathat és mit.

#kepalvo("/03_KEPEK_RENDEREK/fotok/ishi.jpg", 78.0mm, "22.3", [Ishi, a yahi nép utolsó ismert tagja, 1914-⁠ben, tűzgyújtás közben.])

Ishi 1911-⁠ben jött elő a kaliforniai hegyekből. A népét negyven év alatt levadászták: Kaliforniában 1846 és 1873 között az őslakosság mintegy 150 ezerről 30 ezerre esett, és ezreket milíciák öltek meg, amelyek a számlát az állammal fizettették ki~#hiv(41). Ishi a San Franciscó-i egyetemi múzeumban lakott, nyilat pattintott a látogatóknak, és barátokat szerzett. A nevét nem árulta el; az #emph[ishi] csak annyit jelent, ember. Halála után, a kérése ellenére, kivették az agyát. 2000-⁠ben temették el a testével együtt, rokon népek.

== Csontok a szekrényben

A huszadik század végén az amerikai múzeumokban és egyetemeken százezernél több őslakos ember maradványai feküdtek dobozokban. Némelyiket csatatérről gyűjtötték. Az 1990-⁠ben hozott törvény kimondta, hogy vissza kell adni őket. A munka lassan haladt, ezért 2024-⁠ben szigorították a szabályt: a kiállításhoz és kutatáshoz a leszármazottak előzetes beleegyezése kell, és több nagy múzeum egész termeket takart le.

== Az új eszközök

A repülőről lézerrel letapogatott földfelszín megmutatja a szétszántott halmokat. A DNS rokonságot igazol. A fák évgyűrűi évre pontos dátumot adnak. A csontok izotópjai elárulják, hol nőtt fel valaki. A nagy változás mégsem ezek egyike. Az, hogy a szerzők között ott vannak azok, akikről a cikk szól: a lovak vizsgálatát lakota tudós kezdeményezte, a kutyáét salish tudásőrzők segítették.

#kep("/02_ILLUSZTRACIOK/forrasok.svg", 126.0mm, "22.4", [Mit miből tudunk. Egy-egy kérdéshez legalább két, egymástól független forrás kell.])

#place.flush()
#biz((("22.1", [A 19. századi leírások és képek nélkülözhetetlenek, de szerkesztettek.]), ("22.2", [Curtis több felvételen eltüntette a kor tárgyait.]), ("22.3", [Kalifornia őslakosságának nagy része 1846 és 1873 között elpusztult, részben szervezett gyilkosságok miatt.]), ("22.4", [Az emberi maradványok visszaadását 1990 óta törvény írja elő.]),), (("22.5", [A közösségekkel közösen végzett kutatás pontosabb eredményt ad, mert a szóbeli hagyomány jó kérdéseket tesz fel.]),), (("22.6", [Mennyi tudás veszett el azzal, hogy a nőket nem kérdezték?]),))

#place.flush()
#fejezet(23, "Magyar indiánok", [A Duna szigetein a harmincas években sátrak álltak, és egy keletkutató volt a törzsfőnök. Hogy kerültek ide?], c: voros)
Az első magyarok, akik valóban jártak indiánok között, nem játszani mentek. Bölöni Farkas Sándor 1831-⁠ben utazta be az Egyesült Államokat, és a könyvében rosszallóan írt arról, hogyan bánnak a bennszülöttekkel. A szabadságharc után menekültek érkeztek, köztük Xántus János.

== Xántus

Xántus János 1851-⁠től tizenhárom évet töltött Amerikában. Volt katona, térképész, partimérő, és szenvedélyes gyűjtő: állatok és növények ezreit küldte a washingtoni Smithsonian Intézetnek. Több faj az ő nevét viseli. #emph[Levelei Éjszakamerikából] 1858-⁠ban jelent meg Pesten, a magyar olvasó innen kapta az első közeli képet a prériről. Később kiderült, hogy egyes részeket angol útleírásokból vett át, a saját élményeként~#hiv(26). A gyűjtései valódiak. 1872-⁠ben ő lett a Néprajzi Múzeum elődjének első vezetője.

#kepalvo("/03_KEPEK_RENDEREK/fotok/xantus.jpg", 78.0mm, "23.1", [Xántus János, a természettudós és gyűjtő, Barabás Miklós képén.])

== Winnetou

A magyar gyerekek indiánképe viszont két íróasztalnál született. James Fenimore Cooper amerikai volt, és ismerte a határvidéket, de az utolsó mohikán alakját jobbára könyvekből rakta össze. A mohikánok, saját nevükön Muh-he-con-neok, ma Wisconsinban élnek, van tanácsuk, könyvtáruk és kaszinójuk.

Karl May szász író soha nem járt a prérin, amikor Winnetout megírta. Börtönben olvasta össze az anyagát, és 1893-⁠ban olyan apacs főnököt teremtett, aki egy német mérnök vértestvére, és keresztényként hal meg. Az igazi mescalero apacsok közben a rezervátumukon éheztek. May 1908-⁠ban jutott el Amerikába, először és utoljára, vonattal, a Niagaráig és környékére.

#kepalvo("/03_KEPEK_RENDEREK/fotok/karlmay.jpg", 78.0mm, "23.2", [Karl May, Winnetou német szerzője.])

Németországban ebből mozgalom lett, fesztivállal és egyesületekkel~#hiv(54). Magyarországon könyv: 1974-⁠ben egyetlen kiadás 120 ezer példányban jelent meg~#hiv(5). Az 1950-⁠es évektől kiadott magyar szövegek ifjúsági átdolgozások voltak, rövidítve~#hiv(43). Az idősebbek a jugoszláv tájon forgatott filmekre is emlékeznek, francia színésszel a címszerepben.

== Baktay a Dunakanyarban

Baktay Ervin, a festő, indológus és India kutatója, gyerekkora óta játszott indiánt. A harmincas évek elején Kismaros, Zebegény és Verőce környékén barátaival tábort vert: festők, tanárok, színészek, hivatalnokok, mindegyik indián névvel. 1931-⁠ben már Verőcén is tábort ütöttek~#hiv(15). A dunai indiánok Baktay halála után is folytatták, egészen 2005-⁠ig~#hiv(28, 69). A fényképeket ma a Hopp Ferenc Ázsiai Művészeti Múzeum őrzi, a dunai kenuval, a tipivel és a békepipával. Baktay azt vallotta, hogy ez játék, de olyan, amelyben az ember a természethez és a becsületszóhoz tanul vissza.

#kepalvo("/03_KEPEK_RENDEREK/fotok/baktay.jpg", 67.1mm, "23.3", [Baktay Ervin, indológus és a dunai indiántábor alapítója.])

== Fehér Szarvas és a rendőrség

Borvendég Deszkáss Sándor a negyvenes években Fehér Szarvas néven írt öt indiánregényt. A cserkészek ezekből tanulták a játékot. 1948 után a cserkészetet feloszlatták, és az indiánosdi gyanússá vált: az írót előállították, az indián ereklyéit elkobozták, a könyvei nem jelenhettek meg.

A hatvanas évek elején a belügyi szervek „Indiánok” fedőnéven nyitottak ügyet. Egy kaposvári baráti kör leveleiben azt találták, hogy a törzs tagjai önmaguk tökéletesítésére, az elnyomott indián nép és a magyar nép ügyére esküdtek. Ötvenhat embert hallgattak ki, nyolcat letartóztattak, tizenhat lakásban kutattak. 1963 elején Borvendéget és négy társát államellenes összeesküvésért elítélték, néhány hónappal később amnesztiát kaptak~#hiv(69). Magyarországon tehát volt idő, amikor valakit azért zártak börtönbe, mert indiánost játszott.

== A Bakony

1961-⁠ben Cseh Tamás, a későbbi énekes, tizennyolc évesen barátaival a bakonybéli erdőben kezdett hadijátékot. Törzsek alakultak, saját kezűleg készített ruhával, fegyverrel, sátorral. Aki eltalálva elesett, kiállt. Évente kétszer, télen és nyáron, hetekre eltűntek a század elől. A rendőrség figyelte őket: gyanús volt, ha felnőtt emberek ennyire komolyan játszanak. Cseh Tamást a tábor Füst a szemében néven ismerte. 2009-⁠ben halt meg, a tábort azóta is megtartják~#hiv(21, 69).

== Mit gondolnak erről ők

Az őslakos vélemények megoszlanak. Van, akit megmosolyogtat vagy meghat, hogy a világ túlsó végén valaki hónapokig varr egy mokaszint. Van, akit sért, különösen, ha szertartást utánoznak vagy tolldíszt hordanak. A német egyesületekben járt lakoták és ojibwék közül többen azt mondták, a legnagyobb baj nem a ruha, hanem hogy a látogató 1870-⁠es embert vár, és csalódott, amikor egy mérnök száll le a repülőről.

Philip Deloria történész szerint az indiánnak öltözés mindig az öltözőről szól: arról, mi hiányzik neki~#hiv(16). A magyar táborokból jól látszik, mi hiányzott 1931-⁠ben, 1949-⁠ben és 1961-⁠ben. Erdő, szabadság, adott szó.

A játékkal nincs baj, ha tudjuk, hogy játék. A kép, amelyet Winnetou hagyott bennünk, szép, és a könyv végére talán az is látszik, hogy a valóság érdekesebb.

#place.flush()
#biz((("23.1", [A magyar indiánkép fő forrásai Cooper és Karl May regényei, mindkettő erősen kitalált.]), ("23.2", [Xántus János gyűjtései valódiak, útleírásának egy része átvétel.]), ("23.3", [Baktay Ervin a harmincas évek elejétől, Cseh Tamás 1961-⁠től szervezett indiántábort. 1963-⁠ban Borvendég Deszkáss Sándort és négy társát egy „Indiánok” fedőnevű ügyben elítélték.]),), (("23.4", [A táborok vonzerejét a két korszak politikai légköre is növelte.]),), (("23.5", [Xántus Jánosról mintázta-e Karl May Old Shatterhand alakját? Többen állították, bizonyíték nincs rá.]), ("23.6", [Mennyi őslakos eredetű tárgy van magyar magángyűjteményben, és honnan került oda?]),))

#place.flush()
#fejezet(24, "Húsz tévhit", [Rövid válaszok gyakori mondatokra. Egyik sem ostoba, valahonnan mind jön.], c: voros)
#tevhit(1, [„Az indiánok kihaltak.”], [Az Egyesült Államokban 9,7 millióan, Kanadában 1,8 millióan vallják magukat őslakosnak. A népességük fiatal és nő.])

#tevhit(2, [„Sátorban laktak.”], [Csak a síkságon, és ott is sokan csak vadászat idején. A többség faluban élt, fából, földből, kőből vagy kéregből épült házban.])

#tevhit(3, [„Tollkoronát hordtak.”], [A hosszú tollkorona néhány síksági nép kitüntetése volt, kevés férfié. A vadnyugati cirkuszok és a filmek adták rá mindenkire.])

#tevhit(4, [„Mindig is lovon jártak.”], [Lovuk legkorábban az 1600-⁠as évek óta volt. A lovas korszak nagyjából kétszáz évig tartott, a gyalogos több mint húszezerig.])

#tevhit(5, [„Vándoroltak, nem volt hazájuk.”], [A legtöbb nép vagy állandó faluban lakott, vagy évről évre ugyanazokat a helyeket járta be. Ácoma és a hopi Oraibi régebbi, mint a legtöbb magyar falu.])

#tevhit(6, [„Üres vadon volt.”], [Milliók éltek itt, égetéssel, kertekkel, halastavakkal alakított tájban. Az ürességet nagyrészt a járványok hozták, közvetlenül a telepesek előtt.])

#tevhit(7, [„Vörös a bőrük.”], [Nem az. A szó valószínűleg az indián szónokok saját szóhasználatából és a vörös festékből ered, később gúnynév lett. A washingtoni futballcsapat 2020-⁠ban hagyta el.])

#tevhit(8, [„Manhattant huszonnégy dollárért adták el.”], [1626-⁠ból egy holland levél hatvan forint értékű árut említ. Okirat nincs. A lenapék valószínűleg közös használatot értettek rajta, nem örök lemondást.])

#tevhit(9, [„Seattle főnök szerint a föld nem az emberé.”], [A híres környezetvédő szöveget 1971-⁠ben írta Ted Perry forgatókönyvíró. Si’ahl 1854-⁠es beszédéről egy telepes orvos adott ki változatot, harminchárom évvel később.])

#tevhit(10, [„A totemoszlop indián jelkép.”], [Az északnyugati part néhány népéé. A préri lakója éppúgy nem állított ilyet, mint egy alföldi gazda jurtát.])

#tevhit(11, [„Az álomfogó ősi indián amulett.”], [Az ojibwék készítették, bölcsőre, gyerekek védelmére. A többi néphez az 1960-⁠as évektől, boltokba a nyolcvanasoktól jutott el.])

#tevhit(12, [„Nem ismerték az írást.”], [Mexikótól északra teljes írás valóban nem volt az európaiak előtt. Volt viszont téli számlálás, wampum, kéregtekercs, és 1821-⁠ben Sequoyah egyedül alkotott szótagírást.])

#tevhit(13, [„Békében éltek, amíg a fehérek meg nem jöttek.”], [Háborúztak is, városfalat építettek, foglyokat ejtettek. Hosszú békék is voltak, és olyan szövetség, amely mintát adhatna.])

#tevhit(14, [„Tökéletes természetvédők voltak.”], [Emberek voltak. Volt túlvadászat és kimerült föld is. A különbség az, hogy a legtöbb helyen a hosszú távú visszafogásra szabály és szertartás szoktatott.])

#tevhit(15, [„A fehérek szándékosan fertőzött takarókat osztogattak.”], [Egy eset igazolt: 1763-⁠ban, Fort Pittnél. A járványok elsöprő többsége magától, kereskedőkkel és utazókkal terjedt, az oltás elmaradása viszont többször döntés volt.])

#tevhit(16, [„Nem bírják az alkoholt, ez genetikai.”], [Nincs rá bizonyíték, hogy másként bontanák le. Az őslakos felnőttek között az országos átlagnál több a teljesen absztinens. Ahol baj van, ott szegénység és trauma is van.])

#tevhit(17, [„Pénzt kapnak az államtól, és nem adóznak.”], [Szövetségi jövedelemadót fizetnek. A járandóságok nagy része szerződéses tartozás: a földért ígért iskola és orvos.])

#tevhit(18, [„Mind gazdagok a kaszinóktól.”], [A nemzetek alig felének van játékterme, és a bevétel nagy része néhányhoz folyik be. A legszegényebb amerikai megyék közül több rezervátumon van.])

#tevhit(19, [„A dédanyám cherokee hercegnő volt.”], [Hercegnők nem voltak. A családi történet lehet igaz másképp, de a nemzethez tartozást névjegyzék és közösség dönti el.])

#tevhit(20, [„Füstjellel és egyszavas mondatokkal beszéltek.”], [Füstjelet néhány síksági és délnyugati nép használt, egyszerű, előre megbeszélt üzenetre. A „hau” a lakotáknál valódi köszönés, férfiaké. A tört beszédet a filmek találták ki.])

#place.flush()
#fejezet(25, "Ami nyitva maradt", [Egy jó könyv végén több kérdés van, mint az elején. Ezeket érdemes továbbvinni.], c: voros)
Mikor léptek be az első emberek? White Sands lábnyomai húszezer év fölé tolták a határt, de a gyerekek lábnyoma nem mondja meg, mióta éltek ott a szüleik. Az elöntött part alatt, a mai sekély tengerben lehet a válasz.

Hányan voltak 1492-⁠ben? Kétmillió vagy tizennyolc? A becslések mögött nem csak számolás van, hanem az is, mekkorának gondoljuk a veszteséget. A lézeres felmérések és a tavak iszapja lassan szűkíti a tartományt.

Milyen nyelven beszéltek Cahokiában? Írás nem maradt. A leszármazott népek hagyománya és a helynevek egy sziú nyelvű mag felé mutatnak, mások többnyelvű várost képzelnek el.

#kep("/03_KEPEK_RENDEREK/fotok/monument.jpg", 126mm, "25.1", [Monument Valley, navahó föld. Navahó neve Tsé Biiʼ Ndzisgaii, fehér csíkok a sziklák között.], vag: 81mm)

Megmaradnak-e a nyelvek? A következő húsz év eldönti. Van, ahol tíz idős beszélő él, és van, ahol háromszáz gyerek jár olyan óvodába, ahol egész nap navahóul, mohawkul vagy krí nyelven szólnak hozzájuk.

Visszakerülhet-e a föld? Néhol már megtörtént. Kaliforniában a yurok nép 2025-⁠ben 190 négyzetkilométernyi erdőt kapott vissza a Klamath mentén, az állam eddigi legnagyobb ilyen átadásában. Minnesotában, Maine-ben, Brit Columbiában is adtak vissza szigetet, erdőt, partot. A legtöbbször nem per dönt, hanem egy polgármester, egy egyház, egy család, amely úgy érzi, így rendes.

Mit kezdjünk mi, akik messziről olvassuk ezt? Talán elég, ha legközelebb, amikor az indián szót halljuk, nem egy lovas árnyképe jut eszünkbe a naplementében, hanem egy kérdés: melyik nemzetből?

#kep("/03_KEPEK_RENDEREK/kesz/cimkep.jpg", 126mm, "25.2", [Rekonstrukció: tábor a síkságon, este. A sátrakat belülről a tűz világítja meg.], vag: 81mm)

Lakotául a búcsúzásra nincs külön szó. Azt mondják, #emph[tókša akhé], vagyis nemsokára megint.

#place.flush()
#biz((("25.1", [Az őslakos nemzetek száma, népessége és jogi súlya a 20. század eleje óta nő.]), ("25.2", [A földek visszaadása elkezdődött, egyelőre kis területeken.]),), (("25.3", [A következő két évtized a legtöbb nyelv sorsát eldönti.]),), (("25.4", [Mikor érkeztek?]), ("25.5", [Hányan voltak?]), ("25.6", [Milyen nyelven beszélt Cahokia?]), ("25.7", [Mi alszik még a Csendes-óceán partja előtt, a víz alatt?]),))

#place.flush()
#set text(size: 10pt)
#set par(first-line-indent: 0mm, spacing: 0.8em)
#nagycim("Időrend", [A könyvben tárgyalt események egy oszlopban. A régebbi évszámok mérésen alapulnak, a „körül” szó valódi bizonytalanságot jelez.], jel: "A", ide: "fug-A")
#tabla([A kezdetektől 1492-⁠ig], ([Mikor], [Mi történt], [Fejezet],), (([23–21 ezer éve], [Emberi lábnyomok White Sandsnél], [3],), ([14 500 éve], [Monte Verde táborhelye, Chile], [3],), ([13 050–12 750 éve], [A clovisi kultúra], [3],), ([7700 éve], [A Mazama vulkán kitörése], [15],), ([Kr. e. 3500 körül], [Watson Brake halmai], [5],), ([Kr. e. 2100 körül], [Kukorica a Délnyugaton], [4],), ([Kr. e. 1700–1100], [Poverty Point], [5],), ([Kr. e. 100-Kr. u. 400], [Hopewell földművek], [5],), ([850–1150], [Chaco nagy házai], [6],), ([1021], [Vikingek Új-Fundlandon], [8],), ([1050 körül], [Cahokia várossá válik], [5],), ([1124 körül], [Kivágják a cahokiai óriásoszlop fáját], [5],), ([1276–1299], [Nagy aszály a Délnyugaton], [6],), ([1350 körül], [Cahokia kiürül], [5],), ([1142 vagy 15–16. század], [A haudenosaunee szövetség megalakulása], [7],),), (9.56, 13.72, 4.06,))

#tabla([1492-⁠től 1800-⁠ig], ([Mikor], [Mi történt], [Fejezet],), (([1492], [Kolumbusz partra száll a Karib-térségben], [1],), ([1539–43], [Hernando de Soto hadjárata a Délkeleten], [2],), ([1607], [Jamestown megalapítása Powhatan földjén], [8],), ([1616–19], [Járvány Új-Anglia partján], [8],), ([1621], [Őszi lakoma Plymouthban], [8],), ([1637], [A Mystic folyó menti mészárlás], [8],), ([1675–76], [Metacomet háborúja], [8],), ([1680], [A pueblo népek felkelése], [8],), ([1700 körül], [A comanche-ok a déli síkságon], [9],), ([1722], [A tuscarora nép csatlakozik a szövetséghez], [7],), ([1763], [Pontiac háborúja, királyi kiáltvány], [8],), ([1779], [Sullivan hadjárata a haudenosaunee városok ellen], [7],), ([1786], [Comanche-spanyol béke], [9],), ([1791], [A Wabash menti győzelem], [10],),), (5.25, 16.24, 4.06,))

#tabla([1800-⁠tól 1900-⁠ig], ([Mikor], [Mi történt], [Fejezet],), (([1804–06], [Lewis és Clark útja, Sacagawea], [9],), ([1813], [Tecumseh halála], [10],), ([1821], [Sequoyah elkészül a szótagírással], [10],), ([1828], [Megjelenik a Cherokee Phoenix], [10],), ([1830], [Kitelepítési törvény], [10],), ([1832], [Worcester kontra Georgia], [10],), ([1833\. november 13.], [Hullócsillagok éjszakája], [17],), ([1837], [Himlőjárvány a Missouri mentén], [9],), ([1838–39], [A cherokee-k kitelepítése], [10],), ([1851], [Első Fort Laramie-i szerződés], [11],), ([1862], [Dakota háború, 38 kivégzés], [11],), ([1864], [Sand Creek], [11],), ([1864–68], [A navahók Hosszú Menetelése és hazatérése], [11],), ([1868], [Második Fort Laramie-i szerződés], [11],), ([1876], [Little Bighorn], [11],), ([1877], [A nez perce menekülés, Őrült Ló halála], [11],), ([1879], [Megnyílik a carlisle-i iskola], [12],), ([1886], [Geronimo megadja magát], [11],), ([1887], [Dawes-törvény], [12],), ([1889 körül], [Néhány száz szabad bölény marad], [11],), ([1890\. december 29.], [Wounded Knee], [11],),), (8.01, 14.49, 4.06,))

#tabla([1900-⁠tól máig], ([Mikor], [Mi történt], [Fejezet],), (([1911], [Ishi előjön a hegyekből], [22],), ([1912], [Jim Thorpe olimpiai győzelmei], [21],), ([1918], [Choctaw kódbeszélők Franciaországban], [13],), ([1924], [Amerikai állampolgárság], [12],), ([1934], [A föld feldarabolásának vége], [12],), ([1942–45], [Navahó kódbeszélők], [13],), ([1951], [Kanada feloldja a potlecstilalmat], [12],), ([1953], [A megszüntetés politikája], [13],), ([1957], [Elárasztják a Celilo-zuhatagot], [19],), ([1961], [Az első bakonyi indiántábor], [23],), ([1969–71], [Alcatraz megszállása], [13],), ([1973], [Wounded Knee megszállása], [13],), ([1975], [Önrendelkezési törvény], [13],), ([1978], [Törvények a vallásról és a gyermekekről], [13],), ([1980], [Ítélet a Fekete-hegyekről], [13],), ([1990], [Törvény a maradványok visszaadásáról], [22],), ([2008], [Kanada bocsánatot kér], [12],), ([2020], [A McGirt-ítélet], [13],), ([2021], [Deb Haaland miniszter lesz], [13],), ([2024], [Lebontják a Klamath gátjait, elnöki bocsánatkérés], [12, 13],), ([2025], [Szövetségi elismerést kap a lumbee nemzet], [1],),), (4.06, 16.48, 4.06,))

#nagycim("Népek", [Ötven nép a könyvből, a saját nevével és mai földjével. A saját nevek írása közösségenként eltér; a leggyakoribb alakot adjuk.], jel: "B", ide: "fug-B")
#tabla([Kelet és a Nagy-tavak], ([Magyar név], [Saját név], [Nyelvcsalád], [Hol élnek ma],), (([mohawk], [Kanien’kehá:ka], [irokéz], [New York, Québec, Ontario],), ([seneca], [Onödowa’ga:’], [irokéz], [New York, Oklahoma],), ([onondaga], [Onöñda’gega’], [irokéz], [New York, Ontario],), ([oneida], [Onʌyote’a:ka], [irokéz], [New York, Wisconsin, Ontario],), ([huron (wendat)], [Wendat], [irokéz], [Québec, Oklahoma],), ([lenape (delaware)], [Lenape], [algonkin], [Oklahoma, Wisconsin, Ontario],), ([wampanoag], [Wôpanâak], [algonkin], [Massachusetts],), ([mohikán], [Muh-he-con-ne-ok], [algonkin], [Wisconsin],), ([ojibwe], [Anishinaabe], [algonkin], [Minnesota, Wisconsin, Michigan, Ontario],), ([odawa], [Odaawaa], [algonkin], [Michigan, Oklahoma, Ontario],), ([menominee], [Omāēqnomenēwak], [algonkin], [Wisconsin],), ([shawnee], [Shaawanwaki], [algonkin], [Oklahoma],), ([miami], [Myaamiaki], [algonkin], [Oklahoma, Indiana],), ([krí], [Nêhiyawak], [algonkin], [Kanada, Alberta és Québec között],),), (7.69, 7.36, 5.62, 13.98,))

#tabla([Délkelet], ([Magyar név], [Saját név], [Nyelvcsalád], [Hol élnek ma],), (([cherokee], [Aniyvwiya], [irokéz], [Oklahoma, Észak-Karolina],), ([creek], [Mvskoke], [muszkogi], [Oklahoma, Alabama],), ([choctaw], [Chahta], [muszkogi], [Oklahoma, Mississippi],), ([chickasaw], [Chikashsha], [muszkogi], [Oklahoma],), ([seminole], [Seminole, Miccosukee], [muszkogi], [Oklahoma, Florida],), ([lumbee], [Lumbee], [angol], [Észak-Karolina],), ([powhatan népek], [Pamunkey, Mattaponi és mások], [algonkin], [Virginia],),), (6.69, 11.01, 5.62, 9.86,), egyben: true)

#tabla([A síkság], ([Magyar név], [Saját név], [Nyelvcsalád], [Hol élnek ma],), (([lakota (nyugati sziú)], [Lakȟóta], [sziú], [Dél-Dakota, Észak-Dakota],), ([dakota (keleti sziú)], [Dakȟóta], [sziú], [Minnesota, Dél-Dakota, Manitoba],), ([cheyenne], [Tsitsistas], [algonkin], [Montana, Oklahoma],), ([arapaho], [Hinono’eino], [algonkin], [Wyoming, Oklahoma],), ([feketeláb], [Niitsitapi], [algonkin], [Montana, Alberta],), ([varjú], [Apsáalooke], [sziú], [Montana],), ([mandan], [Nueta], [sziú], [Észak-Dakota],), ([hidatsa], [Hiraacá], [sziú], [Észak-Dakota],), ([arikara], [Sahnish], [caddo], [Észak-Dakota],), ([pawnee], [Chaticks si chaticks], [caddo], [Oklahoma],), ([osage], [Wažáže], [sziú], [Oklahoma],), ([omaha], [Umoⁿhoⁿ], [sziú], [Nebraska],), ([comanche], [Numunu], [uto-azték], [Oklahoma],), ([kiowa], [Ka’igwu], [kiowa-tanoa], [Oklahoma],),), (8.95, 8.64, 5.62, 11.85,))

#tabla([Délnyugat és a nagy medence], ([Magyar név], [Saját név], [Nyelvcsalád], [Hol élnek ma],), (([navahó], [Diné], [dene], [Arizona, Új-Mexikó, Utah],), ([apacs], [Ndé, Indé], [dene], [Arizona, Új-Mexikó, Oklahoma],), ([hopi], [Hopituh Shi-nu-mu], [uto-azték], [Arizona],), ([zuni], [A:shiwi], [magányos nyelv], [Új-Mexikó],), ([taos és más pueblók], [Tiwa, Tewa, Towa, Keres], [kiowa-tanoa, keres], [Új-Mexikó],), ([o’odham], [Tohono O’odham], [uto-azték], [Arizona, Sonora],), ([shoshone], [Newe], [uto-azték], [Wyoming, Idaho, Nevada],), ([pajút], [Numu], [uto-azték], [Nevada, Oregon, Kalifornia],),), (8.33, 9.56, 8.01, 11.01,), egyben: true)

#tabla([Nyugat és észak], ([Magyar név], [Saját név], [Nyelvcsalád], [Hol élnek ma],), (([nez perce], [Niimíipuu], [sahaptin], [Idaho, Washington],), ([yurok], [Oohl], [algonkinnal rokon], [Kalifornia],), ([karuk], [Áraar], [magányos nyelv], [Kalifornia],), ([pomo], [Pomo], [pomo], [Kalifornia],), ([makah], [Qʷidiččaʔa·tx̌], [vakas], [Washington],), ([kvakvakaʼwakv], [Kwakwakaʼwakw], [vakas], [Brit Columbia],), ([haida], [Xaayda], [magányos nyelv], [Brit Columbia, Alaszka],), ([tlingit], [Lingít], [na-dene], [Alaszka, Yukon],), ([inuit], [Inuit], [eszkaleut], [Alaszka, Kanada, Grönland],),), (6.34, 6.69, 7.69, 10.15,), egyben: true)

#nagycim("Szerződések, törvények, ítéletek", [1778 és 1871 között az Egyesült Államok közel négyszáz szerződést kötött őslakos nemzetekkel. Ezek ma is a szövetségi jog részei.], jel: "C", ide: "fug-C")
#kep("/02_ILLUSZTRACIOK/szerzodes.svg", 126.0mm, "C.1", [Tizenegy fordulópont. Fent a szerződések, lent a törvények és ítéletek.])

#tabla([A legfontosabb jogforrások], ([Év], [Megnevezés], [Mit mond ki],), (([1763], [Királyi kiáltvány], [Az Appalache-hegységtől nyugatra csak a korona vehet földet az indiánoktól.],), ([1778], [Fort Pitt-i szerződés], [Az első, a lenapékkal, szövetségesként.],), ([1823], [Johnson kontra M’Intosh], [A felfedezés joga: a nemzetek használhatják a földet, de csak az államnak adhatják el.],), ([1830], [Kitelepítési törvény], [Földcsere a Mississippitől nyugatra, papíron önkéntes.],), ([1831], [Cherokee Nation kontra Georgia], [A nemzetek belföldi, függő nemzetek.],), ([1832], [Worcester kontra Georgia], [A tagállam törvénye nem érvényes az indián földön.],), ([1851], [Első Fort Laramie-i szerződés], [A síksági népek területeinek elismerése.],), ([1868], [Második Fort Laramie-i szerződés], [A Fekete-hegyek a sziú nemzeté.],), ([1871], [Kiegészítő cikkely], [A kongresszus nem köt több szerződést, a régiek érvényben maradnak.],), ([1876], [Indiántörvény, Kanada], [Az állam dönti el, ki az indián; módosítva ma is hatályos.],), ([1887], [Dawes-törvény], [A közös föld felosztása családi parcellákra.],), ([1924], [Állampolgársági törvény], [Minden indián amerikai állampolgár.],), ([1934], [Indián újjászervezési törvény], [Vége a felosztásnak, új törzsi kormányok.],), ([1953], [108\. számú határozat], [A megszüntetés politikája.],), ([1975], [Önrendelkezési törvény], [A nemzetek átvehetik a saját iskoláikat és kórházaikat.],), ([1978], [Gyermekvédelmi törvény], [Az őslakos gyermek elsősorban a családjánál, nemzeténél marad.],), ([1978], [Vallásszabadsági határozat], [A hagyományos szertartások védelme.],), ([1980], [Egyesült Államok kontra sziú nemzet], [A Fekete-hegyek elvétele jogtalan volt.],), ([1982], [Kanadai alkotmány 35. cikkelye], [A meglévő őslakos és szerződéses jogok elismerése.],), ([1990], [NAGPRA], [A maradványok és szent tárgyak visszaadása.],), ([2016], [Kanada teljesen elfogadja az ENSZ nyilatkozatát], [Az őslakos népek jogairól.],), ([2020], [McGirt kontra Oklahoma], [A creek rezervátum soha nem szűnt meg.],), ([2023], [Haaland kontra Brackeen], [A gyermekvédelmi törvény alkotmányos.],),), (3.20, 15.99, 24.71,))

#nagycim("Személyek", [Akikkel a könyvben találkoztál. A saját név áll elöl, ha ismert.], jel: "D", ide: "fug-D")
#tabla([Vezetők, tudósok, művészek], ([Név], [Nép], [Élt], [Amiről emlékezünk rá],), (([Jigonhsasee], [haudenosaunee], [hagyomány], [az első, aki elfogadta a békét],), ([Hiawatha], [onondaga vagy mohawk], [hagyomány], [a szövetség szószólója],), ([Wahunsenacawh (Powhatan)], [powhatan], [kb. 1547–1618], [Tsenacommacah főnöke],), ([Matoaka (Pocahontas)], [powhatan], [kb. 1596–1617], [túsz, követ, Londonban járt],), ([Tisquantum], [patuxet], [?-1622], [tolmács Plymouthban],), ([Metacomet], [wampanoag], [kb. 1638–1676], [az új-angliai háború vezetője],), ([Po’pay], [tewa], [kb. 1630–1692 előtt], [az 1680-⁠as felkelés szervezője],), ([Pontiac], [odawa], [kb. 1714–1769], [az 1763-⁠as háború vezetője],), ([Thayendanegea (Joseph Brant)], [mohawk], [1743–1807], [hadvezér és diplomata],), ([Mihsihkinaahkwa], [miami], [kb. 1747–1812], [az 1791-⁠es győzelem vezére],), ([Tecumseh], [shawnee], [kb. 1768–1813], [a nagy szövetség terve],), ([Sequoyah], [cherokee], [kb. 1770–1843], [a szótagírás alkotója],), ([Sacagawea], [shoshone], [kb. 1788–1812], [tolmács, úttörő],), ([John Ross], [cherokee], [1790–1866], [főnök a kitelepítés idején],), ([Osceola], [seminole], [1804–1838], [a mocsári háború vezetője],), ([Maȟpíya Lúta (Vörös Felhő)], [oglala lakota], [1822–1909], [megnyerte a Bozeman-háborút],), ([Manuelito], [diné], [kb. 1818–1893], [kialkudta a hazatérést],), ([Goyaałé (Geronimo)], [chiricahua apacs], [1829–1909], [az utolsó fegyveres vezető],), ([Tȟatȟáŋka Íyotake (Ülő Bika)], [hunkpapa lakota], [kb. 1831–1890], [szent ember, vezető],), ([Tȟašúŋke Witkó (Őrült Ló)], [oglala lakota], [kb. 1840–1877], [hadvezér],), ([Hinmatóowyalahtq̓it (József)], [nez perce], [1840–1904], [az 1877-⁠es menekülés szószólója],), ([Quanah Parker], [comanche], [kb. 1845–1911], [az utolsó szabad csoport vezetője],), ([We’wha], [zuni], [1849–1896], [szövő, fazekas, követ],), ([Wovoka], [pajút], [kb. 1856–1932], [a szellemtánc prófétája],), ([Ohiyesa (Charles Eastman)], [dakota], [1858–1939], [orvos, író],), ([Nampeyo], [hopi-tewa], [kb. 1859–1942], [fazekas],), ([Black Elk], [oglala lakota], [1863–1950], [szent ember, hitoktató],), ([Susan La Flesche Picotte], [omaha], [1865–1915], [orvos],), ([Luther Standing Bear], [oglala lakota], [1868–1939], [író, színész],), ([Maria Martinez], [San Ildefonso], [1887–1980], [fazekas],), ([Jim Thorpe], [sauk és fox], [1887–1953], [olimpiai bajnok],), ([Ella Deloria], [yankton dakota], [1889–1971], [nyelvész],), ([Vine Deloria Jr.], [Standing Rock], [1933–2005], [jogász, író],), ([Ada Deer], [menominee], [1935–2023], [nemzete visszaállítója],), ([Wilma Mankiller], [cherokee], [1945–2010], [az első női főnök a cherokee nemzet élén],), ([Deb Haaland], [Laguna Pueblo], [1960-], [belügyminiszter 2021 és 2025 között],),), (11.01, 8.64, 8.33, 14.24,))

#nagycim("Helyek", [Hol járhat ma a látogató. A közösségek földjén a helyi szabály az irányadó: fényképezni csak engedéllyel, szertartáson soha.], jel: "E", ide: "fug-E")
#tabla([Lelőhelyek és emlékhelyek], ([Hely], [Állam], [Mit látni], [Fejezet],), (([White Sands], [Új-Mexikó], [gipszdűnék, a lábnyomok másolata], [3],), ([Poverty Point], [Louisiana], [félköríves gátak, nagy halom], [5],), ([Hopewell-földművek], [Ohio], [geometriai sáncok], [5],), ([Kígyóhalom], [Ohio], [négyszáz méteres kígyó], [5],), ([Cahokia], [Illinois], [Szerzetesek halma, napóra], [5],), ([Etowah], [Georgia], [templomhalmok], [5],), ([Chaco], [Új-Mexikó], [Pueblo Bonito, nagy házak], [6],), ([Mesa Verde], [Colorado], [sziklalakások], [6],), ([Casa Grande], [Arizona], [hohokam nagy ház, csatornák], [6],), ([Taos Pueblo], [Új-Mexikó], [lakott vályogváros], [6],), ([Ácoma], [Új-Mexikó], [falu a sziklatömbön], [2],), ([Canyon de Chelly], [Arizona], [navahó kanyon, romok], [11],), ([Újságszikla], [Utah], [sziklavésetek], [17],), ([Head-Smashed-In], [Alberta], [bölényzuhatag és múzeum], [19],), ([Bighorn-kőkerék], [Wyoming], [magashegyi kőkör], [16],), ([Pipestone], [Minnesota], [pipakőbánya], [16],), ([Fekete-hegyek], [Dél-Dakota], [szent hegyvidék], [9],), ([Little Bighorn], [Montana], [csatatér, indián emlékmű], [11],), ([Wounded Knee], [Dél-Dakota], [tömegsír], [11],), ([New Echota], [Georgia], [a cherokee nemzet egykori fővárosa], [10],), ([Ozette, Neah Bay], [Washington], [makah múzeum], [19],), ([Haida Gwaii], [Brit Columbia], [oszlopok az eredeti helyükön], [17],), ([Carlisle], [Pennsylvania], [az iskola emlékhelye], [12],), ([Alcatraz], [Kalifornia], [az 1969-⁠es feliratok], [13],),), (8.01, 6.34, 12.67, 4.06,))

#nagycim("Szószedet", [Szavak, amelyekkel a könyvben találkoztál.], jel: "F", ide: "fug-F")
#tabla([Magyarázat], ([Szó], [Jelentése],), (([algonkin], [nyelvcsalád az Atlanti-óceántól a Sziklás-hegységig],), ([Beringia], [a jégkorszakban szárazföld Szibéria és Alaszka között],), ([coup], [a síkságon az ellenség megérintése, a legnagyobb bátorság jele],), ([csanki], [korongos ügyességi játék a Mississippi völgyében],), ([főkönyvi rajz], [számadáskönyvbe készült síksági rajz],), ([hogán], [navahó ház],), ([hosszúház], [irokéz nagycsaládi kéregház],), ([kacsina], [a hopik szellemlénye, illetve az azt megjelenítő táncos vagy bábu],), ([kiva], [pueblo szertartási és közösségi terem],), ([mokaszin], [puha bőrcipő, algonkin szó],), ([nemzetség], [egy őstől számolt rokoni csoport, állatnévvel vagy más névvel],), ([nemzetséganya], [a haudenosaunee nemzetség legidősebb asszonya, ő jelöli a főnököt],), ([pemmikán], [szárított húsból, zsírból, bogyóból készült útravaló],), ([piki], [hopi papírvékony kukoricalepény],), ([potlecs], [ajándékosztó ünnep és jogi tanúságtétel az északnyugati parton],), ([powwow], [mai táncos összejövetel],), ([pueblo], [falu spanyolul; a Délnyugat falvai és népeik],), ([rezervátum], [szerződésben megtartott vagy kijelölt földterület],), ([szacsem], [az algonkin és irokéz népek főnöke],), ([szipapu], [kis nyílás a kiva padlóján, a feljövetel helye],), ([szótagírás], [írás, amelyben egy jel egy szótag],), ([téli számlálás], [évenként egy képpel vezetett történelem],), ([tipi], [síksági kúpos sátor, lakota szó],), ([tomahawk], [algonkin eredetű szó, eredetileg faragott bunkó],), ([travois], [állat által húzott rúdszán],), ([wampum], [kagylógyöngy, szerződések és üzenetek hordozója],), ([wigwam], [kéreggel fedett kupolaház, algonkin szó],),), (6.69, 20.20,))

#nagycim("Kiejtés", [Közelítés a magyar olvasónak. A nyelvek hangjainak egy részére nincs magyar betű.], jel: "G", ide: "fug-G")
#tabla([Betűk és jelek], ([Jel], [Hol fordul elő], [Hogyan ejtsd],), (([ʼ vagy ’], [sok nyelvben], [rövid megakadás a torokban, mint a #emph[neem] közepén],), ([ȟ], [lakota], [erős, torokban képzett h],), ([ŋ, ą, į], [lakota, navahó], [orrhangú magánhangzó],), ([ł], [navahó], [zöngétlen, sziszegő l],), ([č, š, ž], [lakota], [cs, s, zs],), ([q, q̓], [nez perce, északnyugat], [a k-nál hátrébb képzett hang],), ([ʌ], [oneida], [orrhangú ő-féle],), ([:], [mohawk, seneca], [hosszú magánhangzó],), ([aa, ii, oo], [navahó, ojibwe], [hosszú magánhangzó],),), (5.25, 9.26, 16.48,), egyben: true)

#tabla([Néhány név], ([Írva], [Közelítő kiejtés], [Jelentése],), (([Haudenosaunee], [hodinosóni], [a hosszúház népe],), ([Diné], [diné], [a nép],), ([Lakȟóta], [lakhóta], [szövetségesek],), ([Anishinaabe], [anisinábe], [eredeti emberek],), ([Tsitsistas], [cicisztasz], [a nép],), ([Tȟatȟáŋka Íyotake], [tatanka íjotake], [Ülő Bika],), ([Pahá Sápa], [pahá szápa], [Fekete-hegyek],), ([Mní wičhóni], [mni vicsóni], [a víz élet],), ([manoomin], [manómin], [vadrizs],), ([hózhǫ́], [hózsó], [szépség, rend],), ([tókša akhé], [tóksa aké], [nemsokára megint],),), (7.69, 7.36, 7.36,), egyben: true)

#nagycim("Hogyan kérdezz", [Ha a könyv után tovább olvasnál vagy utaznál, ez a rövid lista segít.], jel: "H", ide: "fug-H")
#strong[Keresd a nemzet nevét.] Ha egy könyv, film vagy boltos azt mondja, „indián”, kérdezz rá, melyik. Ha nem tudja, a többi állításában is lehet hiba.

#strong[Nézd meg, ki beszél.] A legtöbb nemzetnek van saját honlapja, múzeuma, rádiója, sokszor könyvkiadója is. Az első forrás legyen az övék.

#strong[Kérdezd meg a dátumot.] Az 1870-⁠es évek szokása nem a mai szokás, és nem is az 1500-⁠as évekbeli.

#strong[Vásárolj névvel.] Az Egyesült Államokban törvény tiltja, hogy indián kézművesként áruljanak olyasmit, amit nem az készített. A jó kereskedő megmondja a mester nevét és népét.

#strong[Szertartáson vendég vagy.] Ha meghívnak, kérdezd meg, mit viselj, hol ülj, mikor állj fel. Ne vigyél el semmit, és ne vegyél fel semmit telefonnal.

#strong[Vidd vissza, ami nem a tiéd.] Ha a padláson régi, amerikai eredetű tárgyat találsz, írj a nemzetének. Több magyar család tudna mesélni hazahozott emlékről, amelynek a gazdája még él.

#nagycim("Tételek jegyzéke", [A fejezetek végén álló tételek fokozat szerint. Egy tétel addig él, amíg jól igazolt új adat fel nem váltja.], jel: "I", ide: "fug-I")
#block(above: 7mm, below: 3mm, sticky: true, fill: zold, inset: (x: 2.4mm, y: 1.4mm), radius: 1mm, text(font: sans, fill: white, weight: 700, size: 11pt)[Biztos])
#regi([1.1], [Az indián gyűjtőnév, több száz külön nemzet tartozik alá. 2026 elején az Egyesült Államok 575 őslakos nemzetet ismert el.])
#regi([1.2], [A 2020-⁠as népszámláláson 9,7 millióan jelölték magukat részben vagy egészben őslakosnak.])
#regi([1.3], [A nemzethez tartozás jogi viszony, nem génteszt eredménye.])
#regi([2.1], [Észak-Amerikában a legkülönbözőbb életmódok éltek egymás mellett, a városlakó földművestől a tengeri vadászig.])
#regi([2.2], [A kulturális területek múzeumi segédfogalmak, nem határok.])
#regi([2.3], [Kaliforniában beszéltek a legtöbb nyelven.])
#regi([3.1], [Emberek éltek Észak-Amerikában a clovisi kultúra előtt.])
#regi([3.2], [A mai őslakos népek a jégkorszaki első telepesek leszármazottai, őseik Északkelet-Ázsiából jöttek.])
#regi([3.3], [A clovisi gyermek és a kennewicki ember genetikailag a mai őslakosok rokona.])
#regi([4.1], [A kukorica Mexikóból jutott északra, és a Délnyugaton mintegy négyezer éve termesztik.])
#regi([4.2], [Kelet-Észak-Amerika önállóan is háziasított növényeket, köztük a napraforgót.])
#regi([4.3], [A tájat szándékos égetéssel alakították.])
#regi([5.1], [Észak-Amerikában több mint ötezer éve épültek nagy földművek, eleinte földművelés nélkül élő közösségek kezén.])
#regi([5.2], [Cahokia a mai Egyesült Államok területének legnagyobb városa volt az európaiak előtt.])
#regi([5.3], [A halmokat a mai őslakos népek ősei emelték.])
#regi([6.1], [Chaco nagy házait 850 és 1150 között a mai pueblo népek ősei építették.])
#regi([6.2], [A kanyonba kakaó és élő arák érkeztek Mexikó távoli vidékeiről.])
#regi([6.3], [Mesa Verde vidéke a 13. század végén kiürült, lakói délre és keletre költöztek.])
#regi([7.1], [A haudenosaunee szövetség ma is működő politikai közösség, jóval régebbi az Egyesült Államoknál.])
#regi([7.2], [A főnököket a nemzetséganyák jelölik és hívják vissza.])
#regi([7.3], [A tanács egyhangúan dönt.])
#regi([8.1], [A járványok Észak-Amerika őslakosságának nagy részét elpusztították.])
#regi([8.2], [Az 1680-⁠as pueblo felkelés kiűzte a spanyolokat Új-Mexikóból, tizenkét évre.])
#regi([8.3], [A vikingek 1021-⁠ben jártak Új-Fundlandon.])
#regi([8.4], [Pocahontast az angolok 1613-⁠ban túszként fogták el.])
#regi([9.1], [A lovak spanyol eredetűek, és északon már a 17. század első felében őslakos közösségek tartották őket.])
#regi([9.2], [Az 1837-⁠es himlőjárvány a mandanok több mint kilenctizedét megölte.])
#regi([9.3], [A comanche-ok a 18. század végére a déli síkság vezető hatalmává váltak.])
#regi([10.1], [Az 1830-⁠as törvény alapján a szövetségi kormány tízezreket telepített ki erőszakkal a Mississippitől nyugatra.])
#regi([10.2], [A legfelsőbb bíróság 1832-⁠ben elismerte a cherokee nemzet önállóságát, a végrehajtás elmaradt.])
#regi([10.3], [Sequoyah önállóan alkotta meg a cherokee szótagírást.])
#regi([11.1], [A síksági népek leverésében a bölény kiirtása döntő volt.])
#regi([11.2], [Az 1868-⁠as Fort Laramie-i szerződés a Fekete-hegyeket a sziú nemzetnek ismerte el, és az Egyesült Államok ezt megszegte.])
#regi([11.3], [Sand Creeknél és Wounded Kneenél a hadsereg döntően védteleneket ölt meg.])
#regi([12.1], [Az amerikai és kanadai bentlakásos iskolák célja a nyelvek és kultúrák megszüntetése volt.])
#regi([12.2], [Az amerikai jelentés 417 iskolát és legalább 973 gyermekhalált azonosított. 1887 és 1934 között az őslakos földek kétharmada idegen kézre került.])
#regi([12.3], [A szertartásokat évtizedekig törvény tiltotta.])
#regi([13.1], [A népesség az 1900-⁠as mélypont óta folyamatosan nő.])
#regi([13.2], [A legfelsőbb bíróság 1980-⁠ban jogtalannak mondta a Fekete-hegyek elvételét, a sziú nemzetek a pénzt nem fogadták el.])
#regi([13.3], [A Klamath négy gátját 2024-⁠re lebontották, és a lazac visszatért.])
#regi([14.1], [Mexikótól északra nagyjából háromszáz nyelvet beszéltek, több tucat családban.])
#regi([14.2], [A navahó a legtöbb beszélőjű köztük az Egyesült Államokban.])
#regi([14.3], [A síksági jelnyelv teljes értékű közvetítő nyelv volt.])
#regi([15.1], [A teremtéstörténetek népenként különböznek, közös indián mitológia nincs.])
#regi([15.2], [A csínytevő alakja sok nép elbeszéléseiben központi.])
#regi([15.3], [A történetek egy részét csak télen szabad elmondani.])
#regi([16.1], [Az Egyesült Államok és Kanada évtizedekig tiltotta a szertartásokat, ezek titokban tovább éltek.])
#regi([16.2], [A potlecs jogi tanúságtétel is volt.])
#regi([16.3], [A Black Elk visszaemlékezéseit közlő könyv több híres mondata a lejegyző költőtől származik.])
#regi([17.1], [A téli számlálások pontosan keltezhetők az 1833-⁠as meteorhullás alapján.])
#regi([17.2], [A wampumövek szerződéseket rögzítettek.])
#regi([17.3], [A totemoszlop családi címer és jogi állítás, nem bálvány.])
#regi([18.1], [A tipi csak a síkság háza volt, és ott is sok nép földházban lakott az év nagy részében.])
#regi([18.2], [A tipi, a hosszúház és a hogán a nők tulajdona volt.])
#regi([18.3], [Az iglu csak egyes inuit csoportok téli szállása.])
#regi([19.1], [A Head-Smashed-In zuhatagot mintegy hatezer éven át használták.])
#regi([19.2], [A Celilo-zuhatag a kontinens egyik legrégebbi, folyamatosan használt halászóhelye volt, 1957-⁠ben elárasztották.])
#regi([19.3], [A sült kenyér a 19. századi fogság idején született.])
#regi([20.1], [A navahó szövés, a pueblo fazekasság és a nyugati parti faragás ma is élő mesterség.])
#regi([20.2], [Maria és Julian Martinez 1919 körül dolgozta ki a matt-fényes fekete kerámiát.])
#regi([20.3], [A salish gyapjas kutya önálló, ősi fajta volt.])
#regi([21.1], [Sok nép anyai ágon számolja a leszármazást, és a ház a nőké volt.])
#regi([21.2], [A lakrossz észak-amerikai indián eredetű.])
#regi([21.3], [A síksági tolldísz minden tolla igazolt tettet jelentett.])
#regi([21.4], [A skalpolás megvolt az európaiak előtt, a fejpénz tömegessé tette.])
#regi([22.1], [A 19. századi leírások és képek nélkülözhetetlenek, de szerkesztettek.])
#regi([22.2], [Curtis több felvételen eltüntette a kor tárgyait.])
#regi([22.3], [Kalifornia őslakosságának nagy része 1846 és 1873 között elpusztult, részben szervezett gyilkosságok miatt.])
#regi([22.4], [Az emberi maradványok visszaadását 1990 óta törvény írja elő.])
#regi([23.1], [A magyar indiánkép fő forrásai Cooper és Karl May regényei, mindkettő erősen kitalált.])
#regi([23.2], [Xántus János gyűjtései valódiak, útleírásának egy része átvétel.])
#regi([23.3], [Baktay Ervin a harmincas évek elejétől, Cseh Tamás 1961-⁠től szervezett indiántábort. 1963-⁠ban Borvendég Deszkáss Sándort és négy társát egy „Indiánok” fedőnevű ügyben elítélték.])
#regi([25.1], [Az őslakos nemzetek száma, népessége és jogi súlya a 20. század eleje óta nő.])
#regi([25.2], [A földek visszaadása elkezdődött, egyelőre kis területeken.])
#block(above: 7mm, below: 3mm, sticky: true, fill: okker, inset: (x: 2.4mm, y: 1.4mm), radius: 1mm, text(font: sans, fill: white, weight: 700, size: 11pt)[Valószínű])
#regi([1.4], [A 2010 és 2020 közötti ugrásszerű növekedés főként az önbesorolás és a kérdőív változásából fakad.])
#regi([2.4], [A navahók és az apacsok ősei a 15. század körül értek a Délnyugatra.])
#regi([2.5], [Az északnyugati parton a lazac és a raktározás tette lehetővé a rangsorolt társadalmat.])
#regi([3.4], [A White Sands lábnyomai 21–23 ezer évesek.])
#regi([3.5], [Az első csoportok legalább részben a csendes-óceáni part mentén haladtak dél felé.])
#regi([4.4], [A kukorica, bab és tök hármasa az északkeleti erdőkben csak 1300 körül állt össze.])
#regi([4.5], [A közös vetés tápértéke hektáronként nagyobb, mint a külön vetésé.])
#regi([5.4], [Cahokia lakossága a csúcson tíz-húsz ezer fő volt.])
#regi([5.5], [A hanyatlásban árvíz, aszály és belső feszültség is szerepet játszott.])
#regi([5.6], [Poverty Point nagy halma néhány hónap alatt készült el.])
#regi([6.4], [Chaco vezető rétegében anyai ágon öröklődött a rang.])
#regi([6.5], [A kivándorlásban aszály, háborúskodás és vallási változás együtt hatott.])
#regi([7.4], [A szövetség legkésőbb a tizenhatodik századra összeállt.])
#regi([7.5], [A tizenhetedik századi háborúkat a prémkereskedelem és a járványok okozta emberveszteség együtt hajtotta.])
#regi([8.5], [A járványok pusztítását a háború, a rabszolgavadászat és az éhezés sokszorozta meg.])
#regi([8.6], [A mai Egyesült Államok és Kanada népessége 1492-⁠ben több millió volt.])
#regi([9.4], [A lovas bölényvadászat a 19. század közepén a világ egyik legjobban táplált népességét tartotta el.])
#regi([9.5], [A lakoták a 18. században költöztek a Missouritól nyugatra.])
#regi([10.4], [A cherokee kitelepítésben mintegy négyezren haltak meg.])
#regi([10.5], [Az 1830-⁠as években és utána összesen nyolcvan-százezer embert mozdítottak el.])
#regi([11.4], [József főnök megadási beszéde szerkesztett szöveg.])
#regi([11.5], [Wounded Kneenél 250–300 lakota halt meg.])
#regi([12.4], [A halálesetek valódi száma többszöröse az igazoltnak.])
#regi([12.5], [Az osage gyilkosságok áldozatai jóval többen voltak a hivatalosan elismert két tucatnál.])
#regi([13.4], [Az 1969 és 1973 közötti foglalások hozzájárultak az 1975 utáni önrendelkezési törvényekhez.])
#regi([14.4], [A nyelvek zömét egy-két nemzedéken belül elveszítjük, ha nem születnek új anyanyelvi beszélők.])
#regi([15.4], [A klamath elbeszélés a Mazama kitörésének emlékét őrzi, több mint hét évezreden át.])
#regi([16.4], [A közismert hopi világvége-jóslatok mai alakja a huszadik század közepén született.])
#regi([16.5], [A peyote-vallás gyors terjedésében szerepe volt a rezervátumi élet válságának.])
#regi([17.4], [A Kétsoros wampum elve a 17. századi holland kapcsolatokból ered, az 1613-⁠as okirat viszont hamis.])
#regi([17.5], [A főkönyvi rajzok többségét férfi harcosok készítették.])
#regi([18.4], [A deszkaházak mérete a rangot is mutatta.])
#regi([18.5], [A hogán keleti ajtaja és belső rendje a teremtéstörténethez igazodik.])
#regi([19.4], [Az első lazac szertartása a halállomány fennmaradását is szolgálta.])
#regi([19.5], [Ozette-et földrengés okozta sárlavina temethette be.])
#regi([20.4], [A navahók a pueblo szövőktől tanultak, a 17. században vagy valamivel korábban.])
#regi([21.5], [A csörgőruhatánc az 1918-⁠as influenzajárvány idején terjedt el az ojibwéknél.])
#regi([22.5], [A közösségekkel közösen végzett kutatás pontosabb eredményt ad, mert a szóbeli hagyomány jó kérdéseket tesz fel.])
#regi([23.4], [A táborok vonzerejét a két korszak politikai légköre is növelte.])
#regi([25.3], [A következő két évtized a legtöbb nyelv sorsát eldönti.])
#block(above: 7mm, below: 3mm, sticky: true, fill: voros, inset: (x: 2.4mm, y: 1.4mm), radius: 1mm, text(font: sans, fill: white, weight: 700, size: 11pt)[Nyitott])
#regi([1.5], [Hogyan szabják meg a nemzetek a polgárságot, ha a vérségi hányad szabálya néhány nemzedék alatt kiüríti a névjegyzéket?])
#regi([2.6], [Pontosan mikor és milyen úton jutottak a dene nyelvű csoportok a Délnyugatra?])
#regi([3.6], [Mikor lépett az első ember Amerika földjére?])
#regi([3.7], [Mennyi ideig éltek Beringiában?])
#regi([3.8], [Miért ilyen ritka a 16 ezer évnél idősebb lelőhely?])
#regi([4.6], [Mekkora területet formált az emberi tűz Kelet-Észak-Amerikában? Ezen ökológusok és régészek máig vitatkoznak.])
#regi([5.7], [Milyen nyelven beszéltek Cahokiában?])
#regi([5.8], [Mire szolgáltak Poverty Point gátjai?])
#regi([5.9], [Mikor épült a Kígyóhalom?])
#regi([6.6], [Hányan laktak állandóan Chacóban: néhány százan vagy több ezren?])
#regi([6.7], [Milyen hatalom tartotta össze a vidéket?])
#regi([7.6], [Az 1142-⁠es napfogyatkozás valóban a csatlakozás napja volt?])
#regi([7.7], [Mekkora hatást tett a szövetség példája az amerikai alapítókra?])
#regi([8.7], [Mekkora volt pontosan a népesség 1492-⁠ben? A becslések kétmilliótól tizennyolcmillióig terjednek.])
#regi([9.6], [Fenntartható lett volna-e a lovas életmód a hódítás nélkül? A bölények fogyása egyes vidékeken már a nagy irtás előtt elkezdődött.])
#regi([10.6], [Meghiúsulhatott volna a kitelepítés, ha a képviselőházi szavazás öt vokssal másként alakul?])
#regi([11.6], [Ki lőtt először Wounded Kneenél?])
#regi([11.7], [Volt-e a bölények irtásának hivatalos, írott parancsa? Ilyet nem találtak, a támogató nyilatkozat viszont sok.])
#regi([12.6], [Hány gyermek halt meg összesen?])
#regi([12.7], [Hány sír vár még azonosításra?])
#regi([13.5], [Visszakerülhet-e a Fekete-hegyek egy része a sziú nemzetekhez?])
#regi([13.6], [Meddig terjed a rezervátum joga Oklahomában? Ezen ma is pereskednek.])
#regi([14.5], [Van-e közös őse az amerikai nyelvcsaládoknak? A javasolt nagy egységeket a legtöbb nyelvész nem fogadja el.])
#regi([14.6], [Rokon-e a dene család a szibériai kettel?])
#regi([15.5], [Meddig őrizhet meg a szóbeli hagyomány egy valódi eseményt?])
#regi([15.6], [Hogyan választható szét benne az emlék és a jelentés?])
#regi([16.6], [Mennyire idősek a mai szertartások?])
#regi([16.7], [A Bighorn kőkerekét ki építette, és valóban a csillagokhoz igazították-e?])
#regi([17.6], [Mit jelentenek a legrégebbi sziklavésetek?])
#regi([17.7], [Hány wampumöv lappang még magángyűjteményben?])
#regi([18.6], [Mióta van tipi a síkságon? Kőkarikák több ezer évesek is akadnak, de nem mindegyik sátor nyoma.])
#regi([19.6], [Mennyire volt takarékos a bölényhajtás? Egyes lelőhelyeken minden csontot feltörtek, másokon az állatok nagy részét otthagyták.])
#regi([20.5], [Kik és hol készítették a gyűjteményekben névtelenül őrzött tárgyakat? Sok múzeumi cédulán csak a törzs neve áll, a mesteré nem.])
#regi([21.6], [Mekkora volt a várható élettartam az európaiak előtt? A csontleletek vidékenként nagyon eltérő képet adnak.])
#regi([22.6], [Mennyi tudás veszett el azzal, hogy a nőket nem kérdezték?])
#regi([23.5], [Xántus Jánosról mintázta-e Karl May Old Shatterhand alakját? Többen állították, bizonyíték nincs rá.])
#regi([23.6], [Mennyi őslakos eredetű tárgy van magyar magángyűjteményben, és honnan került oda?])
#regi([25.4], [Mikor érkeztek?])
#regi([25.5], [Hányan voltak?])
#regi([25.6], [Milyen nyelven beszélt Cahokia?])
#regi([25.7], [Mi alszik még a Csendes-óceán partja előtt, a víz alatt?])
#nagycim("Források", [A szövegben álló számok ide mutatnak. A sorrend betűrendes.], jel: "J", ide: "fug-J")
#regi([1], [Adams, David Wallace: #emph[Education for Extinction. American Indians and the Boarding School Experience, 1875–1928.] University Press of Kansas, Lawrence, 1995.])
#regi([2], [Ames, Kenneth M. – Maschner, Herbert D. G.: #emph[Peoples of the Northwest Coast. Their Archaeology and Prehistory.] Thames & Hudson, London, 1999.])
#regi([3], [Associated Press: Hegseth Says Wounded Knee Soldiers Will Keep Their Medals of Honor. 2025. szeptember 26.])
#regi([4], [Az Egyesült Államok elnökének beszéde, Gila River Indian Community, Arizona, 2024. október 25. Compilation of Presidential Documents, DCPD-202400946. govinfo.gov.])
#regi([5], [Be kell-e tiltani Winnetout? #emph[Index], 2022. augusztus 28. index.hu.])
#regi([6], [Bennett, Matthew R. et al.: Evidence of Humans in North America during the Last Glacial Maximum. #emph[Science] 373\/6562, 2021, 1528–1531.])
#regi([7], [Blackhawk, Ned: #emph[The Rediscovery of America. Native Peoples and the Unmaking of U.S. History.] Yale University Press, New Haven, 2023.])
#regi([8], [Bocinsky, R. Kyle et al.: Exploration and Exploitation in the Macrohistory of the Pre-Hispanic Pueblo Southwest. #emph[Science Advances] 2\/4, 2016, e1501532.])
#regi([9], [California Department of Fish and Wildlife: Salmon Everywhere One Year After Klamath Dam Removal. 2025. wildlife.ca.gov.])
#regi([10], [Calloway, Colin G.: #emph[The Indian World of George Washington.] Oxford University Press, New York, 2018.])
#regi([11], [Carlisle Indian School Digital Resource Center, Dickinson College: az iskola és a temető története. carlisleindian.dickinson.edu.])
#regi([12], [Child, Brenda J.: #emph[Boarding School Seasons. American Indian Families, 1900–1940.] University of Nebraska Press, Lincoln, 1998.])
#regi([13], [Congressional Research Service: The Federal Recognition of Tribes. Frequently Asked Questions. R48888, Washington, 2026. március 30.])
#regi([14], [Crown, Patricia L. – Hurst, W. Jeffrey: Evidence of Cacao Use in the Prehispanic American Southwest. #emph[Proceedings of the National Academy of Sciences] 106\/7, 2009, 2110–2113.])
#regi([15], [Daily News Hungary: a dunai indiánok története. dailynewshungary.com.])
#regi([16], [Deloria, Philip J.: #emph[Playing Indian.] Yale University Press, New Haven, 1998.])
#regi([17], [Deloria, Vine Jr.: #emph[Custer Died for Your Sins. An Indian Manifesto.] Macmillan, New York, 1969.])
#regi([18], [Eastman, Charles A. (Ohiyesa): #emph[Indian Boyhood.] McClure, Phillips & Co., New York, 1902.])
#regi([19], [Farrell, Justin et al.: Effects of Land Dispossession and Forced Migration on Indigenous Peoples in North America. #emph[Science] 374\/6567, 2021, eabe4943.])
#regi([20], [Feir, Donn L. – Gillezeau, Rob – Jones, Maggie E. C.: The Slaughter of the Bison and Reversal of Fortunes on the Great Plains. #emph[Review of Economic Studies] 91\/3, 2024, 1634–1670.])
#regi([21], [Fejér Megyei Hírlap: Az indiánok közös pipázással emlékeznek alapító törzsfőnökükre, Cseh Tamásra. 2017. november. feol.hu.])
#regi([22], [Fenton, William N.: #emph[The Great Law and the Longhouse. A Political History of the Iroquois Confederacy.] University of Oklahoma Press, Norman, 1998.])
#regi([23], [Foundation for the Law of Time: History; Harmonic Convergence 2012; South, Stephanie: #emph[Time, Synchronicity and Calendar Change. The Visionary Life and Work of José Argüelles.] lawoftime.org.])
#regi([24], [Geertz, Armin W.: #emph[The Invention of Prophecy. Continuity and Meaning in Hopi Indian Religion.] University of California Press, Berkeley, 1994.])
#regi([25], [Greene, Candace S. – Thornton, Russell (szerk.): #emph[The Year the Stars Fell. Lakota Winter Counts at the Smithsonian.] Smithsonian Institution, Washington, 2007.])
#regi([26], [Gyarmati János: #emph[A gyűjtés rabszolgája.] Xántus János, a Smithsonian Intézet és az osztrák-magyar kelet-ázsiai expedíció gyűjtője. Néprajzi Múzeum, Budapest, 2020. Ismertetés: neprajz.hu.])
#regi([27], [Holliday, Vance T. et al.: Paleolake Geochronology Supports Last Glacial Maximum Age for Human Tracks at White Sands, New Mexico. #emph[Science Advances] 11\/25, 2025, eadv4951.])
#regi([28], [Hopp Ferenc Ázsiai Művészeti Múzeum: Baktay Ervin hagyatéka, a dunai indiántábor fényképei. hoppmuseum.hu.])
#regi([29], [Hämäläinen, Pekka: #emph[Lakota America. A New History of Indigenous Power.] Yale University Press, New Haven, 2019.])
#regi([30], [Hämäläinen, Pekka: #emph[The Comanche Empire.] Yale University Press, New Haven, 2008.])
#regi([31], [Hämäläinen, Pekka: The Rise and Fall of Plains Indian Horse Cultures. #emph[Journal of American History] 90\/3, 2003, 833–862.])
#regi([32], [Instituto Nacional de Antropología e Historia: #emph[Paquimé. Zona arqueológica.] Lugares INAH, Chihuahua. lugares.inah.gob.mx.])
#regi([33], [InterTribal Buffalo Council: éves állományjelentés a törzsi bölénycsordákról, 2025. Ismertetés: nativenewsonline.net.])
#regi([34], [Isenberg, Andrew C.: #emph[The Destruction of the Bison. An Environmental History, 1750–1920.] Cambridge University Press, Cambridge, 2000.])
#regi([35], [Jones, David S.: Virgin Soils Revisited. #emph[William and Mary Quarterly] 60\/4, 2003, 703–742.])
#regi([36], [Kennett, Douglas J. et al.: Archaeogenomic Evidence Reveals Prehistoric Matrilineal Dynasty. #emph[Nature Communications] 8, 2017, 14115.])
#regi([37], [Kessler, Nicholas V. et al.: Age and Origin of a Cahokian Wooden Monument at the Mitchell Site, Illinois, USA. #emph[PLOS One] 20\/10, 2025, e0333783.])
#regi([38], [Kuitems, Margot et al.: Evidence for European Presence in the Americas in AD 1021. #emph[Nature] 601, 2022, 388–391.])
#regi([39], [Liebmann, Matthew: #emph[Revolt. An Archaeological History of Pueblo Resistance and Revitalization in 17th Century New Mexico.] University of Arizona Press, Tucson, 2012.])
#regi([40], [Lin, Audrey T. et al.: The History of Coast Salish “Woolly Dogs” Revealed by Ancient Genomics and Indigenous Knowledge. #emph[Science] 382\/6676, 2023, 1303–1308.])
#regi([41], [Madley, Benjamin: #emph[An American Genocide. The United States and the California Indian Catastrophe, 1846–1873.] Yale University Press, New Haven, 2016.])
#regi([42], [Mann, Barbara A. – Fields, Jerry L.: A Sign in the Sky. Dating the League of the Haudenosaunee. #emph[American Indian Culture and Research Journal] 21\/2, 1997, 105–163.])
#regi([43], [May, Károly: #emph[Winnetou.] Fordította és az ifjúság számára átdolgozta Szinnai Tivadar. Magyar Elektronikus Könyvtár, mek.oszk.hu\/00400\/00445.])
#regi([44], [Mooney, James: #emph[The Ghost-Dance Religion and the Sioux Outbreak of 1890.] Bureau of American Ethnology, 14th Annual Report, Washington, 1896.])
#regi([45], [Moreno-Mayar, J. Víctor et al.: Terminal Pleistocene Alaskan Genome Reveals First Founding Population of Native Americans. #emph[Nature] 553, 2018, 203–207.])
#regi([46], [Mt. Pleasant, Jane: Food Yields and Nutrient Analyses of the Three Sisters. A Haudenosaunee Cropping System. #emph[Ethnobiology Letters] 7\/1, 2016.])
#regi([47], [National Centre for Truth and Reconciliation: National Student Memorial Register. Winnipeg, 2025. nctr.ca.])
#regi([48], [National Park Service: Indigenous Diplomacy. The Ute-Comanche Treaty of 1786; Kessell, John L.: #emph[Kiva, Cross, and Crown.] nps.gov.])
#regi([49], [Neihardt, John G.: #emph[Black Elk Speaks.] William Morrow, New York, 1932.])
#regi([50], [Niman, Michael I.: #emph[People of the Rainbow. A Nomadic Utopia.] University of Tennessee Press, Knoxville, 1997. A szivárványharcos-történet eredetéről.])
#regi([51], [Ortmann, Anthony L. – Kidder, Tristram R.: Building Mound A at Poverty Point, Louisiana. #emph[Geoarchaeology] 28\/1, 2013, 66–86.])
#regi([52], [Ostler, Jeffrey: #emph[Surviving Genocide. Native Nations and the United States from the American Revolution to Bleeding Kansas.] Yale University Press, New Haven, 2019.])
#regi([53], [Pauketat, Timothy R.: #emph[Cahokia. Ancient America’s Great City on the Mississippi.] Viking, New York, 2009.])
#regi([54], [Penny, H. Glenn: #emph[Kindred by Choice. Germans and American Indians since 1800.] University of North Carolina Press, Chapel Hill, 2013.])
#regi([55], [Pigati, Jeffrey S. et al.: Independent Age Estimates Resolve the Controversy of Ancient Human Footprints at White Sands. #emph[Science] 382\/6666, 2023, 73–75.])
#regi([56], [Raghavan, Maanasa et al.: Genomic Evidence for the Pleistocene and Recent Population History of Native Americans. #emph[Science] 349\/6250, 2015, aab3884.])
#regi([57], [Rasmussen, Morten et al.: The Ancestry and Affiliations of Kennewick Man. #emph[Nature] 523, 2015, 455–458.])
#regi([58], [Rasmussen, Morten et al.: The Genome of a Late Pleistocene Human from a Clovis Burial Site in Western Montana. #emph[Nature] 506, 2014, 225–229.])
#regi([59], [Reséndez, Andrés: #emph[The Other Slavery. The Uncovered Story of Indian Enslavement in America.] Houghton Mifflin Harcourt, Boston, 2016.])
#regi([60], [Saunders, Joe W. et al.: Watson Brake, a Middle Archaic Mound Complex in Northeast Louisiana. #emph[American Antiquity] 70\/4, 2005, 631–668.])
#regi([61], [Saunt, Claudio: #emph[Unworthy Republic. The Dispossession of Native Americans and the Road to Indian Territory.] W. W. Norton, New York, 2020.])
#regi([62], [Smithsonian Magazine: Thirty Years Ago, People Tried to Save the World by Meditating. 2017. smithsonianmag.com; valamint a Harmonic Convergence szócikk forrásai.])
#regi([63], [Statistics Canada: Indigenous Population Continues to Grow. 2021 Census. #emph[The Daily], Ottawa, 2022. szeptember 21.])
#regi([64], [Steckel, Richard H. – Prince, Joseph M.: Tallest in the World. Native Americans of the Great Plains in the Nineteenth Century. #emph[American Economic Review] 91\/1, 2001, 287–294.])
#regi([65], [Supreme Court of the United States: #emph[Haaland v. Brackeen], 599 U.S. 255, 2023; #emph[McGirt v. Oklahoma], 591 U.S. 894, 2020.])
#regi([66], [Supreme Court of the United States: #emph[United States v. Sioux Nation of Indians], 448 U.S. 371, 1980.])
#regi([67], [Taylor, William T. T. et al.: Early Dispersal of Domestic Horses into the Great Plains and Northern Rockies. #emph[Science] 379\/6639, 2023, 1316–1323.])
#regi([68], [Thornton, Russell: #emph[American Indian Holocaust and Survival. A Population History since 1492.] University of Oklahoma Press, Norman, 1987.])
#regi([69], [Torkos Matild: Itt éltek, itt élnek közöttünk a magyar indiánok. #emph[Index], 2021. augusztus 4. index.hu.])
#regi([70], [Treuer, David: #emph[The Heartbeat of Wounded Knee. Native America from 1890 to the Present.] Riverhead, New York, 2019.])
#regi([71], [Truth and Reconciliation Commission of Canada: #emph[Honouring the Truth, Reconciling for the Future.] Winnipeg, 2015.])
#regi([72], [U.S. Census Bureau: 2020 Census, Detailed Demographic and Housing Characteristics File A. Washington, 2023. census.gov.])
#regi([73], [U.S. Census Bureau: Native North American Languages, American Community Survey 2017–2021. Washington, 2025. census.gov.])
#regi([74], [U.S. Department of the Interior: Federal Indian Boarding School Initiative Investigative Report, Volume II. Washington, 2024. július. doi.gov.])
#regi([75], [Waters, Michael R. – Stafford, Thomas W.: Redefining the Age of Clovis. Implications for the Peopling of the Americas. #emph[Science] 315\/5815, 2007, 1122–1126.])
#regi([76], [Watson, Adam S. et al.: Early Procurement of Scarlet Macaws and the Emergence of Social Complexity in Chaco Canyon, NM. #emph[Proceedings of the National Academy of Sciences] 112\/27, 2015, 8238–8243.])
#regi([77], [White, A. J. et al.: Fecal Stanols Show Simultaneous Flooding and Seasonal Precipitation Change Correlate with Cahokia’s Population Decline. #emph[Proceedings of the National Academy of Sciences] 116\/12, 2019, 5461–5466.])
#regi([78], [White, Richard: #emph[The Middle Ground. Indians, Empires, and Republics in the Great Lakes Region, 1650–1815.] Cambridge University Press, Cambridge, 1991.])
== Amit még érdemes elolvasni
#block(above: 2.4mm, below: 0mm, par(hanging-indent: 8mm, justify: false, text(size: 9.6pt, [Baktay Ervin indián tárgyú írásai és hagyatéka, Hopp Ferenc Ázsiai Művészeti Múzeum, Budapest.])))
#block(above: 2.4mm, below: 0mm, par(hanging-indent: 8mm, justify: false, text(size: 9.6pt, [Kessell, John L.: #emph[Kiva, Cross, and Crown. The Pecos Indians and New Mexico, 1540–1840.] National Park Service, Washington, 1979.])))
#block(above: 2.4mm, below: 0mm, par(hanging-indent: 8mm, justify: false, text(size: 9.6pt, [Kimmerer, Robin Wall: #emph[Braiding Sweetgrass.] Milkweed, Minneapolis, 2013. Potawatomi botanikus könyve növényekről és hálából.])))
#block(above: 2.4mm, below: 0mm, par(hanging-indent: 8mm, justify: false, text(size: 9.6pt, [Mann, Charles C.: #emph[1491\. New Revelations of the Americas before Columbus.] Knopf, New York, 2005.])))
#block(above: 2.4mm, below: 0mm, par(hanging-indent: 8mm, justify: false, text(size: 9.6pt, [Momaday, N. Scott: #emph[House Made of Dawn.] Harper & Row, New York, 1968. A kiowa szerző regénye, Pulitzer-díj.])))
#block(above: 2.4mm, below: 0mm, par(hanging-indent: 8mm, justify: false, text(size: 9.6pt, [Richter, Daniel K.: #emph[Facing East from Indian Country.] Harvard University Press, Cambridge, 2001.])))
#block(above: 2.4mm, below: 0mm, par(hanging-indent: 8mm, justify: false, text(size: 9.6pt, [Erdrich, Louise: #emph[The Night Watchman.] Harper, New York, 2020. Regény a megszüntetés politikájáról, Pulitzer-díj.])))
#block(above: 2.4mm, below: 0mm, par(hanging-indent: 8mm, justify: false, text(size: 9.6pt, [#emph[Handbook of North American Indians.] Smithsonian Institution, Washington, 1978–2022.])))
#nagycim("Képjegyzék", [A fényképek a Wikimedia Commons gyűjteményéből valók. A számozott, itt nem szereplő képek a könyvhöz készült rajzok, térképek és rekonstrukciók.], jel: "K", ide: "fug-K")
#regi([1.1], [KlamathReseeding, Tommy Williams \/ NOAA, közkincs. #link("https://commons.wikimedia.org/wiki/File:KlamathReseeding.jpg")[#box[Commons-oldal]]])
#regi([2.2], [OjIBWE BIRCH BARK CANOE 1910 mINNESOTA, ismeretlen fényképész, közkincs. #link("https://commons.wikimedia.org/wiki/File:OjIBWE_BIRCH_BARK_CANOE_1910_mINNESOTA.jpg")[#box[Commons-oldal]]])
#regi([2.3], [Ojibwa village, Paul Kane, közkincs. #link("https://commons.wikimedia.org/wiki/File:Ojibwa_village.jpg")[#box[Commons-oldal]]])
#regi([2.4], [Badlands National Park, South Dakota, 04594u, Carol M. Highsmith, közkincs. #link("https://commons.wikimedia.org/wiki/File:Badlands_National_Park,_South_Dakota,_04594u.jpg")[#box[Commons-oldal]]])
#regi([2.5], [Acoma Pueblo Sky City 2, Scott Catron, CC BY-SA 2.0. #link("https://commons.wikimedia.org/wiki/File:Acoma_Pueblo_Sky_City_2.jpg")[#box[Commons-oldal]]])
#regi([2.6], [’Ksan Historical Village 2010, Owen, CC BY-SA 3.0. #link("https://commons.wikimedia.org/wiki/File:%27Ksan_Historical_Village_2010.jpg")[#box[Commons-oldal]]])
#regi([2.7], [Maktaaq 2 2002–08–10, Ansgar Walk, CC BY-SA 2.5. #link("https://commons.wikimedia.org/wiki/File:Maktaaq_2_2002-08-10.jpg")[#box[Commons-oldal]]])
#regi([3.1], [Footprints of Human Adolescent and Teen (b47488a1–0f52–4d94–9da3-b7b8fea91d0e), NPS, közkincs. #link("https://commons.wikimedia.org/wiki/File:Footprints_of_Human_Adolescent_and_Teen_(b47488a1-0f52-4d94-9da3-b7b8fea91d0e).JPG")[#box[Commons-oldal]]])
#regi([3.2], [Clovis spearpoints – Cleveland Museum of Natural History, Tim Evanson, CC BY-SA 2.0. #link("https://commons.wikimedia.org/wiki/File:Clovis_spearpoints_-_Cleveland_Museum_of_Natural_History.jpg")[#box[Commons-oldal]]])
#regi([4.2], [Corncobs, Asbestos, CC BY-SA 2.0. #link("https://commons.wikimedia.org/wiki/File:Corncobs.jpg")[#box[Commons-oldal]]])
#regi([4.3], [Processed wild rice at Wild Rice House in Finland, Minnesota (51432379817), Lorie Shaull, CC BY 2.0. #link("https://commons.wikimedia.org/wiki/File:Processed_wild_rice_at_Wild_Rice_House_in_Finland,_Minnesota_(51432379817).jpg")[#box[Commons-oldal]]])
#regi([5.2], [Mound B at Poverty Point IMG 7424, Billy Hathorn, CC BY-SA 3.0. #link("https://commons.wikimedia.org/wiki/File:Mound_B_at_Poverty_Point_IMG_7424.JPG")[#box[Commons-oldal]]])
#regi([5.3], [Serpent effigy, Hopewell culture, Turner Group, Mound 4, altar, Little Miami Valley, Ohio, 200 BC to 500 AD, mica – Native American collection – Peabody Museum, Harvard University – DSC06095, Daderot, közkincs. #link("https://commons.wikimedia.org/wiki/File:Serpent_effigy,_Hopewell_culture,_Turner_Group,_Mound_4,_altar,_Little_Miami_Valley,_Ohio,_200_BC_to_500_AD,_mica_-_Native_American_collection_-_Peabody_Museum,_Harvard_University_-_DSC06095.jpg")[#box[Commons-oldal]]])
#regi([5.4], [Serpent Mound, Peebles, Ohio 04, Stephanie A. Terry, CC BY-SA 4.0. #link("https://commons.wikimedia.org/wiki/File:Serpent_Mound,_Peebles,_Ohio_04.jpg")[#box[Commons-oldal]]])
#regi([5.7], [Monks Mound – Summer 2024, Skubasteve834, CC BY 4.0. #link("https://commons.wikimedia.org/wiki/File:Monks_Mound_-_Summer_2024.jpg")[#box[Commons-oldal]]])
#regi([6.1], [Pueblo Bonito Cliff View, James Q. Jacobs, CC BY-SA 3.0. #link("https://commons.wikimedia.org/wiki/File:Pueblo_Bonito_Cliff_View.jpg")[#box[Commons-oldal]]])
#regi([6.3], [Mesa Verde black-on-white mug, San Juan Anasazi, Whiskers Ruin, Utah, 1200–1300 AD, ceramic, paint – Natural History Museum of Utah – DSC07407, Daderot, CC0, közkincsnek ajánlva. #link("https://commons.wikimedia.org/wiki/File:Mesa_Verde_black-on-white_mug,_San_Juan_Anasazi,_Whiskers_Ruin,_Utah,_1200-1300_AD,_ceramic,_paint_-_Natural_History_Museum_of_Utah_-_DSC07407.JPG")[#box[Commons-oldal]]])
#regi([6.4], [Cliff Palace, Mesa Verde Park, Colorado, US (36), Bubba73, CC BY-SA 3.0. #link("https://commons.wikimedia.org/wiki/File:Cliff_Palace,_Mesa_Verde_Park,_Colorado,_US_(36).jpg")[#box[Commons-oldal]]])
#regi([6.6], [Taos Pueblo 2017–05–05, John Mackenzie Burke, CC BY-SA 4.0. #link("https://commons.wikimedia.org/wiki/File:Taos_Pueblo_2017-05-05.jpg")[#box[Commons-oldal]]])
#regi([6.7], [Bandelier Kiva, Ish ishwar, közkincs. #link("https://commons.wikimedia.org/wiki/File:Bandelier_Kiva.jpg")[#box[Commons-oldal]]])
#regi([6.8], [Casas Grandes Macaw Pens, DiSchamelrider, CC0, közkincsnek ajánlva. #link("https://commons.wikimedia.org/wiki/File:Casas_Grandes_Macaw_Pens.JPG")[#box[Commons-oldal]]])
#regi([7.1], [Hiawatha Wampum Belt (1909) (14779431751), Internet Archive Book Images, No restrictions. #link("https://commons.wikimedia.org/wiki/File:Hiawatha_Wampum_Belt_(1909)_(14779431751).jpg")[#box[Commons-oldal]]])
#regi([7.3], [2024 First Global Summit on Indigenous Peacebuilding – 54057315515, U.S. Institute of Peace, CC BY 2.0. #link("https://commons.wikimedia.org/wiki/File:2024_First_Global_Summit_on_Indigenous_Peacebuilding_-_54057315515.jpg")[#box[Commons-oldal]]])
#regi([7.6], [Joseph Brant 2, Gilbert Stuart, közkincs. #link("https://commons.wikimedia.org/wiki/File:Joseph_Brant_2.jpg")[#box[Commons-oldal]]])
#regi([8.2], [Pochahontas1616, ismeretlen festő Simon van de Passe metszete után, feltöltő: Jjazz76, CC BY-SA 4.0. #link("https://commons.wikimedia.org/wiki/File:Pochahontas1616.jpg")[#box[Commons-oldal]]])
#regi([9.2], [Comanche Feats of Horsemanship-George Catlin, George Catlin, közkincs. #link("https://commons.wikimedia.org/wiki/File:Comanche_Feats_of_Horsemanship-George_Catlin.jpg")[#box[Commons-oldal]]])
#regi([9.3], [Karl Bodmer – Horse Racing of the Sioux (Source), Karl Bodmer, CC0, közkincsnek ajánlva. #link("https://commons.wikimedia.org/wiki/File:Karl_Bodmer_-_Horse_Racing_of_the_Sioux_(Source).jpg")[#box[Commons-oldal]]])
#regi([9.4], [Ako, a Comanche warrior and horse -, ismeretlen fényképész, közkincs. #link("https://commons.wikimedia.org/wiki/File:Ako,_a_Comanche_warrior_and_horse_-.jpg")[#box[Commons-oldal]]])
#regi([9.5], [Black Elk Peak hike 03, Runner1928, CC BY-SA 4.0. #link("https://commons.wikimedia.org/wiki/File:Black_Elk_Peak_hike_03.jpg")[#box[Commons-oldal]]])
#regi([9.6], [The Interior of the Hut of a Mandan Chief by Karl Bodmer 1833 – 1834, Karl Bodmer, közkincs. #link("https://commons.wikimedia.org/wiki/File:The_Interior_of_the_Hut_of_a_Mandan_Chief_by_Karl_Bodmer_1833_-_1834.jpg")[#box[Commons-oldal]]])
#regi([10.1], [Tecumseh02 (cropped), Owen Staplesnek tulajdonítva, Benson J. Lossing metszete után, közkincs. #link("https://commons.wikimedia.org/wiki/File:Tecumseh02_(cropped).jpg")[#box[Commons-oldal]]])
#regi([10.2], [Henry Inman – Sequoyah – Google Art Project, Henry Inman, közkincs. #link("https://commons.wikimedia.org/wiki/File:Henry_Inman_-_Sequoyah_-_Google_Art_Project.jpg")[#box[Commons-oldal]]])
#regi([10.5], [Cherokee Monument, New Echota, July 2017, Thomson200, CC0, közkincsnek ajánlva. #link("https://commons.wikimedia.org/wiki/File:Cherokee_Monument,_New_Echota,_July_2017.jpg")[#box[Commons-oldal]]])
#regi([10.6], [George Catlin – Os-ce-o-lá, The Black Drink, a Warrior of Great Distinction – 1985.66.301 – Smithsonian American Art Museum, George Catlin, közkincs. #link("https://commons.wikimedia.org/wiki/File:George_Catlin_-_Os-ce-o-l%C3%A1,_The_Black_Drink,_a_Warrior_of_Great_Distinction_-_1985.66.301_-_Smithsonian_American_Art_Museum.jpg")[#box[Commons-oldal]]])
#regi([10.7], [Chief John Ross, Charles Bird King, közkincs. #link("https://commons.wikimedia.org/wiki/File:Chief_John_Ross.jpg")[#box[Commons-oldal]]])
#regi([11.2], [Red Cloud by John K Hillers circa 1880, John K. Hillers, közkincs. #link("https://commons.wikimedia.org/wiki/File:Red_Cloud_by_John_K_Hillers_circa_1880.jpg")[#box[Commons-oldal]]])
#regi([11.3], [Sitting Bull by D F Barry ca 1883 Dakota Territory, David F. Barry, közkincs. #link("https://commons.wikimedia.org/wiki/File:Sitting_Bull_by_D_F_Barry_ca_1883_Dakota_Territory.jpg")[#box[Commons-oldal]]])
#regi([11.4], [Maffet Ledger- Drawing MET DP318424, ismeretlen cheyenne rajzoló, Metropolitan Museum of Art, CC0, közkincsnek ajánlva. #link("https://commons.wikimedia.org/wiki/File:Maffet_Ledger-_Drawing_MET_DP318424.jpg")[#box[Commons-oldal]]])
#regi([11.6], [Bison skull pile edit, ismeretlen, helyreállította: Chick Bowen, közkincs. #link("https://commons.wikimedia.org/wiki/File:Bison_skull_pile_edit.jpg")[#box[Commons-oldal]]])
#regi([11.7], [Chief Joseph by Edward Sheriff Curtis, Edward S. Curtis, helyreállította: Adam Cuerden, közkincs. #link("https://commons.wikimedia.org/wiki/File:Chief_Joseph_by_Edward_Sheriff_Curtis.jpg")[#box[Commons-oldal]]])
#regi([11.8], [Geronimo and his warriors, C. S. Fly, közkincs. #link("https://commons.wikimedia.org/wiki/File:Geronimo_and_his_warriors.jpg")[#box[Commons-oldal]]])
#regi([11.9], [Canyon de Chelly, Navajo, Edward S. Curtis, közkincs. #link("https://commons.wikimedia.org/wiki/File:Canyon_de_Chelly,_Navajo.jpg")[#box[Commons-oldal]]])
#regi([11.10], [Wounded Knee, John Vachon, közkincs. #link("https://commons.wikimedia.org/wiki/File:Wounded_Knee.jpg")[#box[Commons-oldal]]])
#regi([12.1], [Chiricahua Apaches as they arrived at Carlisle from Fort Marion, Florida (F26703 DPLW), John N. Choate, közkincs. #link("https://commons.wikimedia.org/wiki/File:Chiricahua_Apaches_as_they_arrived_at_Carlisle_from_Fort_Marion,_Florida_(F26703_DPLW).jpg")[#box[Commons-oldal]]])
#regi([12.2], [Chiricahua Apaches Four Months After Arriving at Carlisle, John N. Choate műterme, közkincs. #link("https://commons.wikimedia.org/wiki/File:Chiricahua_Apaches_Four_Months_After_Arriving_at_Carlisle.jpg")[#box[Commons-oldal]]])
#regi([12.4], [Kwakwaka’wakw transformation mask, Myrabella, CC BY-SA 4.0. #link("https://commons.wikimedia.org/wiki/File:Kwakwaka%27wakw_transformation_mask.jpg")[#box[Commons-oldal]]])
#regi([13.1], [Navajo Indian communication men with the Marines on Saipan landed with the first assault waves to his the beach. – NARA – 532526, ismeretlen, az amerikai tengerészgyalogság felvétele, közkincs. #link("https://commons.wikimedia.org/wiki/File:Navajo_Indian_communication_men_with_the_Marines_on_Saipan_landed_with_the_first_assault_waves_to_his_the_beach._-_NARA_-_532526.tif")[#box[Commons-oldal]]])
#regi([13.2], [Alcatraz Island – panoramio (3), Loco Steve, CC BY 3.0. #link("https://commons.wikimedia.org/wiki/File:Alcatraz_Island_-_panoramio_(3).jpg")[#box[Commons-oldal]]])
#regi([13.3], [Stand with Standing Rock SF Nov 2016 11, Pax Ahimsa Gethen, CC BY-SA 4.0. #link("https://commons.wikimedia.org/wiki/File:Stand_with_Standing_Rock_SF_Nov_2016_11.jpg")[#box[Commons-oldal]]])
#regi([13.4], [Deb Haaland official portrait, 116th congress 2, U.S. House Office of Photography, közkincs. #link("https://commons.wikimedia.org/wiki/File:Deb_Haaland_official_portrait,_116th_congress_2.jpg")[#box[Commons-oldal]]])
#regi([13.5], [Red Earth Parade Cheyenne Chiefs Becky Meyer, Red Earth Festival, CC BY 2.0. #link("https://commons.wikimedia.org/wiki/File:Red_Earth_Parade_Cheyenne_Chiefs_Becky_Meyer.jpg")[#box[Commons-oldal]]])
#regi([14.2], [Plains Indian Sign Language – dec 28 1900, Lincoln County leader, közkincs. #link("https://commons.wikimedia.org/wiki/File:Plains_Indian_Sign_Language_-_dec_28_1900.jpg")[#box[Commons-oldal]]])
#regi([14.3], [Museum of the Cherokee Indian – October 2023 – Sarah Stierch 05, Sarah Stierch (Missvain), CC BY 4.0. #link("https://commons.wikimedia.org/wiki/File:Museum_of_the_Cherokee_Indian_-_October_2023_-_Sarah_Stierch_05.jpg")[#box[Commons-oldal]]])
#regi([15.1], [Raven and the First Men, left side, D. Gordon E. Robertson, CC BY-SA 3.0. #link("https://commons.wikimedia.org/wiki/File:Raven_and_the_First_Men,_left_side.jpg")[#box[Commons-oldal]]])
#regi([16.1], [MedicineWheel, U.S. Forest Service Photo, közkincs. #link("https://commons.wikimedia.org/wiki/File:MedicineWheel.jpg")[#box[Commons-oldal]]])
#regi([16.2], [Pipestone-NM, Jet Lowe, közkincs. #link("https://commons.wikimedia.org/wiki/File:Pipestone-NM.jpg")[#box[Commons-oldal]]])
#regi([16.3], [Klallam people at Port Townsend, James G. Swan, közkincs. #link("https://commons.wikimedia.org/wiki/File:Klallam_people_at_Port_Townsend.jpg")[#box[Commons-oldal]]])
#regi([16.4], [Kachina Dolls Heard Museum, Jllm06, közkincs. #link("https://commons.wikimedia.org/wiki/File:Kachina_Dolls_Heard_Museum.jpg")[#box[Commons-oldal]]])
#regi([17.1], [A copy of the winter count kept by Yanktonai Sioux Lone Dog, Lone Dog, közkincs. #link("https://commons.wikimedia.org/wiki/File:A_copy_of_the_winter_count_kept_by_Yanktonai_Sioux_Lone_Dog.png")[#box[Commons-oldal]]])
#regi([17.4], [Newspaper Rock Full, Cacophony, CC BY-SA 3.0. #link("https://commons.wikimedia.org/wiki/File:Newspaper_Rock_Full.jpg")[#box[Commons-oldal]]])
#regi([17.5], [Bears Heart – Catching a Shark, 1875, Medveszív (Nockkoist), közkincs. #link("https://commons.wikimedia.org/wiki/File:Bears_Heart_-_Catching_a_Shark,_1875.jpg")[#box[Commons-oldal]]])
#regi([17.6], [Replica of G’psgolox Pole, Carlstaffanholmer, CC BY-SA 4.0. #link("https://commons.wikimedia.org/wiki/File:Replica_of_G%27psgolox_Pole.jpg")[#box[Commons-oldal]]])
#regi([17.7], [Museum Rietberg Schaudepot Amerika Töpferei 1 A, Andreas Praefcke, átdolgozta: Hic et nunc, közkincs. #link("https://commons.wikimedia.org/wiki/File:Museum_Rietberg_Schaudepot_Amerika_T%C3%B6pferei_1_A.jpg")[#box[Commons-oldal]]])
#regi([18.3], [Piegan- At the Waters edge, Edward S. Curtis, közkincs. #link("https://commons.wikimedia.org/wiki/File:Piegan-_At_the_Waters_edge.jpg")[#box[Commons-oldal]]])
#regi([18.4], ["Walpi, Arizona, 1941.", 1941 – NARA – 519990, Ansel Adams, közkincs. #link("https://commons.wikimedia.org/wiki/File:%22Walpi,_Arizona,_1941.%22,_1941_-_NARA_-_519990.jpg")[#box[Commons-oldal]]])
#regi([18.5], [16 21 2006 monument valley, Dsdugan, CC BY-SA 4.0. #link("https://commons.wikimedia.org/wiki/File:16_21_2006_monument_valley.jpg")[#box[Commons-oldal]]])
#regi([18.7], [Eastman Johnson – Ojibwe Wigwam at Grand Portage – ebj – fig 22 pg 41, Eastman Johnson, közkincs. #link("https://commons.wikimedia.org/wiki/File:Eastman_Johnson_-_Ojibwe_Wigwam_at_Grand_Portage_-_ebj_-_fig_22_pg_41.jpg")[#box[Commons-oldal]]])
#regi([18.8], [Apache wickiup, Noah H. Rose, közkincs. #link("https://commons.wikimedia.org/wiki/File:Apache_wickiup.jpg")[#box[Commons-oldal]]])
#regi([19.1], [Head-Smashed-In Buffalo Jump-27527–2, Ken Thomas, közkincs. #link("https://commons.wikimedia.org/wiki/File:Head-Smashed-In_Buffalo_Jump-27527-2.jpg")[#box[Commons-oldal]]])
#regi([19.3], [Celilo Falls Lee, Russell Lee, közkincs. #link("https://commons.wikimedia.org/wiki/File:Celilo_Falls_Lee.jpg")[#box[Commons-oldal]]])
#regi([19.6], [Greenland kayak seal hunter 2006, Ville Miettinen, CC BY 2.0. #link("https://commons.wikimedia.org/wiki/File:Greenland_kayak_seal_hunter_2006.jpg")[#box[Commons-oldal]]])
#regi([19.7], [Frybread taco, Gentgeen, CC BY-SA 3.0. #link("https://commons.wikimedia.org/wiki/File:Frybread_taco.jpg")[#box[Commons-oldal]]])
#regi([20.1], [Chief’s blanket MET DP-17954–001, ismeretlen navahó szövő, Metropolitan Museum of Art, CC0, közkincsnek ajánlva. #link("https://commons.wikimedia.org/wiki/File:Chief%27s_blanket_MET_DP-17954-001.jpg")[#box[Commons-oldal]]])
#regi([20.2], [Navajo flocks, Edward S. Curtis, közkincs. #link("https://commons.wikimedia.org/wiki/File:Navajo_flocks.jpg")[#box[Commons-oldal]]])
#regi([20.3], [Maria Martinez pot, Cullen328, CC BY-SA 3.0. #link("https://commons.wikimedia.org/wiki/File:Maria_Martinez_pot.jpg")[#box[Commons-oldal]]])
#regi([20.4], [Nampeyo pot Crocker Art Museum, Cullen328, CC BY-SA 3.0. #link("https://commons.wikimedia.org/wiki/File:Nampeyo_pot_Crocker_Art_Museum.jpg")[#box[Commons-oldal]]])
#regi([20.5], [Nampeyo, Hopi pottery maker, seated, with examples of her work, 1900 – NARA – 520084, Henry Peabody, közkincs. #link("https://commons.wikimedia.org/wiki/File:Nampeyo,_Hopi_pottery_maker,_seated,_with_examples_of_her_work,_1900_-_NARA_-_520084.jpg")[#box[Commons-oldal]]])
#regi([20.6], [Moccasins, Cree, collected before 1795, deerskin, porcupine quillwork, imported silk – Native American collection – Peabody Museum, Harvard University – DSC05836, Daderot, közkincs. #link("https://commons.wikimedia.org/wiki/File:Moccasins,_Cree,_collected_before_1795,_deerskin,_porcupine_quillwork,_imported_silk_-_Native_American_collection_-_Peabody_Museum,_Harvard_University_-_DSC05836.jpg")[#box[Commons-oldal]]])
#regi([20.7], [Beadedmoccasins, Durova, CC BY-SA 4.0. #link("https://commons.wikimedia.org/wiki/File:Beadedmoccasins.jpg")[#box[Commons-oldal]]])
#regi([20.8], [Nord o sud dakota, lakota, scalpo di bufalo, 1890 ca, Sailko, CC BY 3.0. #link("https://commons.wikimedia.org/wiki/File:Nord_o_sud_dakota,_lakota,_scalpo_di_bufalo,_1890_ca.jpg")[#box[Commons-oldal]]])
#regi([20.9], [Mary Ebbets Hunt – Chilkat blanket, Mary Ebbetts Hunt (Anisalaga), közkincs. #link("https://commons.wikimedia.org/wiki/File:Mary_Ebbets_Hunt_-_Chilkat_blanket.jpg")[#box[Commons-oldal]]])
#regi([20.11], [Haida canoe, Susan Hubbard, CC BY 2.0. #link("https://commons.wikimedia.org/wiki/File:Haida_canoe.jpg")[#box[Commons-oldal]]])
#regi([20.12], [Nordamerikaabteilung in Ethnological Museum Berlin 52, Bin im Garten, CC BY-SA 3.0. #link("https://commons.wikimedia.org/wiki/File:Nordamerikaabteilung_in_Ethnological_Museum_Berlin_52.JPG")[#box[Commons-oldal]]])
#regi([20.13], [Mohawk ironworkers on the Chrysler building, late-1920’s, Charles Rivers, közkincs. #link("https://commons.wikimedia.org/wiki/File:Mohawk_ironworkers_on_the_Chrysler_building,_late-1920%27s.png")[#box[Commons-oldal]]])
#regi([21.2], [Hopi woman dressing hair of unmarried girl, Henry Peabody, közkincs. #link("https://commons.wikimedia.org/wiki/File:Hopi_woman_dressing_hair_of_unmarried_girl.jpg")[#box[Commons-oldal]]])
#regi([21.3], [Susan La Flesche Picotte 253 12, Harry A. Webb, közkincs. #link("https://commons.wikimedia.org/wiki/File:Susan_La_Flesche_Picotte_253_12.jpg")[#box[Commons-oldal]]])
#regi([21.4], [Charles M. Russell – Indian Women Moving (1898), Charles M. Russell, közkincs. #link("https://commons.wikimedia.org/wiki/File:Charles_M._Russell_%E2%80%93_Indian_Women_Moving_(1898).jpg")[#box[Commons-oldal]]])
#regi([21.5], [Ball players, George Catlin, közkincs. #link("https://commons.wikimedia.org/wiki/File:Ball_players.jpg")[#box[Commons-oldal]]])
#regi([21.6], [Jim Thorpe, 1912 Summer Olympics, Agence Rol, közkincs. #link("https://commons.wikimedia.org/wiki/File:Jim_Thorpe,_1912_Summer_Olympics.jpg")[#box[Commons-oldal]]])
#regi([21.7], [Pow-Wow in Wendake Canada, Marc-Lautenbacher, CC BY-SA 4.0. #link("https://commons.wikimedia.org/wiki/File:Pow-Wow_in_Wendake_Canada.jpg")[#box[Commons-oldal]]])
#regi([22.1], [George Catlin – Wi-jún-jon, Pigeon’s Egg Head (The Light) Going To and Returning From Washington – Google Art Project, George Catlin, közkincs. #link("https://commons.wikimedia.org/wiki/File:George_Catlin_-_Wi-j%C3%BAn-jon,_Pigeon%27s_Egg_Head_(The_Light)_Going_To_and_Returning_From_Washington_-_Google_Art_Project.jpg")[#box[Commons-oldal]]])
#regi([22.2], [In a Piegan Lodge3, Edward S. Curtis, közkincs. #link("https://commons.wikimedia.org/wiki/File:In_a_Piegan_Lodge3.jpg")[#box[Commons-oldal]]])
#regi([22.3], [Ishi 1914, Saxton T. Pope, közkincs. #link("https://commons.wikimedia.org/wiki/File:Ishi_1914.jpg")[#box[Commons-oldal]]])
#regi([23.1], [Xántus János by Miklós Barabás – crop, Barabás Miklós, közkincs. #link("https://commons.wikimedia.org/wiki/File:X%C3%A1ntus_J%C3%A1nos_by_Mikl%C3%B3s_Barab%C3%A1s_-_crop.jpg")[#box[Commons-oldal]]])
#regi([23.2], [Karl May edit (no border), Erwin Raupp, közkincs. #link("https://commons.wikimedia.org/wiki/File:Karl_May_edit_(no_border).jpg")[#box[Commons-oldal]]])
#regi([23.3], [Baktay Ervin, Tükör, 1938, ismeretlen, Tükör, 1938, közkincs. #link("https://commons.wikimedia.org/wiki/File:Baktay_Ervin,_T%C3%BCk%C3%B6r,_1938.jpg")[#box[Commons-oldal]]])
#regi([25.1], [Mittens and Merrick after Sunset, Eric Kilby, CC BY-SA 2.0. #link("https://commons.wikimedia.org/wiki/File:Mittens_and_Merrick_after_Sunset.jpg")[#box[Commons-oldal]]])
== Licencek
CC BY: a szerző megnevezésével szabadon felhasználható. CC BY-SA: ugyanez, és a módosított kép csak azonos feltételekkel adható tovább. CC0 és közkincs: megkötés nélkül. A képek méretét igazítottuk, néhányat a laphoz vágtunk, más változtatást nem tettünk rajtuk. Szövegük: creativecommons.org\/licenses.
#nagycim("Név- és tárgymutató", none, jel: "L", ide: "fug-L")
#columns(3, gutter: 5mm)[#set par(justify: false, hanging-indent: 4mm, first-line-indent: 0mm, spacing: 1.35mm, leading: .45em)
#set text(font: sans, size: 8.9pt, hyphenate: false)
Ácoma 17–18, 41, 143, 158

Alcatraz 79–80, 150, 158

Apacs 17, 20, 71, 74, 91, 110, 138–139, 153, 156

Arapaho 66, 68, 153

Argüelles, José 96

Bábu, kacsina 52–53, 94, 159

Baird, Jessie Little Doe 86

Baktay Ervin 139–142

Béketeremtő (Peacemaker) 44

Bentlakásos iskola 75, 77

Beringia 23–25, 159

Black Elk, Fekete Jávorszarvas 92, 97, 157

Bodmer, Karl 56, 59, 133

Bölény 29, 54–55, 59, 66, 68–71, 73, 81, 89–90, 93, 98, 101, 104, 106, 112–113, 115, 117–118, 150, 158

Borvendég Deszkáss Sándor 140, 142

Bosque Redondo 70, 115

Cahokia 33–36, 146, 148–149, 158

Carlisle, iskola 74, 158

Catlin, George 56, 65, 129, 133–134

Celilo-zuhatag 112, 114, 117, 150

Chaco 37, 39, 41, 43, 149, 158

Cherokee 13, 15, 60–65, 85–87, 90, 126, 145, 150, 152, 155–158

Cheyenne 66, 68–69, 82, 84, 101, 127–128, 153

Chickasaw 15, 152

Choctaw 15, 63, 78, 150, 152

Clovis 22–23, 25, 149

Comanche 54–57, 59, 85, 149–150, 153, 156

Creek (muscogee) 15, 63, 80, 152, 155

Csínytevő 89–91

Curtis, Edward S. 71–72, 107, 118, 133–134, 137

Custer, George 67–68

Dawes-törvény 75, 150, 155

Deer, Ada 79, 157

Deloria, Ella és Vine 135, 142, 157

Dene 19–20, 23, 84, 87, 153

Eastman, Charles (Ohiyesa) 110, 126, 157

Fekete-hegyek 57–58, 67–68, 73, 80, 82, 151, 155, 158, 160

Feketeláb 84, 107, 112, 153

Fort Laramie 66–67, 73, 150, 155

Geronimo (Goyaałé) 71–72, 150, 156

Haaland, Deb 81–82, 151, 155, 157

Haida 19, 88–89, 123, 153, 158

Halmok 26, 31–33, 36, 158

Haudenosaunee, irokéz szövetség 15, 24, 26–27, 48–49, 77, 85, 88, 99, 126, 128–129, 149–150, 152, 156, 159–160

Head-Smashed-In 112–113, 117, 158

Hiawatha 44–45, 100, 156

Hidatsa 17, 58, 153

Himlő 50, 58–59, 99, 133, 150

Hogán 92, 104–105, 107–109, 111, 159

Hopewell 32–33, 149, 158

Hopi 12, 17, 24, 41, 65, 85, 91, 94–97, 108, 119–120, 126–127, 143, 153, 157, 159

Hosszúház 30, 44–49, 111, 159–160

Inuit 12–13, 19–20, 23, 85, 109, 111, 116, 153

Ishi 135, 150

Jelbeszéd 85–87

Jigonhsasee 44, 156

József főnök 70–71, 73, 156

Karl May 138, 140, 142

Kenu 16, 94, 116, 122–123, 139

Kígyóhalom 34, 36, 158

Kiva 33, 37, 39–40, 42–43, 70, 128, 149, 159

Klamath 11, 81–82, 146, 151

Kódbeszélők 79, 150

Könnyek útja 30, 60–61, 63, 65, 80

Krí 12, 19, 84, 96, 146, 152

Kukorica 15, 17, 26–29, 40, 46–47, 50, 52, 57, 70, 90, 106, 115, 149, 159

Kutya 19, 54, 122, 125, 136

Kvakvakaʼwakv 19, 76, 133, 153

Lakota, dakota (sziú) 9, 12, 17–18, 54, 56–57, 59, 66–68, 71–74, 79–82, 85, 89–90, 92, 96, 98, 109, 111, 121, 126, 135–136, 141, 143, 145–146, 150, 153, 155–160

Lakrossz 49, 128, 131

Lazac 11, 19–20, 81–82, 89, 104, 112–113, 115, 117

Lenape 15, 144, 152, 154

Little Bighorn 67–68, 150, 158

Ló 15, 30, 54–55, 57, 59, 67–68, 71, 92, 99, 101, 118, 128, 136, 143, 146, 150, 156

Lumbee 13, 151–152

Makah 114, 153, 158

Mandan 17, 57–59, 133, 153

Mankiller, Wilma 157

Manuelito 70, 156

Martinez, Maria 119, 125, 157

McGirt-ítélet 151, 155

Menominee 78, 152, 157

Mesa Verde 39–40, 43, 158

Métis 12–13

Mimbres 103

Mohawk 44, 46, 48, 85–86, 96, 123–124, 146, 152, 156, 160

Nampeyo 119–120, 157

Navahó 13, 17, 20, 29, 41, 65, 70, 72, 78–79, 81–82, 85–87, 89, 92, 107–109, 115, 118, 125–126, 146–147, 150, 153, 158–160

Nemzetséganya 44, 49, 159

Nez perce 70, 150, 153, 156, 160

Ojibwe, anishinaabe 12, 16–17, 28, 82, 84, 86, 100, 110, 114, 152, 160

Omaha 35, 128, 153, 157

Őrült Ló 67–68, 150, 156

Osage 35, 76–77, 153

Osceola 63, 65, 156

Ozette 114, 117, 158

Paquimé 41–42

Pawnee 54, 153

Picotte, Susan La Flesche 128, 157

Pipa 85, 89–90, 93–94, 158

Pocahontas (Matoaka) 51–53, 156

Pomo 102, 124, 153

Pontiac 53, 149, 156

Po’pay 52–53, 156

Potlecs 76, 94–95, 97, 150, 159

Poverty Point 32, 36, 149, 158

Powwow 129, 131, 159

Pratt, Richard 74

Pueblo népek 17, 29, 37–41, 43, 52–54, 81–82, 106, 118–119, 125, 149, 153, 157–159

Quanah Parker 156

Sacagawea 57, 150, 156

Sand Creek 66, 73, 150

Seminole 63, 152, 156

Seneca 44, 46, 48, 152, 160

Sequoyah 60, 62, 65, 86, 144, 150, 156

Shawnee 60–61, 152, 156

Shoshone 20, 57, 66, 121, 153, 156

South, Stephanie 96

Standing Rock 80–81, 157

Szerződések 12–14, 62, 67–68, 73, 81, 93, 98–99, 103, 114, 150, 154–155, 159

Szótagírás 60, 62–63, 65, 144, 150, 156, 159

Taos 17, 41, 55, 158

Tecumseh 60–61, 150, 156

Téli számlálás 98–99, 103, 144, 159

Thayendanegea (Joseph Brant) 48, 156

Thorpe, Jim 128, 130, 150, 157

Tipi 105–107, 111, 128, 139, 159

Tisquantum (Squanto) 51, 156

Tlingit 19, 88, 122, 126, 135, 153

Tök, bab, három nővér 26

Totemoszlop, címeroszlop 19, 101, 103, 144

Ülő Bika 68, 71, 156, 160

Vadrizs 15, 28–29, 104, 112–115, 117, 160

Vörös Felhő 67–68, 156

Walpi 108

Wampanoag 15, 50–51, 84, 86, 152, 156

Wampum 99–100, 103, 144, 159

Watson Brake 31, 149

We’wha 126, 156

White Sands 21–22, 25, 146, 149, 158

Wigwam 109, 159

Wounded Knee 71–73, 79, 126, 150, 158

Wovoka 71, 157

Xántus János 138–139, 142

Yurok 11, 28, 81, 84, 146, 153

Zuni 41, 85, 126, 153, 156

]
#pagebreak()
#csendes
#v(1fr)
#align(center)[#palcak(25, m: 1mm)
#text(font: sans, size: 9pt, fill: szurke)[Itt véget ér a könyv. A történet nem.]]
#v(1fr)