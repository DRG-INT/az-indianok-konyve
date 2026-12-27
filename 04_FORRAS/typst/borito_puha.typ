#set page(width: 358.0mm, height: 246mm, margin: 0mm, fill: rgb("#2b3a4c"))
#set document(title: "Az indiánok könyve, borító", author: "Lizicska Péter Pál")
#set text(font: "Alegreya", lang: "hu", fill: rgb("#f6efe1"), number-type: "lining", hyphenate: false)
#set par(justify: false)
#place(top + left, rect(width: 185.0mm, height: 246mm, fill: rgb("#1c3340")))
#place(top + left, dx: 185.0mm, box(width: 173mm, height: 246mm, clip: true, place(top + left, dx: -2.86mm, image("/03_KEPEK_RENDEREK/kesz/boritokep.jpg", width: 178.71mm, height: 246mm, fit: "cover"))))
#place(top + left, dx: 185.0mm, dy: 15mm, block(width: 170.0mm, align(center)[#text(font: "Alegreya Sans", size: 15pt, weight: 500, fill: rgb("#1c2b36"))[Lizicska Péter Pál]]))
#place(top + left, dx: 185.0mm, dy: 27mm, block(width: 170.0mm, align(center)[#par(leading: 7.5mm, text(top-edge: "cap-height", bottom-edge: "baseline", size: 50pt, weight: 700, fill: rgb("#1c2b36"))[Az indiánok könyve])]))
#place(top + left, dx: 185.0mm, dy: 223mm, block(width: 170.0mm, align(center)[#text(size: 15.5pt, style: "italic")[Észak-Amerika első népeinek múltja, gondolkodása és jelene]]))
#place(top + left, dx: 23mm, dy: 29mm, block(width: 128.0mm)[
  #text(size: 22pt, weight: 700, fill: rgb("#efb66a"))[Mi biztos, mi valószínű, \ és mi nyitott?]
  #v(5mm)
  #set text(size: 12.4pt)
  #set par(leading: 0.68em, spacing: 1.15em)
  2024 őszén ledöntötték a Klamath folyó utolsó gátját. Néhány héten belül lazacok úsztak ott, ahol száztizenkét éve egy sem járt. A folyó népei nemzedékek óta erre készültek.

Ez a könyv Észak-Amerika első népeinek huszonháromezer évét meséli el, a White Sands-i lábnyomoktól a mai törzsi bíróságokig: földvárosokat és sziklapalotákat, szövetségeket, háborúkat és elrabolt gyerekeket, nyelveket, házakat, kenukat, és azt, ami mindezek után megmaradt.

Huszonöt fejezet, a végükön számozott tételek: mi biztos, mi valószínű, és mi az, amit senki sem tud. Külön fejezet szól a magyar indiánokról és húsz makacs tévhitről.
])
#place(top + left, dx: 23mm, dy: 201mm, image("/01_BORITO_ELOZEK/sav.svg", width: 128.0mm))
#place(top + left, dx: 23mm, dy: 219mm, text(font: "Alegreya Sans", size: 10.5pt)[Történelem #h(3mm) Régészet #h(3mm) Néprajz #h(3mm) Minősítés: doktrína])
#place(top + left, dx: 173mm, dy: 0mm, box(width: 12.0mm, height: 246mm, align(center + horizon, rotate(90deg, reflow: true, box(width: 206mm)[#set align(horizon)
#text(size: 17.0pt, weight: 700)[Az indiánok könyve] #h(1fr) #text(font: "Alegreya Sans", size: 12.5pt)[Lizicska Péter Pál]]))))
