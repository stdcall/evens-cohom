# Source conventions

The book is set in Typst. `content/main.typ` is the whole book in reading
order; chapters are ordinary markup and carry no layout. Page, type and
heading design are in `content/book-style.typ`, the statements, proofs,
exercises and enumerated parts in `content/statements.typ`, their counters in
`content/numbering.typ`, and the references, index marks, notation marks and
the book's symbols in `content/main-defs.typ`.

## Page

The book was keyed by its author in TeX and printed from Computer Modern at
10 pt on 12 pt. The digital setting reproduces that type with New Computer
Modern: a 114 x 182 mm text area on a 152 x 229 mm page, displays about a
line clear of the text, chapter heads in large roman over a heavy rule,
section heads with a bold number and a roman title.

The front matter is counted in lower-case roman numerals as printed: the
title page iii, its verso iv, the Preface v–ix, a blank page x, the Contents
xi–xii. The half-title leaf (i–ii) is not part of this edition; the count
begins with the title page. The text begins on printed page 1, a recto;
chapters begin on rectos, the blank verso before a chapter carries no head
and no folio. The added cover is outside the count.

Running heads: the folio at the outer margin, the chapter title centred on a
verso and the section title on a recto. Chapter openings carry the folio at
the foot and no running head.

## Paragraphs

A new paragraph is a blank line in the source, and it is indented as
printed. Text that continues a sentence after a display or a diagram follows
it without a blank line and starts at the margin. The first paragraph after a
heading starts at the margin.

## Headings

`=` a chapter, `==` a section, `===` an unnumbered titled part of a section,
printed as a bold head on a line of its own ("Appendix 1: The Bockstein.";
listed in the bookmarks, not in the contents), `====` an italic head on a
line of its own, printed as written ("The first spectral sequence
$H' H''(A)$."). Chapters and sections carry a semantic label:
`= Preliminaries <ch:preliminaries>`, `== Definitions <sec:definitions>`; a
`===` head may carry `<sub:…>`.

## Statements

Theorems, propositions, lemmas and corollaries share one counter, restarted
at each section, so after Proposition 4.2.2 comes Corollary 4.2.3. Exercises
have a counter of their own, also per section. Displays are numbered by
chapter: (1.1), (2.3). Numbers are counted at build time; the sources carry
semantic labels only.

```typst
#theorem(title: [Additivity Rules])[
  Suppose $H$ is a subgroup of $G$ of finite index …
] <th:additivity>

#proof[
  … in $H^*(H, k)$.
]

#exercise[
  + Fill in the details …
  + Repeat the above analysis …
] <exc:ring-structure>
```

`#lemma`, `#proposition` and `#corollary` work like `#theorem`; their bodies
are italic, exercises upright. A proof ends with the square of the book;
`#proof(closed: false)[…]` where the book prints none, and
`#exercise(closed: true)[…]` where an exercise completes a proof and the
book closes it with the square. Unnumbered heads:
`#unnumbered-remark[…]` ("Remark."), `#unnumbered-remarks[…]`,
`#unnumbered-example[…]`, and `#named-theorem([Hilbert's Nullstellensatz])[…]`.
A run-in head that the book sets as part of a paragraph, such as _Note._, is
written as it is printed.

Enumerated parts are native lists. A part is printed as a paragraph of its
own, its label "(a)" at the paragraph indent. `+` items are labelled (a),
(b), …; other labels are given to the list:
`#enum(numbering: "(i)")[…][…]`, `#enum(numbering: n => [(A#n)])[…][…]`.

## Mathematics

The book's bold number systems are `ZZ`, `QQ`, `CC`, `FF`, `PP`
(`$H^2(G, ZZ)$`, `$FF_p$`); the wreath product is `wr` (`$S wr H$`). The
style prints `epsilon` and `phi` in the lunate and stroked forms of the book,
ϵ and ϕ. Operator names come from `main-defs.typ`: `Hom`, `Ext`, `Tor`,
`Der`, `InDer`, `res`, `cor`, `inf`, `Id`, `Ker`, `Im`, `Coker`, `Aut`.
A display is `$ … $`; lines of a display are broken and aligned as printed
with `\` and `&`. A numbered display carries its label, `$ … $ <eq:…>`.
A display in the shape of AMS-TeX's multline (first line at the left, last
at the right) is `#multline($…$, $…$)`. A commutative diagram is a
`cd(…)` of `content/diagrams/`, placed on a line of its own (`#name`); it
centres itself and stands clear of the text like a display. The operators
`Tr`, `rad`, `spec` are defined like `Hom`; `#AMSTeX` and `#TeX` are
the logos.

An unnumbered passage that a check of `checks/` refers to carries a label
`<passage:…>` at its end, so the check is bound to the place in the text.

## References

References are native `@` references: `Theorem~@th:…`, `formulas @eq:… and
@eq:…`, `Chapter~@ch:…`, `Section~@sec:…`. A reference to a display prints
its parentheses.

A citation prints the year of the work, with the letter that distinguishes
works of the same authors and year; the sentence supplies the names and the
parentheses, as printed: `Brown (@bib:Brown1982)`, `Brown (@bib:Brown1982,
Section IV.2)`, `Quillen (@bib:Quillen1971a, @bib:Quillen1971b)`,
`(Benson @bib:Benson1984)`.

## Bibliography

Each record of `references.bib` has an `annotation`: the template of its
printed description, with `{author}`, `{label}` (the year with its letter),
`{title}`, `{journal}`, `{volume}`, `{pages}` and the other fields
substituted; `_…_` is italic, `*…*` bold, `$…$` mathematics. The printed
list in `content/80-references.typ` names the records in alphabetical order.
Each record prints the pages of this edition on which it is cited, computed
from the citations.

## Index and notation

The subject index and the table of notation are generated from marks beside
the passages of the text; there is no list of entries anywhere else.

- `#idx("abelian group, cohomology of")` — an entry of the index as printed
  (the book's index is flat: a qualified entry is one line). A symbol entry
  gives its printed form and its place in the alphabet:
  `#idx("alpha x beta", display: [$alpha times beta$], sort: "alpha x
  beta")`. `at: <th:…>` or `at: <sec:…>` points the entry at the beginning
  of the named statement or section.
- `#sidx($M^G$, "M^G", desc: [invariants of $G$ on $M$], sort: "017")` — an
  entry of the table of notation with its gloss; `sort` is its place in the
  printed table.

Page numbers are computed from the marks, not typed.

## Checks

`just build` compiles the book and validates the PDF: every font is bundled
in `assets/fonts`, no glyph is missing, page labels are those of the printed
book, and every bookmark is `[page /XYZ left top null]`, so a jump keeps the
reader's zoom. `just check` runs the source lint, the tests, and builds the
list of corrections. `just fmt` formats the sources (Typstyle, 80 columns).

Corrections of the printed text are recorded in `corrections.json`: printed
page, place, the printed reading, the correction, the reason and how it was
verified. The separate sheet is built by `just corrections`.
