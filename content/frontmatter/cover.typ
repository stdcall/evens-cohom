// The front cover: deep navy boards with the title and the publisher's name
// stamped in gold, a rule below the title. Positions are those of the cover
// photograph, on a grid of 651 x 1000 units over the 152 x 229 mm page; a
// line of lettering takes the size that gives it its width on the cover.
#let cover() = {
  let w = 152mm
  let h = 229mm
  let unit = w / 651
  let navy = rgb("142841")
  let gold = rgb("897456")

  // A line of lettering, its left edge and width given in cover units;
  // `dy` is the baseline.
  let lettering(x, width, body, dy, tracking: 0pt) = context {
    let probe = measure(text(
      font: "Libertinus Serif",
      size: 10pt,
      tracking: tracking,
      body,
    )).width
    let size = 10pt * (width * unit / probe)
    place(top + left, dx: x * unit, dy: dy * unit, text(
      font: "Libertinus Serif",
      size: size,
      tracking: tracking,
      fill: gold,
      top-edge: "baseline",
      bottom-edge: "baseline",
      body,
    ))
  }

  page(
    width: w,
    height: h,
    margin: 0pt,
    fill: navy,
    header: none,
    footer: none,
    numbering: none,
  )[
    #lettering(325 - 426 / 2, 426, [The Cohomology], 240)
    #lettering(325 - 246 / 2, 246, [of Groups], 294)
    #place(
      top + left,
      dx: 40 * unit,
      dy: 332 * unit,
      line(length: 567 * unit, stroke: 1.2pt + gold),
    )
    #lettering(325 - 209 / 2, 209, [LEONARD EVENS], 390, tracking: 0.32mm)
    #lettering(
      325 - 389 / 2,
      389,
      [OXFORD SCIENCE PUBLICATIONS],
      925,
      tracking: 0.18mm,
    )
  ]
}
