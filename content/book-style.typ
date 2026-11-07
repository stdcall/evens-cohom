// Page, type and heading design of the book. Chapter files carry no layout.
//
// The book was keyed by its author in TeX and printed from Computer Modern
// at 10 pt on 12 pt; the digital setting reproduces that type with New
// Computer Modern (assets/fonts): a 114 x 182 mm text area on a
// 152 x 229 mm page, as printed.
//
// Headings are ordinary Typst headings: `=` chapter, `==` section, `===` an
// unnumbered titled part of a section, printed as a bold run-in head of its
// own line ("Appendix 1: The Bockstein."; bookmarked, not in the contents).
// Chapter files carry their labels: `= Preliminaries <ch:preliminaries>`,
// `== Definitions <sec:definitions>`.

#import "numbering.typ": record, restart-counters
#import "statements.typ": enumerate-parts, numbered-display, paragraph-indent
#import "main-defs.typ": reference-rules

// The book's measures. The type is 10 pt on a 12 pt baseline; the space
// around a display and the heads are those of the printed page.
#let baseline-skip = 12pt
#let cap-height = 6.83pt
#let leading = baseline-skip - cap-height
#let chapter-size = 21pt
#let section-size = 12pt

// Running heads: the chapter title on a verso, the section on a recto, as
// printed. A chapter opening page carries its folio at the foot instead.
#let running-chapter = state("running-chapter", none)
#let running-section = state("running-section", none)
#let blank-page = state("blank-page", false)

// The page on which a chapter or an unnumbered part begins.
#let opening-page() = query(heading.where(level: 1)).any(it => (
  it.location().page() == here().page()
))

#let running-header = context {
  if blank-page.get() or opening-page() { return }
  let verso = calc.even(counter(page).get().first())
  let folio = counter(page).display()
  let head(body) = text(style: "italic", body)
  let title = if verso { running-chapter.get() } else {
    // A section that begins on the page names it, as printed; otherwise
    // the section running at its top.
    let starting = query(heading.where(level: 2)).filter(it => (
      it.location().page() == here().page()
    ))
    if starting.len() > 0 { starting.first().body } else {
      if running-section.get() != none { running-section.get() } else {
        running-chapter.get()
      }
    }
  }
  grid(
    columns: (3em, 1fr, 3em),
    align: (left, center, right),
    if verso { folio } else { [] },
    if title != none { head(title) },
    if not verso { folio } else { [] },
  )
}

#let running-footer = context {
  // A chapter opening carries its folio; the blank verso before a chapter
  // has no opening, so it carries none.
  if opening-page() {
    align(center, counter(page).display())
  }
}

// A chapter begins on a right-hand page, the verso before it left blank.
// The blank page carries no running head and no folio.
#let chapter-break() = {
  blank-page.update(true)
  // Printed odd folios are physical even pages: the cover is page 1.
  pagebreak(weak: true, to: "even")
  blank-page.update(false)
}

// Whether a formula is tall by its structure: a fraction, a binomial, a
// matrix, a case distinction or a big operator with limits.
#let tall(it) = {
  if it.func() in (math.frac, math.binom, math.mat, math.vec, math.cases) {
    return true
  }
  if it.has("children") { return it.children.any(tall) }
  if it.has("body") and type(it.body) == content { return tall(it.body) }
  if it.func() == math.attach {
    let limits = (
      it.at("b", default: none) != none or it.at("t", default: none) != none
    )
    let big = (
      it.base.func() == text and it.base.text in ("∑", "∏", "⋃", "⋂", "⨁")
    )
    return (limits and big) or tall(it.base)
  }
  false
}

// The chapter head as printed: the number on the first line of the text
// area, the title 27.4 pt below it (an unnumbered head has its title there
// too), a heavy rule 18 pt under the title's last line; the text begins
// 31.7 pt below the rule. Lines are placed by their baselines.
#let chapter-head(number, title) = {
  set par(
    justify: false,
    first-line-indent: 0pt,
    leading: 22.3pt,
    spacing: 0pt,
  )
  set block(spacing: 0pt)
  set text(size: chapter-size, top-edge: "baseline", bottom-edge: "baseline")
  block(width: 100%, above: 0pt, below: 31.7pt - cap-height, sticky: true, {
    v(cap-height)
    if number != none { align(center, number) }
    v(27.4pt)
    align(center, title)
    v(18pt)
    line(length: 100%, stroke: 1.5pt)
  })
}

