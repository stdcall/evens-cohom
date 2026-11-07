// Connecting homomorphisms, Section 3.3: the triangle of the proof of
// Proposition 3.3.1, and the map of short exact sequences of Proposition
// 3.3.2.
#import "common.typ": cd
#import "../main-defs.typ": Hom
#import "@preview/fletcher:0.5.8": edge, node

#let connecting-triangle = cd(
  node((1, 0), $Hom_(G times H) (X ⊗ Y, A ⊗ B')$),
  node((0, 1), $0$),
  node((1, 1), $Hom_(G times H) (X ⊗ Y, C)$),
  node((2, 1), $Hom_(G times H) (X ⊗ Y, A ⊗ B)$),
  edge((0, 1), (1, 1), "->"),
  edge((1, 1), (2, 1), "->"),
  edge((1, 0), (1, 1), $j^*$, "->", label-side: right),
  edge((1, 0), (2, 1), "->"),
)

#let exact-ladder = cd(
  node((1, 0), $A' ⊗ B$),
  node((2, 0), $A ⊗ B$),
  node((3, 0), $A'' ⊗ B$),
  node((4, 0), $0$),
  node((0, 1), $0$),
  node((1, 1), $C'$),
  node((2, 1), $C$),
  node((3, 1), $C''$),
  node((4, 1), $0$),
  edge((1, 0), (2, 0), "->"),
  edge((2, 0), (3, 0), "->"),
  edge((3, 0), (4, 0), "->"),
  edge((0, 1), (1, 1), "->"),
  edge((1, 1), (2, 1), "->"),
  edge((2, 1), (3, 1), "->"),
  edge((3, 1), (4, 1), "->"),
  edge((1, 0), (1, 1), "->"),
  edge((2, 0), (2, 1), "->"),
  edge((3, 0), (3, 1), "->"),
)
