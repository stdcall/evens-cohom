// The commutative diagram of Property (N3): the monomial representation of
// G restricted to K, through the |D|-fold diagonal and the monomial
// representations of K over the double cosets.
#import "common.typ": cd
#import "../main-defs.typ": wr
#import "@preview/fletcher:0.5.8": edge, node

#let norm-diagram = cd(
  spacing: (10mm, 9mm),
  node((0, 0), $G$),
  node((2, 0), $cal(S)(G slash H) wr H$),
  node((0, 1), $K$),
  node((2, 1), $(product_(x in D) S_x) wr H$),
  node((1, 2), $product_(x in D) K$),
  node((2, 2), $product_(x in D) (S_x wr H)$),
  node((2, 3), $product_(x in D) (S_x wr H_x)$),
  edge((0, 0), (2, 0), $Phi$, "->", label-side: left),
  edge((0, 1), (0, 0), "->"),
  edge((2, 1), (2, 0), "->"),
  edge((0, 1), (1, 2), $Delta$, "->", label-side: right),
  edge((2, 2), (2, 1), $B$, "->", label-side: right),
  edge((1, 2), (2, 3), $product_(x in D) Phi_x$, "->", label-side: right),
  edge((2, 3), (2, 2), $C$, "->", label-side: right),
)
