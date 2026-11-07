"""Compile small documents with the book's style and check its layout rules:
numbering and references, the run-in parts, the end of a proof, paragraph
indents, the chapter head, right-hand chapter openings and blank pages."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

import fitz

ROOT = Path(__file__).resolve().parents[2]

PREAMBLE = (
    '#import "/content/book-style.typ": book-style\n'
    '#import "/content/statements.typ": *\n'
    '#import "/content/main-defs.typ": *\n'
    '#show: book-style\n'
    '#set page(numbering: "1")\n'
)


class Layout(unittest.TestCase):
    def compile(self, body):
        with tempfile.TemporaryDirectory(prefix='evens-layout-',
                                         dir='/tmp') as tmp:
            root = Path(tmp)
            shutil.copytree(ROOT / 'content', root / 'content')
            shutil.copytree(ROOT / 'assets/fonts', root / 'assets/fonts')
            for name in ('references.bib', 'editorial.bib'):
                shutil.copyfile(ROOT / name, root / name)
            (root / 'sample.typ').write_text(PREAMBLE + body)
            result = subprocess.run([
                'typst', 'compile', '--root', str(root),
                '--ignore-system-fonts', '--font-path',
                str(root / 'assets/fonts'), '--input', 'stage=draft',
                str(root / 'sample.typ'), str(root / 'out.pdf')],
                text=True, capture_output=True)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertEqual(result.stderr, '')
            with fitz.open(root / 'out.pdf') as doc:
                return [(page.get_text('words'), page.get_text(),
                         page.get_drawings()) for page in doc]

    def test_numbering_and_references(self):
        pages = self.compile(
            '#counter(heading).update((1,))\n'
            '#new-paragraphs[\n'
            '= Chapter <ch:two>\n'
            '== First <sec:first>\n'
            '#lemma[B.] <lem:b>\n\n'
            '#exercise[E.] <exc:e>\n\n'
            '#theorem(title: [Name])[C.] <th:c>\n\n'
            '$ x = y $ <eq:x>\n'
            '== Second <sec:second>\n'
            '#corollary[D.] <cor:d>\n\n'
            'See Theorem~@th:c, Exercise~@exc:e, Corollary~@cor:d, '
            'Section~@sec:second, Chapter~@ch:two and @eq:x.\n]\n')
        joined = ' '.join(' '.join(t.replace('\xad\n', '').split())
                          for _, t, _ in pages)
        for printed in ('Lemma 2.1.1.', 'Exercise 2.1.1.',
                        'Theorem 2.1.2 (Name).', 'Corollary 2.2.1.',
                        '(2.1)'):
            self.assertIn(printed, joined)
        self.assertIn('Theorem 2.1.2, Exercise 2.1.1, Corollary 2.2.1, '
                      'Section 2.2, Chapter 2 and (2.1).', joined)

    def test_parts_run_in_and_the_proof_square(self):
        pages = self.compile(
            '#counter(heading).update((1, 1))\n'
            '#exercise[\n  + First part, long enough to run on to a second '
            'line of the page and come back to the margin there.\n'
            '  + Second part.\n] <exc:parts>\n\n'
            '#proof[\n  We have the end of the proof here.\n]\n\n'
            '#proof[\n  The last lines.\n'
            '  #multline($a + b$, $+ c = d$)\n]\n')
        words, text, _ = pages[-1]
        left = min(w[0] for w in words)
        head = next(w for w in words if w[4] == 'Exercise')
        label = next(w for w in words if w[4] == '(a)')
        self.assertLess(head[0] - left, 1)
        # The label stands at the paragraph indent below the head, and the
        # text of the part comes back to the margin.
        self.assertGreater(label[1], head[3])
        self.assertAlmostEqual(label[0] - left, 20, delta=1)
        line_two = [w for w in words if label[3] < w[1] < label[3] + 12]
        self.assertLess(min(w[0] for w in line_two) - left, 1)
        squares = [w for w in words if w[4] == '□']
        self.assertEqual(len(squares), 2, text)
        here = next(w for w in words if w[4] == 'here.')
        self.assertLess(abs(squares[0][3] - here[3]), 2)
        self.assertLess(squares[0][0] - here[2], 20)
        d = next(w for w in words if w[4] == '𝑑')
        self.assertLess(abs(squares[1][3] - d[3]), 3)

    def test_paragraph_indents(self):
        pages = self.compile(
            '#counter(heading).update((0,))\n'
            '#new-paragraphs[\n'
            '= Chapter <ch:one>\n'
            '== Section <sec:one>\n\n'
            'Opening paragraph after the head.\n\n'
            '#lemma[Statement.] <lem:one>\n\n'
            'Fresh paragraph after the lemma.\n\n'
            '$ x = y $\n'
            'continuing the sentence.\n]\n')
        words, _, _ = pages[-1]
        left = min(w[0] for w in words)
        opening = next(w for w in words if w[4] == 'Opening')
        fresh = next(w for w in words if w[4] == 'Fresh')
        cont = next(w for w in words if w[4] == 'continuing')
        self.assertLess(opening[0] - left, 1)
        self.assertAlmostEqual(fresh[0] - left, 20, delta=1)
        self.assertLess(cont[0] - left, 1)

    def test_chapter_head_as_printed(self):
        pages = self.compile(
            '#counter(heading).update((0,))\n'
            '#new-paragraphs[\n'
            '= Preliminaries <ch:one>\n'
            '== Definitions <sec:one>\n\n'
            'Text.\n]\n')
        words, _, drawings = next(p for p in pages if 'Preliminaries' in p[1])

        def baseline(word):
            return word[3] - 0.22 * (word[3] - word[1])
        number = next(w for w in words if w[4] == '1')
        title = next(w for w in words if w[4] == 'Preliminaries')
        section = next(w for w in words if w[4] == 'Definitions')
        rule = min(d['rect'].y0 for d in drawings)
        self.assertAlmostEqual(baseline(title) - baseline(number), 27.4,
                               delta=1.5)
        self.assertAlmostEqual(rule - baseline(title), 18, delta=1.5)
        self.assertAlmostEqual(baseline(section) - rule, 45, delta=2)

    def test_chapters_open_on_right_hand_pages(self):
        pages = self.compile(
            '#page(numbering: none)[Cover]\n'
            '#counter(page).update(1)\n'
            '#counter(heading).update((0,))\n'
            '= One <ch:one>\n'
            'Text.\n'
            '= Two <ch:two>\n'
            'More text.\n')
        # Cover, 1 (chapter one), 2 (blank, no folio), 3 (chapter two).
        self.assertEqual(len(pages), 4)
        self.assertEqual(pages[2][1].strip(), '')
        self.assertIn('Two', pages[3][1])


if __name__ == '__main__':
    unittest.main()
