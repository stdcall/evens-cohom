# Checks

`just check` runs the source lint, the tests of the built book, and builds
the list of corrections. `just build` compiles the PDF and validates it.

- `scripts/lint_typst.py`: the sources (T000–T099): line length, labels,
  native references, no layout in chapter files, the evaluated document.
- `checks/tests/test_project.py`: page labels are those of the printed book;
  every bookmark is `[page /XYZ left top null]`, so a jump keeps the zoom;
  the corrections journal has the required fields and every entry is printed
  in the corrections sheet.
- `scripts/build.py`: every font of the PDF is bundled in `assets/fonts`, no
  glyph is missing, the outline and the links are checked.
- `scripts/check_prose.py`: an advisory prose check with Harper; the
  dictionary is `harper-dictionary.txt`.

- `checks/tests/test_layout.py`: small documents in the book's style:
  numbering and references, run-in parts, the end-of-proof square, paragraph
  indents, the chapter head and right-hand chapter openings.
- `checks/tests/test_bibliography.py`: the printed descriptions, labels and
  DOI links are generated from `references.bib`; the page lists link only to
  citations.

Exact computations live in `checks/sage/` (`just check-sage`, SageMath
10.9; each script prints `ok <scope>: N checks` and fails on a false check).
Every script names in its docstring the printed page and our label of each
statement it checks, and what it does not establish: a computation covers the
groups and degrees it names, not the general statement.

- `ch1-6.py`: cyclic groups and their special resolution (minimality,
  $|G| H^n = 0$), the bar resolution and group extensions, the
  Golod–Shafarevich argument on all groups of order $2^(<=5)$, $3^(<=4)$,
  $5^(<=3)$, $7^(<=2)$ and the inequality for orders 64 and 243, Poincaré
  series of elementary abelian groups, the cyclic diagonal and cup products,
  Bocksteins, Witt vectors, cohomology rings of small abelian groups, Swan's
  theorem on small groups, wreath products and Nakaoka's theorem additively,
  Proposition 6.3.1 at chain level, facts used for Serre's theorem.
- `ch7-10.py`: the Example of Section 7.3 for $p = 3, 5, 7$ (dimensions,
  restrictions, the weights of the automorphism, every relation of p. 84,
  the ring $E_∞$ through degree $4p - 4$, the case $i + j = 2p - 1$),
  and small checks of Chapters 8–10 (Corollaries 8.3.3, 9.1.2, Theorem 8.4.3,
  Duflot's theorem, depth).
- `ch7-10-hap.py` (needs the GAP package HAP; skipped without it):
  Exercise 7.3.3(b), the groups of Alperin and Atiyah, additively for
  $n <= 10$, and the integral facts on p. 85.

## Lean

`checks/lean/` is a Lake project (package `EvensCohomology`; Lean and mathlib
pinned in `lean-toolchain`, `lakefile.toml` and `lake-manifest.json`) with
formalizations of a few important bounded steps, one file per claim. The
header of each file names the place in the book (printed page and our
label), maps the book's notation to the Lean variables, says where each
hypothesis comes from and what is not covered.

- `GolodShafarevichBound.lean`: the numerical core of Theorem 2.4.1 — from
  the dimension equality and the inequalities of the proof, with
  $1 <= d <= r$, $d^2 < 4r$; and $r >= d$ from the dimension count.
- `MetacyclicWeights.lean`: the weight argument of the Example of
  Section 7.3 as corrected ($phi(a) = a^r$, $r$ a primitive root): the
  weights separate except for $i + j = 2p - 1$, so $c = 0$, and $d = e = 0$
  outside that case; with the printed $phi(a) = a^2$ they coincide for
  $p = 7$, $i + j = 10$.
- `NormElementaryProduct.lean`: $product_(i=0)^(p-1) (eta - i xi) =
  eta^p - xi^(p-1) eta$ in every commutative ring of characteristic $p$
  (Proposition 6.3.1, Corollary 6.3.2).

`lean-proofs.json` records for each file its declarations, the claim, its
limits and the labels of the checked passages (`passages`); when such a
passage or proof changes, review their correspondence. `just test`
(`checks/tests/test_lean.py`) checks, without compiling, that these labels
exist in `content/` and that every listed file and declaration exists.
`just check-lean` (`lean/check_axioms.py`) compiles every file and rejects
errors, warnings and `sorry`; only the axioms `propext`, `Classical.choice`
and `Quot.sound` are allowed. By default it runs in `checks/lean` after
`lake build` there, as the `lean` job of CI does; with `LEAN_MATHLIB` (or
`--mathlib`) set to a prebuilt mathlib checkout of the pinned commit it
compiles there, building and fetching nothing.
