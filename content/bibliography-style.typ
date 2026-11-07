// The printed descriptions of the works of the bibliography come from
// references.bib: the `annotation` of each record is the template of its
// description, with the punctuation of the book. {title}, {journal},
// {volume}, {pages}, … print the fields of the record; {Key.field} prints a
// field of a part named in `related` (a translation); {editor:given-first}
// prints names as "J. W. S. Cassels"; {label} prints the year of the work
// with its letter, {language} the printed note of the language, "in
// Russian". In the template and the fields _…_ is italic, *…* bold, $…$
// mathematics. {journal} prints the abbreviation of the book, `userb`, where
// it differs from the confirmed `shortjournal`. The list is alphabetical by
// author and year, as printed; a work is cited in the text by its label,
// `@bib:Brown1982`, which prints its year.
#import "bibliography-data.typ": bibliography-data

// Plain text takes typographic apostrophes; mathematics keeps its primes.
#let rich-bib-text(value) = {
  let chars = value.clusters()
  let position = 0
  let plain = ""
  let out = ()
  while position < chars.len() {
    let delimiter = chars.at(position)
    if delimiter in ("$", "_", "*") {
      out.push(plain.replace("'", "’"))
      plain = ""
      let end = position + 1
      let math = false
      while end < chars.len() {
        let c = chars.at(end)
        if c == delimiter and (delimiter == "$" or not math) { break }
        if c == "$" { math = not math }
        end += 1
      }
      assert(end < chars.len(), message: "Unclosed bibliography markup")
      let inner = chars.slice(position + 1, end).join()
      if delimiter == "_" {
        out.push(emph(rich-bib-text(inner)))
      } else if delimiter == "*" {
        out.push(strong(rich-bib-text(inner)))
      } else {
        out.push(eval("$" + inner + "$", mode: "markup"))
      }
      position = end + 1
    } else {
      plain += delimiter
      position += 1
    }
  }
  out.push(plain.replace("'", "’"))
  out.join()
}

// "Alperin, J. L." keeps its comma, the initials set close; given first,
// "J. W. S. Cassels", the surname is not left alone at a line end.
#let bib-name(name, given-first: false) = {
  let parts = name.trim().split(", ")
  if given-first and parts.len() > 1 {
    (
      parts.slice(1).join(", ").replace(". ", ".\u{202F}")
        + "\u{A0}"
        + parts.first()
    )
  } else { parts.join(", ").replace(". ", ".\u{202F}") }
}

// "Alperin, J. L. and Evens, L."; three names take a comma before "and", as
// printed.
#let bib-names(value, given-first: false) = {
  let names = value
    .split(" and ")
    .map(name => bib-name(
      name,
      given-first: given-first,
    ))
  if names.len() == 1 { names.first() } else if names.len() == 2 {
    names.join(" and ")
  } else { names.slice(0, -1).join(", ") + ", and " + names.last() }
}

// The parts of compound records (a translation): they print inside the
// record that names them and take no label of their own.
#let bib-components = {
  bibliography-data
    .values()
    .map(entry => entry.at("related", default: "").split(","))
    .flatten()
    .filter(key => key != "")
}

// The surnames that a citation names: "Serre, J. P." and "Serre, J.-P." are
// both Serre.
#let bib-surnames(entry) = {
  entry
    .at("author", default: entry.at("editor", default: ""))
    .split(" and ")
    .map(name => name.split(",").first().trim())
}

// The label of every work in citations and in its description: the year,
// and a letter where several works of the same surnames share a year, given
// in the order of their keys (Quillen1971a, Quillen1971b, Quillen1971c print
// 1971a, 1971b, 1971c). A work not yet published prints its pubstate.
#let bib-labels = {
  let groups = (:)
  for (key, entry) in bibliography-data {
    if key in bib-components or "year" not in entry { continue }
    let group = bib-surnames(entry).join("; ") + " " + entry.year
    groups.insert(group, groups.at(group, default: ()) + (key,))
  }
  let labels = (:)
  for (key, entry) in bibliography-data {
    labels.insert(key, if "year" not in entry {
      entry.at("pubstate", default: "n.d.").replace("inpress", "in press")
    } else if key in bib-components { entry.year } else {
      let peers = groups.at(bib-surnames(entry).join("; ") + " " + entry.year)
      if peers.len() < 2 { entry.year } else {
        let letter = peers.sorted().position(k => k == key)
        entry.year + "abcdefghij".clusters().at(letter)
      }
    })
  }
  labels
}
#let bib-label(key) = bib-labels.at(key)

