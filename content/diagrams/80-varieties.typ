// The twisting triangle before the definition of a_G(M) (Section 8.1): the
// vertical arrow k ⊗ A -> A ⊗ k, labelled "Twist" on its left in the size
// of the text, as printed, and the
// two diagonal arrows k ⊗ A -> A -> A ⊗ k.
#import "common.typ": cd
#import "@preview/fletcher:0.5.8": edge, node

#let twist-triangle = cd(
  spacing: (6mm, 4.5mm),
  node((1, 0), $k ⊗ A$),
  node((2, 1), $A$),
  node((1, 2), $A ⊗ k$),
  edge((1, 0), (2, 1), "->"),
  edge((2, 1), (1, 2), "->"),
  edge((1, 0), (1, 2), [Twist], "->", label-side: right, label-size: 1em),
)
