// Exercise 3.4.1: the short exact sequences of the Witt vectors of length 2
// over F_p and over k, with the maps between them induced by F_p -> k.
#import "common.typ": cd
#import "../main-defs.typ": FF
#import "@preview/fletcher:0.5.8": edge, node

#let witt-ladder = cd(
  node((0, 0), $0$),
  node((1, 0), $FF_p$),
  node((2, 0), $W_2 (FF_p)$),
  node((3, 0), $FF_p$),
  node((4, 0), $0$),
  node((0, 1), $0$),
  node((1, 1), $k$),
  node((2, 1), $W_2 (k)$),
  node((3, 1), $k$),
  node((4, 1), $0$),
  edge((0, 0), (1, 0), "->"),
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
