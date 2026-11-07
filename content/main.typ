#set document(
  title: "The Cohomology of Groups",
  author: "Leonard Evens",
  date: none,
)
#import "book-style.typ": book-style
#import "statements.typ": new-paragraphs
#import "frontmatter/cover.typ": cover
#cover()
#show: book-style

// The preliminary leaves are counted in lower-case roman numerals as
// printed. The half-title leaf, pages i and ii, is not part of this
// edition; the count begins with the title page, iii.
#set page(numbering: "i")
#counter(page).update(3)
#import "frontmatter/title.typ": title-page
#title-page()
#import "frontmatter/publication.typ": publication-page
#publication-page()

// Preface v–ix; its last page is a recto, the verso x left blank.
#new-paragraphs(include "00-preface.typ")

// Contents xi–xii.
#heading(
  level: 1,
  numbering: none,
  outlined: false,
  bookmarked: true,
)[Contents]
#outline(title: none, depth: 2)

// The text, printed 1–159, begins on a recto.
#pagebreak(to: "even")
#set page(numbering: "1")
#counter(page).update(1)
#new-paragraphs(include "10-preliminaries.typ")
#new-paragraphs(include "20-explicit-resolutions.typ")
#new-paragraphs(include "30-products.typ")
#new-paragraphs(include "40-subgroups.typ")
#new-paragraphs(include "50-wreath.typ")
#new-paragraphs(include "60-norm.typ")
#new-paragraphs(include "70-spectral.typ")
#new-paragraphs(include "80-varieties.typ")
#new-paragraphs(include "90-stratification.typ")
#new-paragraphs(include "95-related.typ")

#include "80-references.typ"
#include "90-notation.typ"
#include "99-index.typ"
