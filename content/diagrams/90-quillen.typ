// The diagrams of Chapter 9: the restriction maps of a subgroup and of a
// conjugate (printed p. 109), the towers of rings (p. 113), the (vertex,
// source) square (p. 114) and the three diagrams of Appendix 2 (pp. 129–130).
#import "common.typ": cd
#import "../main-defs.typ": Id
#import "@preview/fletcher:0.5.8": edge, node

// Arrow labels are set in the script size, as printed.
#let label-size = 0.7em

// H(G) restricts to H(F) and to H(E); both map on to H(g F g^(-1)).
#let restriction-square = cd(
  spacing: (4mm, 5mm),
  node((1, 0), $H(G)$),
  node((0, 2), $H(F)$),
  node((2, 1), $H(E)$),
  node((2, 2), $H(g F g^(-1))$),
  edge((1, 0), (0, 2), "->"),
  edge((1, 0), (2, 1), "->"),
  edge((0, 2), (2, 2), "->"),
  edge((2, 1), (2, 2), "->"),
)

// Two towers of rings (printed p. 113), set as a table of formulas: the
// rings of a column are left-aligned, a cup sign between two rows says that
// the lower ring is contained in the upper one, and the middle row ends with
// an equality. Like a diagram of common.typ, it stands centred and clear of
// the text as a display.
#let ring-towers = {
  let contained = grid.cell(align: center, $union$)
  block(
    above: 14.5pt,
    below: 12.5pt,
    breakable: false,
    width: 100%,
    align(center, grid(
      columns: 5,
      column-gutter: 0.5em,
      row-gutter: 0.6em,
      align: left + bottom,
      $S(E^*)$, $arrow.r.hook$, $S(E^*)[epsilon_E^(-1)]$, [], [],
      contained, [], contained, [], [],
      $S(E^*)^W$,
      $arrow.r.hook$,
      $S(E^*)[epsilon_E^(-1)]^W$,
      $=$,
      $S(E^*)^W [epsilon_E^(-1)]$,

      contained, [], contained, [], [],
      $R_(G -> E)$, $arrow.r.hook$, $R_(G -> E)[epsilon_E^(-q)]$, [], [],
    )),
  )
}

// The (vertex, source) square of Proposition 9.1.6: g E g^(-1) lies in E'
// and maps to E; both E' and E map to G.
#let vertex-source = cd(
  spacing: (7mm, 5mm),
  node((1, 0), $G$),
  node((0, 1), $E'$),
  node((0, 2), $g E g^(-1)$),
  node((1, 2), $E$),
  edge((0, 1), (1, 0), "->"),
  edge((1, 2), (1, 0), "->"),
  edge((0, 2), (0, 1), "->"),
  edge((0, 2), (1, 2), "->"),
)

// The cup product commutes with the connecting homomorphism up to the sign
// (-1)^q (printed p. 129); the left column is the cup product into
// H^(q+r)(G, M'').
#let yoneda-square = cd(
  spacing: (14mm, 10mm),
  label-size: label-size,
  node((0, 0), $H^q (G, k) ⊗ H^r (G, M'')$),
  node((1, 0), $H^q (G, k) ⊗ H^(r+1) (G, M)$),
  node((0, 1), $H^(q+r) (G, M'')$),
  node((1, 1), $H^(q+r+1) (G, M)$),
  edge((0, 0), (1, 0), $(-1)^q delta$, "->", label-side: left),
  edge((0, 1), (1, 1), $delta$, "->", label-side: left),
  edge((0, 0), (0, 1), "->"),
  edge((1, 0), (1, 1), "->"),
)

// The square of groups (printed p. 130): the diagonal Delta and the
// projection Id x triv; the bottom arrow is unlabelled.
#let yoneda-groups = cd(
  spacing: (12mm, 9mm),
  label-size: label-size,
  node((0, 0), $G times G$),
  node((1, 0), $G$),
  node((0, 1), $G times 1$),
  node((1, 1), $G$),
  edge((1, 0), (0, 0), $Delta$, "->", label-side: right),
  edge((0, 0), (0, 1), $Id times "triv"$, "->", label-side: right),
  edge((1, 0), (1, 1), $Id$, "->", label-side: left),
  edge((1, 1), (0, 1), "->"),
)

// The cohomology ladder induced by the square of groups (printed p. 130):
// the left vertical map is an isomorphism, the others are unlabelled.
#let yoneda-ladder = cd(
  spacing: (9mm, 9mm),
  label-size: label-size,
  node((0, 0), $H^q (G, k) ⊗ H^0 (G, M)$),
  node((1, 0), $H^q (G times G, k ⊗ M)$),
  node((2, 0), $H^q (G, M)$),
  node((0, 1), $H^q (G, k) ⊗ H^0 (1, M^G)$),
  node((1, 1), $H^q (G times 1, k ⊗ M^G)$),
  node((2, 1), $H^q (G, M^G)$),
  edge((0, 0), (1, 0), $times$, "->", label-side: left),
  edge((1, 0), (2, 0), $Delta^*$, "->", label-side: left),
  edge((0, 1), (1, 1), "->"),
  edge((1, 1), (2, 1), "->"),
  edge((0, 1), (0, 0), $≅$, "->", label-side: left),
  edge((1, 1), (1, 0), "->"),
  edge((2, 1), (2, 0), "->"),
)
