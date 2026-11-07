#import "equations.typ": aligned, display-line, last-row
#import "numbering.typ": (
  exercise-counter, formula-counter, object-number, place-key, record,
  statement-counter,
)

// Preserve paragraphs and native lists when attaching a statement head.
#let sequence = [].func()
// The end of a proof: a square after the last word, as printed.
#let proof-ending = [~#h(1em)$square$]
#let prepend-heading(body, head) = {
  if body.func() == sequence and body.children.len() > 0 {
    let first = body.children.position(it => (
      it.func() not in ([ ].func(), parbreak)
    ))
    if first == none { head + body } else {
      let attached = prepend-heading(body.children.at(first), head)
      let replacement = if attached.func() == sequence {
        attached.children
      } else {
        (attached,)
      }
      sequence((
        ..body.children.slice(0, first),
        ..replacement,
        ..body.children.slice(first + 1),
      ))
    }
  } else { head + body }
}
// Paragraphs as in the book. Typst indents a paragraph only after another
// paragraph; the book indents every new paragraph, also after a heading, a
// display, a list or a statement, while text continuing a sentence after a
// display stays flush left. In the source a new paragraph is a blank line:
// text after a block and a blank line gets the paragraph indent, text after
// a block without one continues the sentence. Applied to every chapter
// (main.typ) and to the bodies of statements and proofs.
#let paragraph-indent = 20pt
#let new-paragraphs(body) = {
  if body.func() != sequence { return body }
  let block-like(it) = (
    it.func()
      in (
        heading,
        block,
        enum,
        enum.item,
        list,
        list.item,
        terms,
        terms.item,
        table,
        grid,
        figure,
      )
      or (it.func() == math.equation and it.block)
  )
  let context-element = (context none).func()
  let out = ()
  let after-block = false
  let broken = false
  // A section head directly under a chapter head stands lower, as printed.
  let previous-head = none
  for child in body.children {
    let kind = child.func()
    if (
      kind == heading
        and child.at("depth", default: 1) == 2
        and (
          previous-head == 1
        )
    ) {
      child = block(above: 36.9pt, below: 17.5pt, sticky: true, child)
    }
    if kind == heading {
      previous-head = child.at("depth", default: 1)
    } else if kind not in ([ ].func(), parbreak, metadata) {
      previous-head = none
    }
    if kind == heading and child.at("depth", default: 1) <= 2 {
      after-block = false
      broken = false
    } else if block-like(child) {
      after-block = true
      broken = false
    } else if kind == parbreak {
      if after-block { broken = true }
    } else if kind not in ([ ].func(), metadata, context-element) {
      if after-block and broken {
        // A run-in head starts with its space above, which goes before the
        // indent: otherwise the indent would make a line of its own.
        let parts = if kind == sequence { child.children } else { () }
        if parts.len() > 0 and parts.first().func() == v {
          out.push(parts.first())
          child = sequence(parts.slice(1))
        }
        out.push(h(paragraph-indent))
      }
      after-block = false
      broken = false
    }
    // No line break between a word and the number after it, "Lemma 1.2",
    // as with a tie in TeX.
    if kind == ref and out.len() > 0 and out.last().func() == [ ].func() {
      out.at(-1) = sym.space.nobreak
    }
    out.push(child)
  }
  sequence(out)
}
#let keep-introduction(body) = {
  let block-like(it) = (
    it.func()
      in (
        enum,
        enum.item,
        list,
        list.item,
        terms,
        terms.item,
        table,
        grid,
        figure,
        block,
      )
      or (
        it.func() == math.equation and it.block
      )
  )
  if body.func() != sequence { return body }
  let children = body.children
  let end = children.position(block-like)
  if end == none or end == 0 { return body }
  let prefix = children.slice(0, end)
  let previous = prefix.rev().position(it => it.func() == parbreak)
  let start = if previous == none { 0 } else { end - previous }
  // Empty paragraph breaks immediately before a block are not the start
  // of a new introduction. Find its preceding nonempty paragraph.
  if start == end {
    let earlier = prefix
      .slice(0, -1)
      .rev()
      .position(it => it.func() == parbreak)
    start = if earlier == none { 0 } else { end - earlier - 1 }
  }
  // The kept paragraph is the first one of its block, where Typst does not
  // indent: a new paragraph after a paragraph gets its indent explicitly
  // (after a block, new-paragraphs has put it in already).
  let kept = sequence(children.slice(start, end))
  let block-like-before = (
    start >= 2 and block-like(children.at(start - 2))
  )
  if (
    start >= 1
      and children.at(start - 1).func() == parbreak
      and not block-like-before
  ) {
    kept = par(first-line-indent: (amount: paragraph-indent, all: true), kept)
  }
  sequence((
    ..children.slice(0, start),
    block(width: 100%, sticky: true, kept),
    ..children.slice(end),
  ))
}
// The head of a statement or a proof is indented like a new paragraph, as
// in the book. A block's first paragraph has no indent in Typst, so the
// first paragraph, up to its first display, list or paragraph break, is set
// as an explicit paragraph indented always (`all: true`); the rest follows
// the ordinary rule, and text continuing a sentence after a display stays
// flush left.
#let indent-first(body) = {
  // An explicit paragraph: inline content alone in a block is not one.
  let styled(it) = par(
    first-line-indent: (amount: paragraph-indent, all: true),
    it,
  )
  let breaks(it) = (
    it.func()
      in (
        parbreak,
        block,
        grid,
        table,
        figure,
        list,
        list.item,
        enum,
        enum.item,
        terms,
        terms.item,
      )
      or (it.func() == math.equation and it.block)
  )
  if body.func() == sequence and body.children.len() > 0 {
    let end = body.children.position(breaks)
    if end == none { styled(body) } else if end == 0 { body } else {
      sequence((
        styled(sequence(body.children.slice(0, end))),
        ..body.children.slice(end),
      ))
    }
  } else { styled(body) }
}
// The ending of a proof that closes with a multline display, read by the
// display for its last line.
#let multline-ending = state("multline-ending", none)
#let with-ending(body, ending) = {
  if (
    body.func() == block
      and body.has("label")
      and body.label == <display:multline>
  ) {
    multline-ending.update(ending) + body + multline-ending.update(none)
  } else if body.func() == enum.item {
    let finished = with-ending(body.body, ending)
    if body.has("number") { enum.item(body.number, finished) } else {
      enum.item(finished)
    }
  } else if body.func() == list.item {
    list.item(with-ending(body.body, ending))
  } else if body.func() == enum {
    let fields = body.fields()
    let children = fields.remove("children")
    let items = ()
    for (i, child) in children.enumerate() {
      let content = if i == children.len() - 1 {
        with-ending(child.body, ending)
      } else { child.body }
      items.push(if child.at("number", default: none) != none {
        enum.item(child.number, content)
      } else { enum.item(content) })
    }
    enum(..items, ..fields)
  } else if body.func() == math.equation and body.block {
    let numbered = (
      body.at("numbering", default: none) != none
        or (
          body.has("label") and str(body.label).starts-with("eq:")
        )
    )
    // The display keeps its own spacing, and the square stands on the
    // baseline of its line: the depth below it (an underbrace, a fraction)
    // is measured against a strut of known height.
    block(width: 100%, above: 14.5pt, below: 12.5pt, context {
      let strut = 10em.to-absolute()
      // Aligned lines stand on the lowest ink of the last line.
      let rows = aligned(body.body)
      let line = {
        set text(
          top-edge: if rows { "bounds" } else { "cap-height" },
          bottom-edge: if rows { "bounds" } else { "baseline" },
        )
        box(height: strut)
        display-line(if rows { last-row(body.body) } else { body.body })
      }
      let depth = measure(line).height - strut
      place(bottom + right, dy: -depth, ending)
      if numbered { pad(right: 1.6em, body) } else { body }
    })
  } else if body.func() == sequence and body.children.len() > 0 {
    let last = body
      .children
      .rev()
      .position(it => (
        it.func()
          not in (
            [ ].func(),
            parbreak,
          )
      ))
    if last == none { body + ending } else {
      let index = body.children.len() - last - 1
      sequence((
        ..body.children.slice(0, index),
        with-ending(body.children.at(index), ending),
        ..body.children.slice(index + 1),
      ))
    }
  } else { body + ending }
}
// Part labels "(a)", "(ii)" stay upright in an italic body. Mathematics is
// not text, so `$δ(a)$` keeps its italic letter.
#let upright-part-labels(italic, body) = {
  show regex("\((?:[a-h]|i{1,3}|iv|vi{0,3})\)"): set text(
    style: "normal",
  ) if italic
  body
}
// The space above and below a statement, a proof and an exercise: about
// half a line more than between two lines, as printed.
#let statement-space = 12pt
#let exercise-space = 15pt
// A numbered statement: "Lemma 1.8." in bold, the body in italic (a
// definition, an example and a remark upright). `name` precedes the kind,
// as in "Three Subgroup Lemma 3.2.": `#lemma(name: [Three Subgroup])[…]`.
#let statement(
  kind,
  family,
  body,
  name: none,
  title: none,
  italic: true,
  closed: false,
  above: statement-space,
) = block(
  width: 100%,
  breakable: true,
  above: above,
  below: statement-space,
  {
    set text(style: "italic") if italic
    // Bold words and part labels "(a)", "(ii)" in the italic text are
    // upright, as printed.
    show strong: set text(style: "normal")
    show: upright-part-labels.with(italic)
    // The head carries the step of the counter and the record, so that the
    // whole first paragraph is in the scope of its indent.
    let head = [#statement-counter.step()#context {
        record(family)
        let number = object-number(family, here()).map(str).join(".")
        text(weight: "bold", style: "normal")[#if name != none [#name ]#if (
            kind != none
          ) [#kind ]#number]
        if title != none { text(style: "normal")[ (#title)] }
        text(weight: "bold", style: "normal")[.]
        h(0.5em)
      }]
    let body = new-paragraphs(body)
    let body = if closed { with-ending(body, proof-ending) } else { body }
    keep-introduction(prepend-heading(body, head))
  },
)
#let definition(body, name: none, title: none) = statement(
  "Definition",
  "def",
  body,
  name: name,
  title: title,
  italic: false,
)
#let definitions(body, title: none) = statement(
  "Definitions",
  "def",
  body,
  title: title,
  italic: false,
)
#let theorem(body, name: none, title: none, closed: false) = statement(
  "Theorem",
  "th",
  body,
  name: name,
  title: title,
  closed: closed,
)
#let lemma(body, name: none, title: none, closed: false) = statement(
  "Lemma",
  "lem",
  body,
  name: name,
  title: title,
  closed: closed,
)
#let proposition(body, name: none, title: none, closed: false) = statement(
  "Proposition",
  "prop",
  body,
  name: name,
  title: title,
  closed: closed,
)
#let corollary(body, name: none, title: none, closed: false) = statement(
  "Corollary",
  "cor",
  body,
  name: name,
  title: title,
  closed: closed,
)
// "Hall–Witt Identity 3.1.": `#identity(name: [Hall–Witt])[…] <lem:…>`.
#let identity(body, name: none, title: none) = statement(
  "Identity",
  "lem",
  body,
  name: name,
  title: title,
)
#let example(body, title: none) = statement(
  "Example",
  "exm",
  body,
  title: title,
  italic: false,
)
#let examples(body, title: none) = statement(
  [Examples.],
  "exm",
  body,
  title: title,
  italic: false,
)
// A group of remarks: "Remarks. 6.3. …", then "6.4. …" for each next one.
#let remarks(body) = statement([Remarks.], "rem", body, italic: false)
// The next items of a group follow as paragraphs, without extra space: the
// negative spacing at the top takes back the space below the previous item.
// One block, so that a label after the call marks it.
#let continued(family, body) = block(
  width: 100%,
  breakable: true,
  above: 1.2em,
  {
    v(-(1.2em - 0.5em))
    statement(none, family, body, italic: false, above: 0em)
  },
)
#let remark-continued(body) = continued("rem", body)
// A group of examples: "Examples. 5.1. …" (`#examples`), then "5.2. …".
#let example-continued(body) = continued("exm", body)
#let convention(body) = statement("Convention", "rem", body)
#let remark(body, title: none) = statement(
  "Remark",
  "rem",
  body,
  title: title,
  italic: false,
)
// An unnumbered statement with its own head: "The Jordan Normal Form
// Theorem." with an italic body, `#named-theorem([The Jordan Normal Form
// Theorem])[…] <th:jordan-normal-form>`; "Example." and "Remark." upright.
#let uncounted-statement(head, family, body, italic: false) = block(
  width: 100%,
  breakable: true,
  above: statement-space,
  below: statement-space,
  {
    set text(style: "italic") if italic
    show: upright-part-labels.with(italic)
    keep-introduction((
      prepend-heading(
        new-paragraphs(body),
        text(weight: "bold", style: "normal")[#head.#h(0.5em)],
      )
    ))
  },
)
#let named-theorem(head, body) = uncounted-statement(
  head,
  "th",
  body,
  italic: true,
)
#let unnumbered-example(body) = uncounted-statement([Example], "exm", body)
#let unnumbered-remark(body) = uncounted-statement([Remark], "rem", body)
// "Remarks." with its text upright, `#remarks[…]`; a numbered remark of the
// book's counter is `#remark[…]`.
#let unnumbered-remarks(body) = uncounted-statement([Remarks], "rem", body)
// A bold run-in head of a paragraph, "Some basic definitions.": `#run-in[Some
// basic definitions.] The sets …`.
// The paragraph is set off by the space above a statement, as printed.
#let run-in(head) = (
  v(1.2em, weak: true) + text(weight: "bold", head) + h(0.5em)
)
#let append-ending = with-ending
#let proof(body, title: [Proof.], closed: true) = {
  let body = prepend-heading(
    new-paragraphs(body),
    text(weight: "bold", style: "normal")[#title ],
  )
  if closed { body = append-ending(body, proof-ending) }
  block(
    width: 100%,
    breakable: true,
    above: statement-space,
    below: statement-space,
    body,
  )
}
// "Exercises 1", the list closing a chapter, listed in the contents.
#let exercises = context heading(
  level: 2,
  numbering: none,
  [Exercises #place-key(here()).first()],
)
// An exercise: a paragraph of its own, "Exercise 2.3.1." in bold, the body
// upright, counted in its own series of the section, as printed.
// `closed: true` ends it with the square of a proof, where the exercise
// completes a proof, as printed.
#let exercise(body, closed: false) = block(
  width: 100%,
  breakable: true,
  above: exercise-space,
  below: exercise-space,
  {
    exercise-counter.step()
    let head = context {
      record("exc")
      let number = object-number("exc", here()).map(str).join(".")
      text(weight: "bold", style: "normal")[Exercise #number.#h(0.5em)]
    }
    let body = new-paragraphs(body)
    let body = if closed { with-ending(body, proof-ending) } else { body }
    prepend-heading(body, head)
  },
)
#let enum-path = state("enum-path", ())
#let enum-display-path = state("enum-display-path", ())
#let clause(body, parentheses: true) = block(
  width: 100%,
  above: 0pt,
  below: 0pt,
  breakable: true,
  [
    #context record(
      "part",
      number: enum-path.get(),
      display: if parentheses {
        "(" + enum-display-path.get().join(".") + ")"
      } else { enum-display-path.get().join(".") },
    )#body
  ],
)
#let enumerate-parts(it) = {
  if it.has("label") and it.label == <enumerated-parts> { return it }
  let fields = it.fields()
  let children = fields.remove("children")
  let _ = fields.remove("label", default: none)
  let n = if it.start == auto { 1 } else { it.start }
  let items = ()
  for child in children {
    let explicit = child.at("number", default: none)
    if explicit not in (none, auto) { n = explicit }
    let own = n
    let component = if type(it.numbering) == str {
      numbering(it.numbering, own).replace("(", "").replace(")", "").trim(".")
    } else { str(own) }
    items.push((number: own, component: component, body: child.body))
    n += 1
  }
  // As printed, a part is a paragraph of its own: its label "(a)" stands at
  // the paragraph indent, upright also in an italic statement, and the
  // text runs on and returns to the margin.
  let pattern = it.numbering
  let label(n) = text(
    style: "normal",
    if type(pattern) == str { numbering(pattern, n) } else { pattern(n) },
  )
  block(width: 100%, above: par.spacing, below: par.spacing, {
    let display(it) = it.func() == math.equation and it.block
    let ink(body) = if body.func() == sequence {
      body.children.filter(it => it.func() not in ([ ].func(), parbreak))
    } else { (body,) }
    for item in items {
      enum-path.update(path => path + (item.number,))
      enum-display-path.update(path => path + (item.component,))
      let parts = ink(item.body)
      block(
        width: 100%,
        above: if parts.len() > 0 and display(parts.first()) { 14.5pt } else {
          par.spacing
        },
        below: if parts.len() > 0 and display(parts.last()) { 12.5pt } else {
          par.spacing
        },
        breakable: true,
        indent-first(prepend-heading(
          new-paragraphs(item.body),
          [#label(item.number)#h(0.5em)],
        )),
      )
      enum-path.update(path => path.slice(0, -1))
      enum-display-path.update(path => path.slice(0, -1))
    }
  })
}
// The number of a display of several lines stands on its last line, as
// printed.
#let numbered-display(it) = math.equation(
  block: true,
  numbering: _ => context text(
    style: "normal",
  )[(#object-number("eq", here()).map(str).join("."))],
  number-align: end + if aligned(it.body) { bottom } else { horizon },
  [#formula-counter.step()#record("eq")#it.body],
)
#let tagged-equation(tag, body) = math.equation(
  block: true,
  numbering: _ => text(style: "normal")[(#tag)],
  number-align: end + horizon,
  [#record("eq", number: (tag,), display: tag)#body.body],
)
#let symbolic-equation = tagged-equation

// A line of a display that begins with + or −: the sign keeps its binary
// spacing, as after TeX's {}.
#let lead-binary(body) = {
  let first = if body.func() == [].func() and body.children.len() > 0 {
    body.children.first()
  } else { body }
  if first.func() == text and first.text in ("+", "−", "-") {
    math.class("normal", box()) + body
  } else { body }
}
// A display of several lines in the shape of AMS-TeX's multline, as
// printed: the first line at the left, the last at the right, 10 pt from
// the margins, the lines between centred. `#multline($…$, $…$)`.
// A proof ending after the display stands at the right margin on its last
// line, as printed.
#let multline(..lines) = {
  let rows = lines.pos()
  [#block(width: 100%, above: 14.5pt, below: 12.5pt, breakable: false, context {
    let ending = multline-ending.get()
    set par(first-line-indent: 0pt, justify: false)
    for (i, row) in rows.enumerate() {
      let last = i == rows.len() - 1
      let side = if i == 0 { left } else if last { right } else { center }
      let line = math.equation(
        block: false,
        supplement: [display],
        math.display(lead-binary(row.body)),
      )
      block(
        width: 100%,
        above: 6pt,
        below: 6pt,
        if last and ending != none {
          align(right, pad(left: 10pt, [#line#ending]))
        } else { align(side, pad(x: 10pt, line)) },
      )
    }
  })<display:multline>]
}
