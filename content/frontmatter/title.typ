// The title page, as printed: the title, the author, his department, and the
// publisher's imprint at the foot. Text is placed by its baseline, as the
// positions of the printed page are those of the baselines.
#let title-page() = page(margin: 0pt, header: none, footer: none)[
  #let line(dy, body) = place(
    top + left,
    dx: 0mm,
    dy: dy,
    block(width: 152mm, align(center, text(
      top-edge: "baseline",
      bottom-edge: "baseline",
      body,
    ))),
  )
  #line(23mm, text(size: 29pt)[The Cohomology])
  #line(34.4mm, text(size: 29pt)[of Groups])
  #line(59.7mm, text(size: 14pt)[LEONARD EVENS])
  #line(64.15mm, text(size: 9pt, style: "italic")[
    Department of Mathematics,])
  #line(67.95mm, text(size: 9pt, style: "italic")[
    Northwestern University, Illinois])
  #line(181.3mm, text(size: 10pt)[Oxford#h(1.1em)New York#h(1.1em)Tokyo])
  #line(187.45mm, text(size: 11.3pt, tracking: 0.015em)[CLARENDON PRESS])
  #line(191.95mm, text(size: 10.3pt)[1991])
]
