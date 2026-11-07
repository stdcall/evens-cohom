// The two diagrams of the proof of Lemma 5.3.2: the composite
// A''_(s+1) -> A_s -> B_s -> B_(s-1), and the square that extends the map
// one degree further.
#import "common.typ": cd
#import "@preview/fletcher:0.5.8": edge, node

#let induction-step = cd(
  spacing: (13mm, 9mm),
  node((0, 0), $A''_(s+1)$),
  node((0, 1), $A_s$),
  node((1, 1), $B_s$),
  node((1, 2), $B_(s-1)$),
  edge((0, 0), (0, 1), "->"),
  edge((0, 1), (1, 1), "->"),
  edge((1, 1), (1, 2), "->"),
)

#let extension-square = cd(
  spacing: (13mm, 9mm),
  node((0, 0), $A''_(s+1)$),
  node((1, 0), $B_(s+1)$),
  node((0, 1), $A_s$),
  node((1, 1), $B_s$),
  edge((0, 0), (1, 0), "->"),
  edge((0, 1), (1, 1), "->"),
  edge((0, 0), (0, 1), "->"),
  edge((1, 0), (1, 1), "->"),
)
