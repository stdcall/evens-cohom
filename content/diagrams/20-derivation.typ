// The universal derivation: every derivation d factors through D, by the
// homomorphism h_d of k G-modules.
#import "common.typ": cd
#import "../main-defs.typ": Hom
#import "@preview/fletcher:0.5.8": edge, node

#let derivation-diagram = cd(
  spacing: (6mm, 6mm),
  node((0, 0), $G$),
  node((2, 0), $I_G$),
  node((1, 1), $M$),
  edge((0, 0), (2, 0), $D$, "->"),
  edge((0, 0), (1, 1), $d$, "->", label-side: right, label-size: 1em),
  edge(
    (2, 0),
    (1, 1),
    $h_d in Hom_(k G) (I_G, M)$,
    "->",
    label-side: left,
    label-size: 1em,
  ),
)
