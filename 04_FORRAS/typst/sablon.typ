// Az indiánok könyve: könyvsablon. Vágott méret 170 × 240 mm, körben 3 mm kifutó.
#let kek = rgb("#2a5f7f")
#let voros = rgb("#a5381f")
#let okker = rgb("#c98a1b")
#let zold = rgb("#4a7350")
#let tinta = rgb("#241c17")
#let papir = rgb("#f6efe1")
#let szurke = rgb("#6f675d")
#let hal = rgb("#e6dcc8")
#let sans = "Alegreya Sans"
#let csendes = [#metadata("x")<csendes>]
#let SZ = 126mm

#let konyv(cim: "", szerzo: "", body) = {
  set document(title: cim, author: szerzo, keywords: ("indiánok", "Észak-Amerika", "történelem", "néprajz", "régészet"))
  set page(width: 176mm, height: 246mm, margin: (inside: 27mm, outside: 23mm, top: 26mm, bottom: 25mm), binding: left,
    header-ascent: 8mm, footer-descent: 8mm,
    header: context {
      let p = here().page()
      if query(<csendes>).any(e => e.location().page() == p) { return }
      set text(font: sans, size: 8.6pt, fill: szurke)
      let a = query(<fejcim>).filter(e => e.location().page() <= p)
      let q = if a.len() > 0 { a.last().value } else { "" }
      if calc.even(p) { [#cim #h(1fr)] } else { [#h(1fr) #q] }
    },
    footer: context {
      let p = here().page()
      if query(<csendes>).any(e => e.location().page() == p) { return }
      set text(font: sans, size: 9.5pt, weight: 700, fill: tinta)
      if calc.even(p) { [#p #h(1fr)] } else { [#h(1fr) #p] }
    })
  set text(font: "Alegreya", size: 11.2pt, lang: "hu", fill: tinta, hyphenate: true, number-type: "lining", costs: (widow: 500%, orphan: 500%, hyphenation: 120%))
  set smartquote(enabled: false)
  set par(justify: true, leading: 0.7em, spacing: 0.7em, first-line-indent: (amount: 5mm, all: false))
  show heading: set text(font: sans, hyphenate: false)
  show heading.where(level: 1): it => it.body
  show heading.where(level: 2): it => block(above: 1.9em, below: 0.8em, sticky: true, text(size: 14.5pt, weight: 700, fill: voros, it.body))
  body
}

// számlálópálcák: ötös csoportok, az ötödik pálca keresztben
#let palcak(n, m: 1mm, c: voros) = {
  let h = 5.4 * m
  let cs = calc.quo(n - 1, 5) + 1
  box(stack(dir: ltr, spacing: 2.4 * m, ..range(cs).map(k => {
    let d = calc.min(5, n - 5 * k)
    let w = if d == 5 { 7.6 * m } else { (d - 1) * 1.9 * m + .9 * m }
    box(width: w, height: h, {
      for i in range(calc.min(d, 4)) {
        place(top + left, dx: (if d == 5 { .5 * m } else { 0mm }) + i * 1.9 * m, rect(width: .9 * m, height: h, radius: .45 * m, fill: c))
      }
      if d == 5 { place(top + left, line(start: (0mm, h * .82), end: (w, h * .18), stroke: (paint: c, thickness: .9 * m, cap: "round"))) }
    })
  })))
}
#let hiv(..n) = text(font: sans, size: .8em, fill: kek)[\[#n.pos().map(str).join(", ")\]]

#let fejezet(n, cim, lead, c: voros) = {
  pagebreak(weak: true)
  csendes
  [#metadata(cim)<fejcim>]
  v(12mm)
  block(height: 9mm, align(bottom, palcak(n, m: 1.15mm, c: c)))
  v(3mm)
  set par(first-line-indent: 0mm, justify: false, leading: .4em)
  text(font: sans, size: 10pt, weight: 700, fill: c)[#n. fejezet]
  v(-1mm)
  [#heading(level: 1, text(font: "Alegreya", size: if cim.len() > 30 { 23.5pt } else { 27pt }, weight: 700, cim))#label("fej-" + str(n))]
  v(1mm)
  block(width: 108mm, { set par(justify: false, leading: .62em); text(size: 13.5pt, style: "italic", fill: szurke, hyphenate: false, lead) })
  v(9mm)
}
#let kezd(body) = { set par(first-line-indent: 0mm); body }
#let resz(nev, cim, n, c, lista) = page(margin: 0mm, fill: c, header: none, footer: none, {
  csendes
  place(top + left, dx: 0mm, dy: 0mm, image("/01_BORITO_ELOZEK/minta_resz.svg", width: 176mm))
  place(top + left, dx: 27mm, dy: 92mm, block(width: 124mm, {
    set text(fill: papir, font: sans)
    set par(justify: false, first-line-indent: 0mm)
    palcak(n, m: 1.6mm, c: papir)
    v(5mm)
    text(size: 13pt, weight: 700, nev)
    v(-3mm)
    [#heading(level: 1, text(font: "Alegreya", size: 40pt, weight: 700, fill: papir, cim))#label("resz-" + str(n))]
    v(6mm)
    set text(size: 12pt)
    for (a, b) in lista { block(spacing: 2.6mm, [#box(width: 9mm, text(weight: 700, str(a)))#b]) }
  }))
})
#let nagycim(cim, lead, jel: none, ide: none) = {
  pagebreak(weak: true)
  csendes
  [#metadata(cim)<fejcim>]
  v(12mm)
  set par(first-line-indent: 0mm, justify: false)
  if jel != none { text(font: sans, size: 10pt, weight: 700, fill: kek)[#jel függelék]; v(-1mm) }
  [#heading(level: 1, text(font: "Alegreya", size: 25pt, weight: 700, cim))#label(ide)]
  if lead != none and lead != [] { v(1mm); block(width: 112mm, { set par(justify: false, leading: .62em); text(size: 12.4pt, style: "italic", fill: szurke, hyphenate: false, lead) }) }
  v(7mm)
}
#let felirat(sz, body) = block(width: 100%, above: 2.4mm, below: 0mm, { set par(justify: false, leading: .52em, first-line-indent: 0mm); set align(left); set text(font: sans, size: 9.4pt, hyphenate: false); [#text(weight: 700, fill: voros)[#sz.] #body] })
#let kep(ut, w, sz, body, vag: 0mm) = place(auto, float: true, clearance: 7mm, block(breakable: false, width: 100%, {
  [#metadata(sz)#label("kep-" + sz)]
  if vag > 0mm { box(width: w, height: vag, clip: true, image(ut, width: w, height: vag, fit: "cover")) } else { image(ut, width: w) }
  felirat(sz, body)
}))
#let kepalvo(ut, w, sz, body) = place(auto, float: true, clearance: 7mm, block(breakable: false, width: 100%, {
  [#metadata(sz)#label("kep-" + sz)]
  grid(columns: (w, 1fr), column-gutter: 5mm, align: bottom, image(ut, width: w), felirat(sz, body))
}))
#let keppar(a, b) = place(auto, float: true, clearance: 7mm, block(breakable: false, width: 100%, grid(columns: (a.at(1), 1fr), column-gutter: 5mm,
  ..(a, b).map(((ut, w, sz, body)) => { [#metadata(sz)#label("kep-" + sz)]; image(ut, width: w); felirat(sz, body) }))))
#let tabla(cim, oszl, sorok, ar, meret: 9.4pt, egyben: false) = block(width: 100%, breakable: not egyben, {
  if cim != none { block(above: 6mm, below: 2.6mm, sticky: true, text(font: sans, size: 10.4pt, weight: 700, cim)) }
  set par(justify: false, leading: .5em, first-line-indent: 0mm)
  set text(font: sans, size: meret, hyphenate: false)
  block(above: 2.6mm, below: 6mm, table(columns: ar.map(x => x * 1fr), stroke: none, inset: (x: 1.6mm, y: 1.2mm), align: left + top,
    fill: (x, y) => if y == 0 { kek } else if calc.even(y) { hal.lighten(45%) },
    table.header(..oszl.map(x => text(fill: white, weight: 700, x))), ..sorok.flatten()))
})
#let biz(..g) = {
  let nev = (("Biztos", zold), ("Valószínű", okker), ("Nyitott", voros))
  block(width: 100%, above: 8mm, below: 0mm, breakable: false, stroke: (top: 1.2pt + tinta), inset: (top: 3mm), {
    set par(justify: false, leading: .55em, first-line-indent: 0mm); set text(font: sans, size: 10pt, hyphenate: false)
    text(size: 11.5pt, weight: 700)[A fejezet tételei]
    v(0mm)
    for (i, t) in g.pos().enumerate() {
      let (n, c) = nev.at(i)
      grid(columns: (22mm, 1fr), column-gutter: 3mm, block(fill: c, inset: (x: 2mm, y: 1.2mm), radius: 1mm, width: 100%, text(fill: white, weight: 700, n)),
        grid(columns: (9mm, 1fr), row-gutter: 1.7mm, ..t.map(((a, b)) => (text(weight: 700, fill: c.darken(15%), a), b)).flatten()))
      v(-.6mm)
    }
  })
}
#let tevhit(n, a, b) = block(width: 100%, breakable: false, above: 5.2mm, below: 0mm, grid(columns: (8mm, 1fr), column-gutter: 2mm,
  align(left, text(font: sans, weight: 700, size: 15pt, fill: okker, str(n))), { set par(first-line-indent: 0mm, justify: false); text(font: sans, weight: 700, size: 11.4pt, a); v(-1.6mm); b }))
#let regi(a, b) = block(above: 1.95mm, below: 0mm, { set par(hanging-indent: 8mm, first-line-indent: 0mm, justify: false); set text(size: 9.6pt); [#text(font: sans, weight: 700, fill: kek)[#a.] #h(1mm) #b] })
