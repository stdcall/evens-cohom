// Diagrams of the LHS section: the extensions of the Frattini argument and
// their fundamental sequences (Theorem 7.2.4), and the extensions of the
// Sylow argument with their fundamental sequences (Theorem 7.2.6). Each
// diagram is two rows of nodes; the rows are joined by vertical arrows, up
// from the extensions of the smaller group, down between the fundamental
// sequences. An isomorphism label is an upright ≅ beside its arrow, as
// printed.
#import "common.typ": cd
#import "@preview/fletcher:0.5.8": edge, node

// Two rows of nodes, `top` and `bottom`, each joined left to right.
#let rows(top, bottom) = {
  for (i, it) in top.enumerate() { node((i, 0), it) }
  for (i, it) in bottom.enumerate() { node((i, 1), it) }
  for row in (0, 1) {
    for i in range(top.len() - 1) { edge((i, row), (i + 1, row), "->") }
  }
}
// An unlabelled vertical arrow in column `i`, up from the bottom row or
// down from the top row.
#let up(i) = edge((i, 1), (i, 0), "->")
#let down(i) = edge((i, 0), (i, 1), "->")

// Theorem 7.2.4: the extensions by the terms of the Frattini series.
#let extensions-square = cd(
  spacing: (12mm, 9mm),
  node-inset: 1mm,
  rows(
    ($1$, $G_n$, $G$, $G slash G_n$, $1$),
    ($1$, $H_n$, $H$, $H slash H_n$, $1$),
  ),
  up(1),
  up(2),
  up(3),
)

#let fundamental-square = cd(
  spacing: (5mm, 9mm),
  node-inset: 1mm,
  rows(
    (
      $H^1 (G slash G_n)$,
      $H^1 (G)$,
      $H^1 (G_n slash G_(n+1))$,
      $H^2 (G slash G_n)$,
      $H^2 (G)$,
    ),
    (
      $H^1 (H slash H_n)$,
      $H^1 (H)$,
      $H^1 (H_n slash H_(n+1))$,
      $H^2 (H slash H_n)$,
      $H^2 (H)$,
    ),
  ),
  ..range(5).map(down),
)

#let quotient-square = cd(
  spacing: (12mm, 9mm),
  node-inset: 1mm,
  rows(
    ($1$, $G_n slash G_(n+1)$, $G slash G_(n+1)$, $G slash G_n$, $1$),
    ($1$, $H_n slash H_(n+1)$, $H slash H_(n+1)$, $H slash H_n$, $1$),
  ),
  up(1),
  up(2),
  up(3),
)

// Theorem 7.2.6: the extensions by $U$ and by $V = P ∩ U$.
#let sylow-extensions = cd(
  spacing: (12mm, 9mm),
  node-inset: 1mm,
  rows(($U$, $G$, $G slash U$), ($V$, $P$, $P slash V$)),
  up(0),
  up(1),
  edge((2, 1), (2, 0), "->", $≅$, label-side: right),
)

#let sylow-fundamental = cd(
  spacing: (5mm, 9mm),
  node-inset: 1mm,
  rows(
    ($H^1 (G slash U)$, $H^1 (G)$, $H^1 (U)^G$, $H^2 (G slash U)$, $H^2 (G)$),
    ($H^1 (P slash V)$, $H^1 (P)$, $H^1 (V)^P$, $H^2 (P slash V)$, $H^2 (P)$),
  ),
  // Down the page, the right of an edge is the left of the figure.
  edge((0, 0), (0, 1), "->", $≅$, label-side: right),
  edge((1, 0), (1, 1), "->", $≅$, label-side: right),
  down(2),
  edge((3, 0), (3, 1), "->", $≅$, label-side: right),
  edge((4, 0), (4, 1), "->", $"mono"$, label-side: right),
)
