// The half-title leaf, page i: the title alone, as in the book.
#let half-title() = page(header: none, footer: none)[
  #v(60mm)
  #align(center, text(size: 20pt)[The Cohomology of Groups])
]
