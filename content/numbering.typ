// The book's numbering. Chapters are numbered 1–10, their sections 1.1,
// 1.2, …; the two appendices stand outside the chapters.
//
// As in the book: theorems, propositions, lemmas and corollaries share one
// counter, restarted at each section, so after Proposition 4.2.2 comes
// Corollary 4.2.3. The exercises of a section have a counter of their own,
// also restarted at each section: Exercise 2.5.1 after Proposition 2.5.1.
// Numbered displays are counted by chapter: (1.1), (1.2), (2.1).
//
// Every number is counted; the printed number is its counted value, and a
// statement inserted in a section renumbers the following ones and every
// reference to them, while the semantic labels stay.
#let statement-counter = counter("statement")
#let exercise-counter = counter("exercise")
#let formula-counter = counter("formula")

// (chapter, section) at a location: the place of a statement and of an
// exercise.
#let place-key(location) = counter(heading).at(location).slice(0, 2)

// Called by the heading show rules of book-style.typ at a numbered heading.
#let restart-counters(level) = {
  if level <= 2 {
    statement-counter.update(0)
    exercise-counter.update(0)
  }
  if level <= 1 { formula-counter.update(0) }
}

// The full number of the object of `family` at `location`: (1, 2, 3) for
// Theorem 1.2.3, (1, 2, 1) for Exercise 1.2.1, (1, 1) for display (1.1).
#let object-number(family, location) = {
  let key = place-key(location)
  if family == "eq" {
    return (key.first(), formula-counter.at(location).first())
  }
  let own = if family == "exc" {
    exercise-counter.at(location).first()
  } else {
    statement-counter.at(location).first()
  }
  (..key, own)
}

// The record of a numbered object, left at its head: `(kind: "numbered",
// family, number)` with the shared label <numbered>. `display` is the
// printed number of an object not counted (a letter tag).
#let record(family, number: none, display: none) = context [#metadata((
  kind: "numbered",
  family: family,
  number: if number == none { object-number(family, here()) } else { number },
  display: display,
))<numbered>]

// The record of the object with this label; `none` if there is no such
// object.
#let numbered-record(target) = {
  if query(target).len() != 1 { return none }
  query(selector(<numbered>).within(target)).at(0, default: none)
}

// The number of the object of a record: (1, 2, 3), or the display.
#let record-number(record) = record.value.number
