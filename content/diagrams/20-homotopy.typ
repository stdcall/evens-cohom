// The contracting homotopy of the resolution of a cyclic group: two copies
// of the complex, the upper one fed from the left as printed, with the
// vertical maps and the homotopies s_n going up from the lower copy.
#import "common.typ": cd
#import "@preview/fletcher:0.5.8": edge, node

#let homotopy-diagram = {
  // Column 0 is the open end on the left; then the terms of the complex.
  let terms = ($X_(n+1)$, $X_n$, $X_(n-1)$, $dots.c$, $X_1$, $X_0$, $k$, $0$)
  // The terms with a vertical map, and those with a homotopy from the
  // lower copy to the term on their left in the upper one.
  let vertical = (1, 2, 3, 5, 6, 7)
  let homotopy = (2, 3, 4, 5, 6, 7)
  cd(
    spacing: (5mm, 6mm),
    node-inset: 1mm,
    ..for (i, term) in terms.enumerate() {
      (node((i + 1, 0), term), node((i + 1, 1), term))
    },
    ..for row in (0, 1) {
      range(8).map(i => edge((i, row), (i + 1, row), "->"))
    },
    ..vertical.map(i => edge((i, 1), (i, 0), "->")),
    ..homotopy.map(i => edge((i, 1), (i - 1, 0), "->")),
  )
}
