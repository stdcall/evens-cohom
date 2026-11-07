// Readable list of the confirmed deviations of this edition from the
// printed book (corrections.json), built as a separate PDF. An entry prints
// its id, printed page, place, the printed reading, the correction and the
// reason; `verified_by` (how the correction was checked) stays in the
// journal.
//
// `original`, `corrected` and `reason` are Typst markup: most entries quote
// formulas, so they are evaluated with the book's own definitions (GL, Aut,
// the reference helpers are not needed here) to read as in the book.
#import "main-defs.typ" as book-defs

// The entries quote numbers as printed, "Chapter 6", "Lemma 2.12",
// "Higman [1957]": the objects and the list of references are not in this
// separate document, and a reference (`Chapter @ch:preliminaries`,
// `@bib:Huppert1967`) would print "?" (the book's reference rule, applied
// here too).
#show: book-defs.reference-rules
#let book-scope = dictionary(book-defs)
#let entries = json("../corrections.json").entries
#let markup(field) = eval(field, mode: "markup", scope: book-scope)

#set document(
  title: "Evens: The Cohomology of Groups. Corrections",
  author: "Leonard Evens",
  date: none,
)
#set page(
  width: 152mm,
  height: 229mm,
  margin: (x: 19mm, top: 25mm, bottom: 22mm),
  footer: context align(center, text(size: 10pt, counter(page).display())),
)
#set text(font: "New Computer Modern", size: 11pt, lang: "en", region: "us")
#set par(justify: true, leading: 0.65em, spacing: 0.8em)
#show math.equation: set text(
  font: "New Computer Modern Math",
  weight: "regular",
)
// The book's forms of the letters and spacing, as in book-style.typ.
#show math.equation: it => {
  show "ε": $epsilon.alt$
  show "φ": $phi.alt$
  show sym.slash: math.class("opening", sym.slash)
  show math.attach: a => if a.base.func() == math.lr {
    math.class("opening", box(width: 0pt)) + a
  } else { a }
  show math.op: it => if repr(it.text) == repr([mod]) {
    math.class("binary", it.text)
  } else { it }
  show "Ω": math.italic(sym.Omega)
  it
}
// The end-of-proof square of the book.
#show "□": $square$

#align(center, text(size: 16pt)[Corrections])

Leonard Evens, _The Cohomology of Groups_, Oxford Mathematical Monographs,
Clarendon Press, Oxford, 1991. This edition corrects the misprints and errors
listed below; page numbers are those of the printed book.

// The entries go by the page of the book and are grouped under the part of
// the book they belong to ("Chapter 4, § 2"), a heading and a bookmark each;
// an entry names its own place only where it is narrower than the part.
#show heading: set text(size: 12pt)
#show heading: set block(above: 1.6em, below: 0.8em)

#if entries.len() == 0 [
  No corrections have been recorded yet.
] else {
  let section = none
  for entry in entries {
    if entry.section != section {
      section = entry.section
      heading(level: 1, section)
    }
    block(width: 100%, breakable: false, above: 1em)[
      #set par(justify: false)
      #metadata((correction: entry.id))
      *#entry.id* · p.~#entry.printed_page#if (
        entry.place != entry.section
      ) [, #markup(entry.place)]

      Printed: #markup(entry.original)

      Corrected: #markup(entry.corrected)

      #text(size: 10pt, markup(entry.reason))
    ]
  }
}
