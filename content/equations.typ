// Unnumbered displays use native inline-math line breaking in a
// centered paragraph. Display math style is retained; the chapter source
// contains the complete formula without inserted layout break points.
//
// A numbered display is centred between margins that leave room for its
// number on both sides. A formula too wide for that, but fitting beside
// the number, is set against the number's room instead of breaking; a
// still wider formula breaks into lines there.

// A formula of several aligned lines.
#let aligned(it) = (
  it.func() in (linebreak, $&$.body.func())
    or (it.has("children") and it.children.any(aligned))
    or (it.has("body") and type(it.body) == content and aligned(it.body))
)
#let holds-block(it) = (
  it.func() == block
    or (it.has("children") and it.children.any(holds-block))
    or (it.has("body") and type(it.body) == content and holds-block(it.body))
)
// A display set as a formula in a paragraph of its own; the supplement
// tells the rules for formulas in the text to leave it alone.
#let display-line(body) = math.equation(
  block: false,
  supplement: [display],
  math.display(body),
)
// The last of the aligned lines of a formula.
#let last-row(it) = {
  if it.has("children") {
    let children = it.children
    let breaks = range(children.len()).filter(i => (
      children.at(i).func() == linebreak
    ))
    if breaks.len() > 0 {
      return [].func()(children.slice(breaks.last() + 1))
    }
    for child in children.rev() {
      if aligned(child) { return last-row(child) }
    }
  }
  if it.has("body") and type(it.body) == content { return last-row(it.body) }
  it
}
#let fit-equation(it) = if (
  it.numbering != none and it.body.func() in (box, move)
) {
  it
} else if it.numbering != none and aligned(it.body) {
  // A numbered display of aligned lines: the number stands on the baseline
  // of the last line, as printed; the formula is centred like the others,
  // or set beside the number when it is too wide for that.
  layout(size => {
    let number = numbering(it.numbering, 1)
    let reserve = (measure(number).width + 0.8em).to-absolute()
    let natural = measure(display-line(it.body)).width
    let side = if natural <= size.width - 2 * reserve { reserve } else { 0pt }
    // The depth of the last line below its baseline (limits of a sum),
    // measured on that line alone against a strut of known height.
    let strut = 10em.to-absolute()
    let depth = measure({
      set text(top-edge: "bounds", bottom-edge: "bounds")
      box(height: strut) + display-line(last-row(it.body))
    }).height
    let room = size.width - side - reserve
    let factor = if natural > room { room / natural } else { 1 }
    block(width: 100%, above: 0.9em, below: 0.9em, grid(
      columns: (side, 1fr, reserve),
      align: (left, center + bottom, right + bottom),
      [],
      math.equation(block: true, numbering: none, it.body),
      move(
        dy: -(depth - strut) * factor,
        text(bottom-edge: "baseline", number),
      ),
    ))
  })
} else if it.numbering != none {
  layout(size => {
    let number = numbering(it.numbering, 1)
    let reserve = (measure(number).width + 0.8em).to-absolute()
    // A formula holding a block (a list of conditions) has no natural
    // width: it takes all the room beside the number.
    let natural = if holds-block(it.body) { float.inf * 1pt } else {
      measure(display-line(it.body)).width
    }
    let formula(width) = box(width: width, {
      set par(first-line-indent: 0pt, justify: false)
      // Lines of a formula broken in the paragraph keep clear of each
      // other's scripts; a formula on one line keeps its baseline edges.
      let broken = natural > width
      show math.equation: set text(
        top-edge: if broken or aligned(it.body) { "bounds" } else {
          "cap-height"
        },
        bottom-edge: if broken { "bounds" } else { "baseline" },
      )
      align(center, display-line(it.body))
    })
    let centred = size.width - 2 * reserve
    math.equation(
      block: true,
      numbering: it.numbering,
      number-align: it.number-align,
      if natural <= centred { formula(centred) } else {
        // The frame is as wide as the formula, so that the number is not
        // pushed below it.
        let width = calc.min(natural, size.width - reserve)
        move(dx: -reserve / 2, formula(width))
      },
    )
  })
} else {
  // A formula slightly wider than the text (the printed math font is
  // narrower) and a formula of aligned lines, which cannot break, are
  // scaled down to the measure; a much wider formula breaks into lines.
  layout(size => {
    let body = display-line(it.body)
    let natural = measure(body).width
    let factor = if natural > size.width { size.width / natural } else { 1 }
    let scaled = factor < 1 and (factor >= 0.92 or aligned(it.body))
    let broken = factor < 1 and not scaled
    block(width: 100%, above: 1em, below: 1em, align(center, {
      set par(first-line-indent: 0pt, justify: false)
      show math.equation: set text(
        top-edge: if broken or aligned(it.body) { "bounds" } else {
          "cap-height"
        },
        bottom-edge: if broken { "bounds" } else { "baseline" },
      )
      if scaled { scale(factor * 100%, reflow: true, body) } else { body }
    }))
  })
}
