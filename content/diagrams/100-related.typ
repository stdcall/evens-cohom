// The diagrams of Chapter 10: the tower and the square of the tensor product
// theorem (printed pp. 131-132), the pushouts of Carlson's construction
// (pp. 133-135) and the subgroups of Lemma 10.2.2 (p. 139).
#import "common.typ": cd
#import "../main-defs.typ": Coker
#import "@preview/fletcher:0.5.8": edge, node

// Arrow labels are set in the script size, as printed; the nodes keep the
// arrows clear of their subscripts.
#let label-size = 0.7em
#let node-inset = 1mm

// The maps induced by the diagonal and by the projections, labelled on the
// left.
#let variety-tower = cd(
  spacing: (7mm, 8mm),
  node-inset: node-inset,
  label-size: label-size,
  node((0, 0), $X_G$),
  node((0, 1), $X_(G times G)$),
  node((0, 2), $X_G times X_G$),
  edge((0, 0), (0, 1), $iota$, "->", label-side: right),
  edge((0, 1), (0, 2), $mu$, "->", label-side: right),
)

// Points and varieties: the horizontal maps unlabelled, $tilde(mu)$ on the
// left, $mu$ on the right.
#let omega-square = cd(
  spacing: (14mm, 8mm),
  node-inset: node-inset,
  label-size: label-size,
  node((0, 0), $Omega_(G times H)$),
  node((1, 0), $X_(G times H)$),
  node((0, 1), $Omega_G times Omega_H$),
  node((1, 1), $X_G times X_H$),
  edge((0, 0), (1, 0), "->"),
  edge((0, 1), (1, 1), "->"),
  edge((0, 0), (0, 1), $tilde(mu)$, "->", label-side: right),
  edge((1, 0), (1, 1), $mu$, "->", label-side: left),
)

// The pushout defining $M$ in the proof of Theorem 10.1.3.
#let pushout-a = cd(
  spacing: (14mm, 9mm),
  node-inset: node-inset,
  label-size: label-size,
  node((0, 0), $X_n$),
  node((1, 0), $X_(n-1)$),
  node((0, 1), $k$),
  node((1, 1), $M$),
  edge((0, 0), (1, 0), $d_n$, "->"),
  edge((0, 1), (1, 1), "->"),
  edge((0, 0), (0, 1), $f$, "->", label-side: right),
  edge((1, 0), (1, 1), "->"),
)

// The pushout $M'$ for the cyclic group $U$.
#let pushout-b = cd(
  spacing: (12mm, 9mm),
  node-inset: node-inset,
  label-size: label-size,
  node((0, 0), $k U$),
  node((1, 0), $k U$),
  node((0, 1), $k$),
  node((1, 1), $M'$),
  edge((0, 0), (1, 0), $T$, "->"),
  edge((0, 1), (1, 1), "->"),
  edge((0, 0), (0, 1), $f'$, "->", label-side: right),
  edge((1, 0), (1, 1), "->"),
)

// Exercise 10.1.1(a): exact rows, the vertical maps $f$, an unlabelled one
// and the identity of $Coker d_n$ marked "=" on the left.
#let exercise-ladder = cd(
  spacing: (13mm, 9mm),
  node-inset: node-inset,
  label-size: label-size,
  node((0, 0), $dots.h$),
  node((1, 0), $X_n$),
  node((2, 0), $X_(n-1)$),
  node((3, 0), $Coker d_n$),
  node((4, 0), $0$),
  node((0, 1), $0$),
  node((1, 1), $k$),
  node((2, 1), $M$),
  node((3, 1), $Coker d_n$),
  node((4, 1), $0$),
  edge((0, 0), (1, 0), "->"),
  edge((1, 0), (2, 0), $d_n$, "->"),
  edge((2, 0), (3, 0), "->"),
  edge((3, 0), (4, 0), "->"),
  edge((0, 1), (1, 1), "->"),
  edge((1, 1), (2, 1), "->"),
  edge((2, 1), (3, 1), "->"),
  edge((3, 1), (4, 1), "->"),
  edge((1, 0), (1, 1), $f$, "->", label-side: right),
  edge((2, 0), (2, 1), "->"),
  edge((3, 0), (3, 1), $=$, "->", label-side: right),
)

// The pushout extended to an exact bottom row: arrows under $X_n$ and
// $X_(n-1)$, double lines under $X_(n-2)$, $X_0$ and $k$.
#let extended-ladder = cd(
  spacing: (5mm, 6.5mm),
  node-inset: node-inset,
  node((0, 0), $dots.h$),
  node((1, 0), $X_n$),
  node((2, 0), $X_(n-1)$),
  node((3, 0), $X_(n-2)$),
  node((4, 0), $dots.c$),
  node((5, 0), $X_0$),
  node((6, 0), $k$),
  node((7, 0), $0$),
  node((0, 1), $0$),
  node((1, 1), $k$),
  node((2, 1), $M$),
  node((3, 1), $X_(n-2)$),
  node((4, 1), $dots.c$),
  node((5, 1), $X_0$),
  node((6, 1), $k$),
  node((7, 1), $0$),
  ..range(7).map(i => edge((i, 0), (i + 1, 0), "->")),
  ..range(7).map(i => edge((i, 1), (i + 1, 1), "->")),
  edge((1, 0), (1, 1), "->"),
  edge((2, 0), (2, 1), "->"),
  edge((3, 0), (3, 1), "="),
  edge((5, 0), (5, 1), "="),
  edge((6, 0), (6, 1), "="),
)

// The subgroups in the proof of Lemma 10.2.2, each arrow pointing to the
// larger group.
#let subgroup-diamond = cd(
  spacing: (2mm, 3mm),
  node-inset: node-inset,
  node((1, 0), $G$),
  node((0, 1), $g H g^(-1)$),
  node((2, 1), $P$),
  node((1, 2), $g H g^(-1) ∩ P$),
  edge((0, 1), (1, 0), "->"),
  edge((2, 1), (1, 0), "->"),
  edge((1, 2), (0, 1), "->"),
  edge((1, 2), (2, 1), "->"),
)
