// Indecomposable projectives: the isomorphism between two projective
// covers of V, and the lifting of the map to the projective cover. Sides
// of labels are those of the page: for an arrow pointing down, fletcher's
// right side is the left of the page.
#import "common.typ": cd
#import "@preview/fletcher:0.5.8": edge, node

#let cover-isomorphism = cd(
  spacing: (8mm, 4mm),
  node-inset: 1mm,
  node((0, 0), $U$),
  node((1, 1), $V$),
  node((0, 2), $U'$),
  edge((0, 0), (1, 1), $epsilon$, "->", label-side: left, label-size: 1em),
  edge((0, 2), (1, 1), $epsilon'$, "->", label-side: right, label-size: 1em),
  edge((0, 0), (0, 2), $phi$, "->", label-side: right, label-size: 1em),
)

#let cover-lifting = cd(
  spacing: (12mm, 9mm),
  node((0, 0), $U$),
  node((1, 0), $U slash J U$),
  node((0, 1), $M$),
  node((1, 1), $M slash J M$),
  node((2, 1), $0$),
  edge((0, 0), (1, 0), "->"),
  edge((0, 1), (1, 1), "->"),
  edge((1, 1), (2, 1), "->"),
  edge((0, 0), (0, 1), $epsilon$, "->", label-side: right),
  edge((1, 0), (1, 1), $overline(g)$, "->", label-side: left),
)
