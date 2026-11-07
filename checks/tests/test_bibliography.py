"""The References are generated from references.bib: compile the real helpers.

A sample document in a temporary copy of the project cites a few works and
prints their records with the book's style; a second compilation with changed
.bib fields must change the printed text and the DOI links, with no change
to the Typst sources.
"""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest

import pymupdf

ROOT = Path(__file__).resolve().parents[2]

SAMPLE = '''#import "content/book-style.typ": book-style
#import "content/bibliography-style.typ": bib-item
#show: book-style
#set page(width: 60cm, height: 20cm, header: none, footer: none,
  numbering: "1")
#counter(page).update(1)
Cited: Baer (@bib:Baer1934), Serre (@bib:Serre1965a), Serre
(@bib:Serre1965b), Golod and Safarevic (@bib:Golod1964), Atiyah and Wall
(@bib:Atiyah1967), Baer again (@bib:Baer1934).
#pagebreak()
Baer once more (@bib:Baer1934).
#pagebreak()
#bib-item("Baer1934") <bib:Baer1934>
#bib-item("Serre1965a") <bib:Serre1965a>
#bib-item("Serre1965b") <bib:Serre1965b>
#bib-item("Golod1964") <bib:Golod1964>
#bib-item("Atiyah1967") <bib:Atiyah1967>
#bib-item("Hall1959") <bib:Hall1959>
'''


def plain(text):
    """The text of a page as one line: no word joiners, plain spaces."""
    text = text.replace('⁠', '').replace('­\n', '')
    text = re.sub(r'[  ]', ' ', text)
    return ' '.join(text.split())