// A field of a record as the description prints it.
#let bib-field(key, field, format) = {
  let entry = bibliography-data.at(key)
  if field == "journal" {
    entry.at("userb", default: entry.at(
      "shortjournal",
      default: entry.journal,
    ))
  } else if field in ("author", "editor", "translator") {
    bib-names(entry.at(field), given-first: format == "given-first")
  } else if field == "label" {
    bib-label(key)
  } else if field == "language" {
    "in " + upper(entry.language.first()) + entry.language.slice(1)
  } else {
    assert(field in entry, message: "No field " + field + " in " + key)
    entry.at(field)
  }
}

// The description of a record, its template filled from the .bib data.
#let bib-text(key) = {
  let entry = bibliography-data.at(key)
  let template = entry
    .annotation
    .split("\"")
    .enumerate()
    .map(pair => {
      let (i, part) = pair
      if i == 0 { part } else {
        (if calc.odd(i) { "“" } else { "”" }) + part
      }
    })
    .join()
  let position = 0
  let rendered = ""
  let period = false
  for match in template.matches(regex("\\{([^{}]+)\\}")) {
    let chunk = template.slice(position, match.start)
    if period and chunk.starts-with(".") { chunk = chunk.slice(1) }
    rendered += chunk
    let (token, ..format) = match.captures.first().split(":")
    let source = key
    let field = token
    if token.contains(".") {
      (source, field) = token.split(".")
      assert(
        source in entry.at("related", default: "").split(","),
        message: "Template of " + key + " names an unrelated record",
      )
    }
    let value = bib-field(source, field, format.at(0, default: none))
    rendered += value
    period = value.ends-with(".")
    position = match.end
  }
  let chunk = template.slice(position)
  if period and chunk.starts-with(".") { chunk = chunk.slice(1) }
  rendered += chunk
  rich-bib-text(rendered)
}

// The pages of our edition on which the work is cited, computed from the
// citations (main-defs.typ marks each with <bibliography-mention>; the
// bibliography itself makes none): " [vi, 27]". Ordered and unique by the
// physical page, each printed with the folio of its own numbering, roman or
// arabic, and linked to its citation with some room above.
#let bib-mentions(key) = query(<bibliography-mention>).filter(it => (
  it.value.at("target", default: none) == "bib:" + key
))

// The page of the n-th citation of the work. It records its link for the
// check of the built PDF; the context depends on the key and the number
// only, so that its own position settles with the layout.
#let bib-backlink(key, n) = context {
  let loc = bib-mentions(key).at(n).location()
  let pattern = loc.page-numbering()
  let folio = counter(page).at(loc)
  let label = if pattern == none { str(folio.first()) } else {
    numbering(pattern, ..folio)
  }
  let position = loc.position()
  let destination = (
    page: position.page,
    x: position.x,
    y: calc.max(0pt, position.y - 8pt),
  )
  metadata((
    kind: "page-reference",
    resolved: true,
    target: "bib-mention:" + key,
    position: here().position(),
    target-position: position,
    // Typst adds 10pt above the destination as well.
    destination-offset-pt: 18,
    description: label,
  ))
  link(destination, label)
}

#let bib-backlinks(key) = context {
  let pages = bib-mentions(key).map(it => it.location().page())
  let shown = range(pages.len())
    .filter(n => pages.position(p => p == pages.at(n)) == n)
    .map(n => box(bib-backlink(key, n)))
  if shown.len() > 0 {
    [ #text(size: 9pt)[\[#shown.join(", ")\]]]
  }
}

// The DOI of the record and of its parts follows the description; a part
// names itself by its `userc`. A line may break before a slash or a hyphen
// of the DOI, as in a URL (an empty box is a break opportunity that adds no
// character to the text).
#let bib-doi(key) = {
  let entry = bibliography-data.at(key)
  let parts = entry.at("related", default: "").split(",").filter(k => k != "")
  for source in (key,) + parts {
    let record = bibliography-data.at(source)
    if record.at("doi", default: "") != "" {
      let part = if source != key and "userc" in record {
        " (" + record.userc + ")"
      } else { "" }
      let shown = record
        .doi
        .clusters()
        .map(c => if c in ("/", "-") { [#box()#c] } else { c })
        .join()
      [
        #text(size: 9pt)[\[#link(
            "https://doi.org/" + record.doi,
          )[DOI#part: #shown]\]]]
    }
  }
}

#let bib-description(key, editorial: false) = {
  bib-text(key)
  bib-doi(key)
  bib-backlinks(key)
}

// A record is a paragraph with a hanging indent, as in the book; its label
// is the target of the citations in the text.
#let bib-item(key, editorial: false) = block(
  width: 100%,
  above: 0.8em,
  below: 0.8em,
  breakable: true,
  par(hanging-indent: 1.4em, first-line-indent: 0pt)[
    #bib-description(key, editorial: editorial)
  ],
)
