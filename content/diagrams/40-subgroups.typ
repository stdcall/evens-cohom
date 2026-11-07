// Exercise 4.1.2: the pushout square of the free product with amalgamation,
// and the square of permutation modules over the integers. As printed, the
// label of the lower horizontal arrow stands below it.
#import "common.typ": cd
#import "../main-defs.typ": ZZ
#import "@preview/fletcher:0.5.8": edge, node

#let pushout-square = cd(
  node((0, 0), $A$),
  node((1, 0), $H$),
  node((0, 1), $K$),
  node((1, 1), $G$),
  edge((0, 0), (1, 0), "->"),
  edge((0, 1), (1, 1), "->"),
  edge((0, 0), (0, 1), "->"),
  edge((1, 0), (1, 1), "->"),
)

#let integral-square = cd(
  node((0, 0), $ZZ(G slash A)$),
  node((1, 0), $ZZ(G slash H)$),
  node((0, 1), $ZZ(G slash K)$),
  node((1, 1), $ZZ$),
  edge((0, 0), (1, 0), $iota'$, "->"),
  edge((0, 1), (1, 1), $epsilon''$, "->", label-side: right),
  edge((0, 0), (0, 1), $iota''$, "->", label-side: right),
  edge((1, 0), (1, 1), $epsilon'$, "->", label-side: left),
)
