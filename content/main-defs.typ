// Source anchors, cross-references, index marks and notation marks. Chapter
// files import from here and from statements.typ.
//
// Every number is counted (numbering.typ); a reference is Typst's own,
// `@th:…`, `@sec:…`, `@eq:…`, `@bib:…`, and prints the counted number of
// its target, so a statement inserted in a section renumbers the following
// ones and every reference to them.
#import "numbering.typ": numbered-record, place-key, record-number
#import "bibliography-data.typ": bibliography-data
#import "bibliography-style.typ": bib-label

#let editorial-notes = sys.inputs.at("editorial-notes", default: "on") != "off"

// Pages of the source edition are counted from its first leaf, the title
// page; the page printed as 1 (Chapter 1) is its page 10. The anchor prints
// nothing and sets no label.
#let source(n, printed: none) = context {
  let printed = if printed == none { str(n - 9) } else { printed }
  [#metadata((
    kind: "source",
    file-page: n,
    printed-page: printed,
    position: here().position(),
  ))]
}

#let number-text(body) = body

#let reference-rules(body) = {
  show ref: it => context {
    let target = str(it.target)
    // A work of the bibliography prints its year, with the letter that
    // tells apart works of the same authors and year, "1971a"; the
    // sentence supplies the names and the parentheses: "Brown
    // (@bib:Brown1982, Section IV.3)" prints "Brown (1982, Section IV.3)".
    if target.starts-with("bib:") {
      let key = target.slice(4)
      assert(
        it.supplement in (auto, none, []),
        message: "A citation prints the year only: " + target,
      )
      let shown = box(bib-label(key))
      let resolved = it.element != none
      let content = if resolved {
        link(it.element.location(), [#metadata((
            kind: "bibliography-mention",
            target: target,
            resolved: resolved,
            printed: shown,
          ))<bibliography-mention>#shown])
      } else { "?" }
      return content
    }
    let record = if it.element != none { numbered-record(it.target) }
    let caption = it.supplement not in (auto, none, [])
    let resolved = record != none or it.element != none
    let number = if record != none { record-number(record) } else { () }
    let shown = if not resolved { "?" } else if record == none { "" } else {
      let display = record.value.at("display", default: none)
      if display != none { display } else { number.map(str).join(".") }
    }
    // The printed reference is one box: it does not split between lines, so
    // its mark and its clickable rectangle start at the same point.
    let content = box(if caption {
      it.supplement
    } else if target.starts-with("eq:") {
      [(#number-text(shown))]
    } else { number-text(shown) })
    let destination = if record != none {
      record.location()
    } else if resolved { it.element.location() }
    if destination != none {
      // The mark stands inside the link: a reference that moves to the next
      // line leaves its mark on that line, with the clickable rectangle.
      link(destination, [#metadata((
          kind: "cross-reference-mention",
          target: target,
          resolved: resolved,
          printed: shown,
        ))<cross-reference-mark>#content])
    } else { content }
  }
  body
}

// A mark of the subject index beside a passage: `#idx("Cup product")`.
// `at` names the semantic label of a heading or statement whose beginning
// the entry points to. `sort` gives the author's ordering, `see` and
// `see-also` make the cross references of the entry.
#let idx(
  at: none,
  display: none,
  range: none,
  see: none,
  see-also: none,
  sort: none,
  ..path,
) = [#metadata((
  kind: "index-mark",
  path: path.pos(),
  display: display,
  target: if at != none { str(at) },
  range: range,
  see: see,
  see-also: see-also,
  sort: sort,
))<index-mark>]

// A mark of the table of notation beside the defining passage:
// `#sidx($H^n (G, M)$, "H^n(G,M)", sort: "009")`, with its printed gloss
// `desc: [restriction]`. `key` identifies the entry, `sort` places it in
// the author's order of the table; `at` names the label of a statement or
// heading whose beginning the entry points to. `colon: false` separates the
// gloss by a space instead of a colon, as printed for "Ext_kG for k a field".
#let sidx(
  symbol,
  key,
  at: none,
  sort: none,
  desc: none,
  colon: true,
) = [#metadata((
  kind: "symbol-index-mark",
  symbol: symbol,
  key: key,
  target: if at != none { str(at) },
  sort: sort,
  desc: desc,
  colon: colon,
))<symbol-index-mark>]

#let editorial-note-counter = counter("editorial-note")
#let ed-note(body) = if editorial-notes {
  editorial-note-counter.step()
  context {
    let mark = "*" + str(editorial-note-counter.get().first()) + ")"
    footnote(numbering: _ => mark)[#h(0.25em)#text(
        style: "normal",
      )[#body~— _Ed._]]
    counter(footnote).update(n => n - 1)
  }
}

// Notation of the book. Operator names are upright: Hom, Ext, Tor, Der;
// groups are italic.
#let Hom = math.op("Hom")
#let Aut = math.op("Aut")
#let Ext = math.op("Ext")
#let Tor = math.op("Tor")
#let Der = math.op("Der")
#let Ker = math.op("Ker")
#let Im = math.op("Im")
#let rank = math.op("rank")
#let Id = math.op("Id")
#let res = math.op("res")
#let cor = math.op("cor")
#let inf = math.op("inf")
#let InDer = math.op("InDer")
#let Coker = math.op("Coker")
#let cls = math.op("cls")
#let rad = math.op("rad")
#let spec = math.op("spec")
#let Tr = math.op("Tr")

// The number systems are printed in bold, as in the book: $ZZ G$, $FF_p$.
#let ZZ = symbol("𝐙")
#let QQ = symbol("𝐐")
#let CC = symbol("𝐂")
#let FF = symbol("𝐅")
#let PP = symbol("𝐏")
#let RR = symbol("𝐑")
#let NN = symbol("𝐍")
// The wreath product, printed with a small integral sign: $S wr H$,
// $1 wr alpha$.
#let wr = math.class("binary", text(size: 0.8em, sym.integral))

// The logos of the Preface: TeX with its lowered E, and AMS-TeX with the
// calligraphic letters of the American Mathematical Society.
#let TeX = box[T#h(-0.1667em)#box(move(dy: 0.2155em, [E]))#h(-0.125em)X]
#let AMSTeX = box[$cal(A)$#h(-0.1667em)#box(move(
    dy: 0.2155em,
    $cal(M)$,
  ))#h(-0.075em)$cal(S)$-#TeX]
