// Commutative diagrams in the style of the book: small nodes, thin arrows
// that stop short of them, labels in script size as in TeX. Fletcher lays
// the diagram out; each file names
// its nodes and edges.
#import "@preview/fletcher:0.5.8": diagram, edge, node

// A diagram stands centred and clear of the text like a display.
// It is not broken across pages; do not wrap it in another block, which
// would take away this space.
#let cd(spacing: (7mm, 7mm), node-inset: 0.4mm, ..args) = block(
  above: 14.5pt,
  below: 12.5pt,
  breakable: false,
  width: 100%,
  align(center, {
    set text(top-edge: "bounds", bottom-edge: "bounds")
    stack(diagram(
      spacing: spacing,
      node-shape: rect,
      node-inset: node-inset,
      node-outset: 1.5pt,
      edge-stroke: 0.4pt,
      label-size: 0.7em,
      label-sep: 0.2em,
      ..args,
    ))
  }),
)