#let book-style(body) = {
  set page(
    width: 152mm,
    height: 229mm,
    margin: (x: 19mm, top: 25mm, bottom: 22mm),
    header: running-header,
    footer: running-footer,
    header-ascent: 13pt,
    footer-descent: 40%,
  )
  set text(
    font: "New Computer Modern",
    size: 10pt,
    lang: "en",
    region: "us",
    fill: black,
  )
  show link: set text(fill: black)
  show "–": it => sym.wj + it + sym.wj
  set par(
    justify: true,
    leading: leading,
    spacing: leading,
    first-line-indent: paragraph-indent,
  )
  // Chapters and sections are numbered; the heads below them are not.
  set heading(numbering: (..n) => {
    let n = n.pos()
    if n.len() == 1 { str(n.first()) } else if n.len() == 2 {
      n.map(str).join(".")
    }
  })

  // Heads are set in roman; only the section number is bold.
  show heading: set text(weight: "regular")
  // Chapter: number, title, a heavy rule across the measure; the text of the
  // chapter opens below.
  show heading.where(level: 1): it => {
    chapter-break()
    let numbered = it.numbering != none
    if numbered {
      let number = counter(heading).at(it.location()).first()
      restart-counters(1)
      [#metadata((
        kind: "numbered",
        family: "heading",
        level: 1,
        number: (number,),
      ))<numbered>]
    }
    running-chapter.update(it.body)
    running-section.update(none)
    chapter-head(
      if numbered { str(counter(heading).at(it.location()).first()) },
      it.body,
    )
  }

  // Section: the number in bold and the title in roman, at the left
  // margin.
  show heading.where(level: 2): it => {
    restart-counters(2)
    let number = counter(heading).at(it.location())
    running-section.update(it.body)
    [#metadata((
      kind: "numbered",
      family: "heading",
      level: 2,
      number: number.slice(0, 2),
    ))<numbered>]
    set par(justify: false, first-line-indent: 0pt)
    set text(size: section-size)
    block(
      above: 27pt,
      below: 17.5pt,
      sticky: true,
      width: 100%,
      [#text(weight: "bold", number.map(str).join("."))#h(1.5em)#it.body],
    )
  }

  // An unnumbered titled part of a section: a bold head on a line of its
  // own, "Appendix 1: The Bockstein.", the text following it indented.
  show heading.where(level: 3): it => {
    set par(justify: false, first-line-indent: 0pt)
    block(above: 13pt, below: leading, sticky: true, width: 100%, text(
      weight: "bold",
      [#it.body.],
    ))
  }

  // An italic head on a line of its own inside a section or a proof, "The
  // first spectral sequence $H' H''(A)$.", printed as written; the text
  // follows it indented. Not in the contents or the bookmarks.
  show heading.where(level: 4): set heading(bookmarked: false)
  show heading.where(level: 4): it => {
    set par(justify: false, first-line-indent: 0pt)
    block(above: 13pt, below: leading, sticky: true, width: 100%, text(
      style: "italic",
      it.body,
    ))
  }

  // Contents: the chapters in a larger size with their sections, as in
  // the book; the appendices of a section are not listed.
  show outline: set par(first-line-indent: 0pt, justify: false)
  // The first entry stands 45.6 pt below the rule of the head, as printed.
  show outline: it => {
    v(12.5pt)
    it
  }
  show outline.entry: set block(breakable: false)
  show outline.entry.where(level: 1): it => {
    let n = counter(heading).at(it.element.location())
    let numbered = it.element.numbering != none
    // As printed: 23.6 pt from the last section above, 17 pt to the first
    // section, the number, the title and the page in 12 pt.
    link(it.element.location(), block(above: 15.4pt, below: 10.2pt, grid(
      columns: (2em, 1fr, auto),
      align: (left, left, right),
      text(size: 12pt, if numbered { str(n.first()) }),
      text(size: 12pt, it.body()),
      text(size: 12pt, it.page()),
    )))
  }
  show outline.entry.where(level: 2): it => {
    let n = counter(heading).at(it.element.location())
    link(it.element.location(), block(above: leading, below: leading, grid(
      columns: (2em, 2.6em, 1fr, auto),
      align: (left, left, left, right),
      [], n.slice(0, 2).map(str).join("."), it.body(), it.page(),
    )))
  }

  set math.equation(numbering: none, supplement: none)
  // The regular weight of the math font: Typst would take its own Book
  // weight of New Computer Modern Math.
  show math.equation: set text(
    font: "New Computer Modern Math",
    weight: "regular",
  )
  // The book's epsilon and phi are the lunate and the stroked forms of
  // plain TeX's \epsilon and \phi: ϵ, ϕ.
  show math.equation: it => {
    show "ε": $epsilon.alt$
    show "φ": $phi.alt$
    // No thin space between "/" and an operator after it, as printed:
    // "Der(G, M)/InDer(G, M)". The slash is spaced as an opening
    // delimiter, which keeps it tight on both sides.
    show sym.slash: math.class("opening", sym.slash)
    // "1 mod |H|": mod is spaced as a binary operator, as TeX's \bmod.
    show math.op: it => if repr(it.text) == repr([mod]) {
      math.class("binary", it.text)
    } else { it }
    // The book's Ω is slanted, as a variable: Ω_E, points in Ω.
    show "Ω": math.italic(sym.Omega)
    // A parenthesised group with indices directly after an operator,
    // "Hom_H (U, M)^(⊗X)": as in TeX, where the index hangs on the closing
    // parenthesis, no thin space comes before the group.
    show math.attach: a => if a.base.func() == math.lr {
      math.class("opening", box(width: 0pt)) + a
    } else { a }
    it
  }
  show math.mat: math.display
  // No line break between a formula and a word glued to it: "$k$th".
  show math.equation.where(block: false): it => it + sym.wj
  // A formula in the text keeps the line spacing; where its marks would
  // touch the lines above or below, an invisible strut pushes them apart.
  show math.equation.where(block: false): it => context {
    let reach(top, bottom, body) = {
      measure({
        set text(top-edge: top, bottom-edge: bottom)
        body
      }).height
    }
    let cap = reach("cap-height", "baseline", [x])
    let pitch = cap + par.leading.to-absolute()
    let skip = 0.2em.to-absolute()
    let strut = 10em.to-absolute()
    let up = reach("bounds", "bounds", box(height: strut, baseline: strut) + it)
    let down = reach("bounds", "bounds", box(height: strut) + it)
    let (up, down) = (up - strut, down - strut)
    let below = calc.max(
      reach("baseline", "bounds", [gjpqy(]),
      0.29em.to-absolute(),
    )
    let above = calc.max(
      reach("bounds", "baseline", [bdfhklt(]),
      0.76em.to-absolute(),
    )
    let over = up + below - pitch
    let under = down + above - pitch
    let top = if over > 0pt { box(height: cap + over + skip) } else { [] }
    let bottom = if under > 0pt {
      box(height: under + skip, baseline: under + skip)
    } else { [] }
    let struts = top + bottom
    if over <= 0pt and under <= 0pt { it } else if (
      measure(it).width <= 60mm
    ) {
      box(struts + it)
    } else {
      struts + sym.wj + it + sym.wj + struts
    }
  }
  // Brackets keep the text size; a fraction, a matrix or a big operator
  // enlarges them.
  show math.lr: it => if (
    it.at("size", default: auto) != 1em and not tall(it.body)
  ) { math.lr(it.body, size: 1em) } else { it }
  // A display stands about one line clear of the text, as TeX's 10 pt
  // \abovedisplayskip and \belowdisplayskip set it: 22 pt from the
  // baseline before it to its own baseline.
  show math.equation.where(block: true): set block(above: 14.5pt, below: 12.5pt)
  show figure: set block(above: 14pt, below: 14pt)
  show math.equation.where(block: true): it => {
    if (
      it.numbering == none
        and it.has("label")
        and str(it.label).starts-with("eq:")
    ) {
      numbered-display(it)
    } else { it }
  }
  set enum(numbering: "(a)")
  show enum: enumerate-parts
  set list(indent: paragraph-indent, body-indent: 0.6em, spacing: leading)
  set table(stroke: 0.4pt, inset: 0.4em, align: horizon)
  set table.cell(breakable: false)
  show table: set par(justify: false, first-line-indent: 0pt)
  show: reference-rules
  body
}
