// Exercise 4.2.4: the connecting homomorphisms commute with corestriction,
// which goes up from H to G. As printed, the label of the lower horizontal
// arrow stands below it.
#import "common.typ": cd
#import "../main-defs.typ": cor
#import "@preview/fletcher:0.5.8": edge, node

#let connecting-square = cd(
  node((0, 0), $H^n (G, A'')$),
  node((1, 0), $H^(n+1) (G, A')$),
  node((0, 1), $H^n (H, A'')$),
  node((1, 1), $H^(n+1) (H, A')$),
  edge((0, 0), (1, 0), $delta$, "->"),
  edge((0, 1), (1, 1), $delta$, "->", label-side: right),
  edge((0, 1), (0, 0), $cor$, "->", label-side: left),
  edge((1, 1), (1, 0), $cor$, "->", label-side: right),
)
