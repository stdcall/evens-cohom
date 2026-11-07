#import "main-defs.typ": sidx

// Index data come from marks beside the defining passages.
// As in the printed index, punctuation and hyphens do not count:
// "p-group" sorts as "pgroup".
#let sort-key(value) = lower(value).replace(regex("[,’'.-]"), "")
#let index-target(mark) = {
  let target = mark.value.at("target", default: none)
  if target != none {
    let found = query(label(target))
    assert(
      found.len() == 1,
      message: "Missing or duplicate index target: " + target,
    )
    (location: found.first().location(), destination: label(target))
  } else {
    (location: mark.location(), destination: mark.location())
  }
}
#let page-locator(target) = box(context {
  let loc = target.location
  let pattern = loc.page-numbering()
  let folio = counter(page).at(loc)
  let shown = if pattern == none { str(folio.first()) } else {
    numbering(pattern, ..folio)
  }
  [#metadata((
    kind: "index-locator-mention",
    target: "index-locator",
    resolved: true,
    target-location: loc,
    description: shown,
  )) <index-locator-mark>]
  link(target.destination, shown)
})
#let locator(target) = box({
  page-locator(target)
  let end = target.at("end", default: none)
  if end != none and end.location.page() != target.location.page() {
    [–#page-locator(end)]
  }
})
#let last-page(target) = target.at("end", default: target).location.page()
#let add-page(targets, target) = {
  if targets.all(it => (
    it.location.page() != target.location.page()
      or last-page(it) != last-page(target)
  )) {
    targets.push(target)
  }
  targets
}
#let compact-targets(targets) = (
  targets
    .filter(target => {
      let page = target.location.page()
      (
        target.at("end", default: none) != none
          or not targets.any(other => {
            (
              other.at("end", default: none) != none
                and other.location.page() <= page
                and page <= last-page(other)
            )
          })
      )
    })
    .sorted(key: it => it.location.page())
)
// The subject index as printed: one flat entry a line ("abelian group,
// cohomology of 18"), a turned line indented, the letter groups set apart
// by a blank line; two columns that run on from page to page.
#let subject-index = context {
  set par(first-line-indent: 0pt, justify: false, spacing: 5.17pt)
  let entries = (:)
  let ranges = (:)
  for mark in query(<index-mark>) {
    let value = mark.value
    let target = index-target(mark)
    let range-state = value.at("range", default: none)
    let range-key = value.path.join("\u{1f}")
    if range-state == "start" {
      assert(
        not range-key in ranges,
        message: "Overlapping index range: " + range-key,
      )
      ranges.insert(range-key, target)
      target = none
    } else if range-state == "end" {
      assert(range-key in ranges, message: "Unopened index range: " + range-key)
      let start = ranges.remove(range-key)
      assert(
        start.location.page() <= target.location.page(),
        message: "Reversed index range: " + range-key,
      )
      target = start + (end: target)
    } else {
      assert(
        range-state == none,
        message: "Invalid index range: " + repr(range-state),
      )
    }
    for depth in range(1, value.path.len() + 1) {
      let path = value.path.slice(0, depth)
      let key = path.join("\u{1f}")
      let entry = entries.at(key, default: (
        path: path,
        display: none,
        targets: (),
        see: none,
        see-also: none,
        sort: none,
      ))
      if depth == value.path.len() {
        if value.at("display", default: none) != none {
          entry.display = value.display
        }
        if target != none and value.at("see", default: none) == none {
          entry.targets = add-page(entry.targets, target)
        }
        // A mark without these fields keeps those of an earlier mark.
        for field in ("see", "see-also", "sort") {
          if value.at(field, default: none) != none {
            entry.insert(field, value.at(field))
          }
        }
      }
      entries.insert(key, entry)
    }
  }
  assert(
    ranges.len() == 0,
    message: "Unclosed index ranges: " + repr(ranges.keys()),
  )
  let ordered = entries
    .values()
    .sorted(key: it => {
      range(1, it.path.len() + 1).map(depth => {
        let ancestor = entries.at(it.path.slice(0, depth).join("\u{1f}"))
        let key = ancestor.at("sort", default: none)
        if key == none { sort-key(it.path.at(depth - 1)) } else { key }
      })
    })
  let render(list) = {
    let initial = none
    for entry in list {
      // The letter group follows the sort key: "$n$-Ary" is under A.
      let head = entries.at(entry.path.first())
      let letter = upper(
        (
          if head.at("sort", default: none) == none {
            sort-key(entry.path.first())
          } else { head.sort }
        ).first(),
      )
      let new-group = initial != none and letter != initial
      initial = letter
      // A heading without pages stays with its first subentry.
      block(
        width: 100%,
        above: if new-group { 17.17pt } else { 5.17pt },
        below: 5.17pt,
        sticky: entry.targets.len() == 0 and entry.see == none,
        inset: (left: (entry.path.len() - 1) * 1.5em),
        par(hanging-indent: 1.5em)[
          #(
            if entry.display == none { entry.path.last() } else {
              entry.display
            }
          )#if (
            entry.targets.len() > 0 and entry.see == none
          ) [
            #(
              compact-targets(entry.targets).map(locator).join([, ])
            )]#if entry.see != none [; _see_ #entry.see]#if (
            entry.see-also != none
          ) [; _see also_ #entry.see-also]
        ],
      )
    }
  }
  v(16pt)
  columns(2, gutter: 1.6em, render(ordered))
}
// The list of symbols: the symbol and the pages of its marks, in the order
// of the marks' sort keys (the author's order: Latin letters, then Greek,
// operators by their letters).
#let symbol-index = context {
  let entries = (:)
  for mark in query(<symbol-index-mark>) {
    let value = mark.value
    let entry = entries.at(value.key, default: (
      symbol: value.symbol,
      desc: value.at("desc", default: none),
      colon: value.at("colon", default: true),
      sort: value.at("sort", default: none),
      targets: (),
    ))
    entry.targets = add-page(entry.targets, index-target(mark))
    if value.at("sort", default: none) != none { entry.sort = value.sort }
    // The printed table glosses the symbol before its page locators.
    if value.at("desc", default: none) != none {
      entry.desc = value.desc
      entry.colon = value.at("colon", default: true)
    }
    entries.insert(value.key, entry)
  }
  let ordered = entries
    .pairs()
    .sorted(key: ((key, it)) => if it.sort == none { key } else { it.sort })
    .map(((_, it)) => it)
  // As printed: the symbol, its gloss after a colon, the pages after a
  // space; a turned line indented; two columns.
  set par(first-line-indent: 0pt, justify: false, spacing: 5.17pt)
  let line(entry) = block(
    width: 100%,
    above: 5.17pt,
    below: 5.17pt,
    breakable: false,
    par(hanging-indent: 1.5em)[#entry.symbol#if entry.desc != none {
        if entry.colon [: ] else [ ]
        entry.desc
      } #compact-targets(entry.targets).map(locator).join([, ])],
  )
  v(16pt)
  columns(2, gutter: 1.6em, ordered.map(line).join())
}
// The index of names: "Higman G. viii, xi, 85", from the marks
// `#nidx("Higman G.")` at the mentions of a name; sorted by `sort`, or by
// the name.
#let name-index = context {
  set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
  let entries = (:)
  for mark in query(<name-index-mark>) {
    let value = mark.value
    let entry = entries.at(value.name, default: (
      name: value.name,
      sort: value.at("sort", default: none),
      targets: (),
    ))
    entry.targets = add-page(entry.targets, index-target(mark))
    if value.at("sort", default: none) != none { entry.sort = value.sort }
    entries.insert(value.name, entry)
  }
  let ordered = entries
    .values()
    .sorted(key: it => sort-key(if it.sort == none { it.name } else {
      it.sort
    }))
  for entry in ordered {
    block(width: 100%, above: 0pt, below: 0.45em, par(hanging-indent: 1.5em)[
      #entry.name.replace("'", "’")#h(0.6em)#(
        compact-targets(entry.targets).map(locator).join([, ])
      )
    ])
  }
}