class BibliographySource(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.tmp = tempfile.TemporaryDirectory(prefix='evens-bib-', dir='/tmp')
        cls.root = Path(cls.tmp.name)
        shutil.copytree(ROOT / 'content', cls.root / 'content')
        shutil.copytree(ROOT / 'assets/fonts', cls.root / 'assets/fonts')
        for name in ('references.bib', 'editorial.bib'):
            shutil.copy(ROOT / name, cls.root / name)
        (cls.root / 'sample.typ').write_text(SAMPLE)
        cls.bib = (ROOT / 'references.bib').read_text()

    @classmethod
    def tearDownClass(cls):
        cls.tmp.cleanup()

    def compile(self, name, bib):
        (self.root / 'references.bib').write_text(bib)
        result = subprocess.run([
            'typst', 'compile', '--root', str(self.root),
            '--ignore-system-fonts', '--font-path',
            str(self.root / 'assets/fonts'), str(self.root / 'sample.typ'),
            str(self.root / name)], capture_output=True, text=True)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(result.stderr, '', result.stderr)
        with pymupdf.open(self.root / name) as doc:
            pages = [plain(page.get_text()) for page in doc]
            uris = {link['uri'] for page in doc for link in page.get_links()
                    if 'uri' in link}
            internal = [(page.number, page.get_textbox(link['from']).strip(),
                         link['page']) for page in doc
                        for link in page.get_links() if 'page' in link]
        return pages, uris, internal

    def test_bib_changes_reach_printed_text_and_links(self):
        pages, uris, _ = self.compile('before.pdf', self.bib)
        text, records = pages[0], pages[2]
        self.assertIn(
            'Baer, R. (1934). Erweiterung von Gruppen und ihren '
            'Isomorphismen. Math. Zeit., 38, 375–416. '
            '[DOI: 10.1007/BF01170643] [1, 2]', records)
        # Works of one surname and year take letters, whatever the initials.
        self.assertIn('Serre (1965a), Serre (1965b)', text)
        self.assertIn('Serre, J. P. (1965a). Sur la dimension', records)
        self.assertIn('Serre, J.-P. (1965b). Cohomologie Galoisienne. '
                      'Lecture Notes in Mathematics 5.', records)
        # The language note and the translation, a record of its own.
        self.assertIn('On class field towers (in Russian). Izv. Akad. Nauk. '
                      'SSSR, 28, 261–272. English translation in AMS Transl. '
                      '(2), 48, 91–102. [DOI (English translation): '
                      '10.1090/trans2/048/05] [1]', records)
        self.assertIn('In Algebraic number theory (eds. J. W. S. Cassels and '
                      'A. Fröhlich), pp. 94–115.', records)
        self.assertIn('Hall, M. (1959). The theory of groups. Macmillan, '
                      'New York.', records)
        self.assertNotIn('New York. [', records)
        self.assertIn('https://doi.org/10.1007/BF01170643', uris)
        self.assertIn('https://doi.org/10.1090/trans2/048/05', uris)

        changed = self.bib
        for old, new in (
            ('title = {Erweiterung von Gruppen und ihren Isomorphismen}',
             'title = {Bibliography mutation probe}'),
            ('author = {Baer, R.}', 'author = {Changedauthor, Q.}'),
            ('userb = {Math. Zeit.},\n  volume = {38}',
             'userb = {Journal mutation probe},\n  volume = {38}'),
            ('pages = {375–416}', 'pages = {9001–9002}'),
            ('doi = {10.1007/BF01170643}', 'doi = {10.1234/mutation-probe}'),
            ('doi = {10.1090/trans2/048/05}', 'doi = {10.1234/translation}'),
            ('volume = {48},\n  pages = {91–102}',
             'volume = {4800},\n  pages = {91–102}'),
            ('language = {russian},\n  related = {Golod1965}',
             'language = {german},\n  related = {Golod1965}'),
            ('editor = {Cassels, J. W. S. and Fröhlich, A.},\n  pages = {94',
             'editor = {Probe, E. D.},\n  pages = {94'),
        ):
            self.assertEqual(changed.count(old), 1, old)
            changed = changed.replace(old, new)
        # Serre's book a year later: neither work takes a letter now.
        changed = re.sub(r'(@book\{Serre1965b,(?:\n  .*)*?\n  year = \{)1965',
                         r'\g<1>1966', changed)
        pages, uris, _ = self.compile('after.pdf', changed)
        text, records = pages[0], pages[2]
        self.assertIn(
            'Changedauthor, Q. (1934). Bibliography mutation probe. Journal '
            'mutation probe, 38, 9001–9002. [DOI: 10.1234/mutation-probe]',
            records)
        self.assertNotIn('Isomorphismen', records)
        self.assertNotIn('Math. Zeit.', records)
        self.assertIn('Serre (1965), Serre (1966)', text)
        self.assertIn('On class field towers (in German).', records)
        self.assertIn('AMS Transl. (2), 4800, 91–102. [DOI (English '
                      'translation): 10.1234/translation]', records)
        self.assertIn('(eds. E. D. Probe)', records)
        self.assertIn('https://doi.org/10.1234/mutation-probe', uris)
        self.assertIn('https://doi.org/10.1234/translation', uris)
        self.assertNotIn('https://doi.org/10.1007/BF01170643', uris)

    def test_page_lists_link_the_citations_only(self):
        _, _, internal = self.compile('pages.pdf', self.bib)
        # From the bibliography page: each page number of a record leads to
        # its citation; the bibliography itself makes no mention.
        backlinks = [(shown, target) for page, shown, target in internal
                     if page == 2 and shown.strip('[], ').isdigit()]
        numbers = [(shown.strip('[], '), target) for shown, target in backlinks]
        self.assertEqual(numbers.count(('1', 0)), 5)  # five works on page 1
        self.assertEqual(numbers.count(('2', 1)), 1)  # Baer on page 2 only
        self.assertNotIn(2, [target for _, target in numbers])

    def test_list_names_every_record_once(self):
        source = (ROOT / 'content/80-references.typ').read_text()
        key = r'[A-Za-z][A-Za-z0-9]*'
        listed = []
        for line in source.splitlines():
            line = line.strip()
            if not line or line.startswith(('//', '#import')):
                continue
            if line == ('#heading(level: 1, numbering: none)[References] '
                        '<front:references>'):
                continue
            match = re.fullmatch(r'#bib-item\("(' + key + r')"\) <bib:\1>',
                                 line)
            self.assertIsNotNone(match, line)
            listed.append(match.group(1))
        self.assertEqual(len(listed), 97)
        self.assertEqual(len(set(listed)), len(listed))
        keys = re.findall(r'^@\w+\{(' + key + r'),$', self.bib, re.M)
        parts = {part.strip() for value in
                 re.findall(r'^  related = \{([^}]*)\},$', self.bib, re.M)
                 for part in value.split(',')}
        self.assertEqual(set(keys), set(listed) | parts)
        self.assertFalse(set(listed) & parts)


if __name__ == '__main__':
    unittest.main()
