// Products in cohomology, Section 3.1: the naturality of the cross product,
// its interchange with the sign, and the diagonal homomorphisms. As
// printed, the label of a lower horizontal arrow stands below it.
#import "common.typ": cd
#import "../main-defs.typ": Id
#import "@preview/fletcher:0.5.8": edge, node

// (a): the cross product is natural in the pair (group, module).
#let cross-naturality = cd(
  node((0, 0), $H^* (G, A) ⊗ H^* (H, B)$),
  node((1, 0), $H^* (G times H, A ⊗ B)$),
  node((0, 1), $H^* (G', A') ⊗ H^* (H', B')$),
  node((1, 1), $H^* (G' times H', A' ⊗ B')$),
  edge((0, 0), (1, 0), $times$, "->"),
  edge((0, 1), (1, 1), $times$, "->", label-side: right),
  edge((0, 0), (0, 1), $(phi, f)^* ⊗ (psi, g)^*$, "->", label-side: right),
  edge((1, 0), (1, 1), $(phi times psi, f ⊗ g)^*$, "->", label-side: left),
)

// (d): the interchange of factors, T with the sign (-1)^(r s).
#let cross-interchange = cd(
  node((0, 0), $H^* (G, A) ⊗ H^* (H, B)$),
  node((1, 0), $H^* (G times H, A ⊗ B)$),
  node((0, 1), $H^* (H, B) ⊗ H^* (G, A)$),
  node((1, 1), $H^* (H times G, B ⊗ A)$),
  edge((0, 0), (1, 0), $times$, "->"),
  edge((0, 1), (1, 1), $times$, "->", label-side: right),
  edge((0, 0), (0, 1), $T$, "->", label-side: right),
  edge((1, 0), (1, 1), $(tau, t)^*$, "->", label-side: left),
)

// (a) for the cup product: the diagonals of G' and G.
#let diagonal-square = cd(
  node((0, 0), $G'$),
  node((1, 0), $G' times G'$),
  node((0, 1), $G$),
  node((1, 1), $G times G$),
  edge((0, 0), (1, 0), $Delta'$, "->"),
  edge((0, 1), (1, 1), $Delta$, "->"),
  edge((0, 0), (0, 1), $phi$, "->", label-side: right),
  edge((1, 0), (1, 1), $phi times phi$, "->", label-side: left),
)

// (c) for the cup product: the diagonal over the projection pi : G -> 1.
#let projection-square = cd(
  node((0, 0), $G$),
  node((1, 0), $G times G$),
  node((0, 1), $G$),
  node((1, 1), $1 times G$),
  edge((0, 0), (1, 0), $Delta$, "->"),
  edge((0, 1), (1, 1), $=$, "->", label-side: right),
  edge((0, 0), (0, 1), $Id$, "->", label-side: right),
  edge((1, 0), (1, 1), $pi times Id$, "->", label-side: left),
)
