// Equivalent group extensions: an isomorphism of the middle groups which
// induces the identity on M and G. The labels "=" stand on the left of
// their arrows, as printed (for an arrow pointing down, fletcher's right
// side is the left of the page).
#import "common.typ": cd
#import "@preview/fletcher:0.5.8": edge, node

#let extension-equivalence = cd(
  spacing: (12mm, 9mm),
  node((0, 0), $M$),
  node((1, 0), $U_1$),
  node((2, 0), $G$),
  node((0, 1), $M$),
  node((1, 1), $U_2$),
  node((2, 1), $G$),
  edge((0, 0), (1, 0), "->"),
  edge((1, 0), (2, 0), "->"),
  edge((0, 1), (1, 1), "->"),
  edge((1, 1), (2, 1), "->"),
  edge((0, 0), (0, 1), $=$, "->", label-side: right),
  edge((1, 0), (1, 1), "->"),
  edge((2, 0), (2, 1), $=$, "->", label-side: right),
)
