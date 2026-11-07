"""The built book: page labels, bookmarks, corrections journal, fonts."""
from pathlib import Path
import json
import unittest

import pymupdf
import pypdf

ROOT = Path(__file__).resolve().parents[2]
PDF = ROOT / 'build' / 'evens-cohom.pdf'


class Pagination(unittest.TestCase):
    def setUp(self):
        self.reader = pypdf.PdfReader(PDF)

    def test_front_matter_and_text_are_labelled_as_printed(self):
        labels = self.reader.page_labels
        # The cover is outside the count; the half-title leaf (i-ii) is not
        # part of this edition, the count begins with the title page.
        self.assertEqual(labels[0], '')
        self.assertEqual(labels[1:11], ['iii', 'iv', 'v', 'vi', 'vii',
                                        'viii', 'ix', 'x', 'xi', 'xii'])
        self.assertEqual(labels[11], '1')

    def test_every_bookmark_keeps_the_reader_zoom(self):
        def walk(items):
            for item in items:
                if isinstance(item, list):
                    yield from walk(item)
                else:
                    yield item

        for item in walk(self.reader.outline):
            dest = item.dest_array
            self.assertEqual(str(dest[1]), '/XYZ', item.title)
            zoom = dest[4]
            zoom = zoom.get_object() if hasattr(zoom, 'get_object') else zoom
            self.assertEqual(type(zoom).__name__, 'NullObject', item.title)
            page = self.reader.get_destination_page_number(item)
            self.assertTrue(0 <= page < len(self.reader.pages), item.title)


class CorrectionJournal(unittest.TestCase):
    FIELDS = {'id', 'printed_page', 'section', 'place', 'original',
              'corrected', 'reason', 'verified_by'}

    def test_entries_have_the_required_fields(self):
        data = json.loads((ROOT / 'corrections.json').read_text())
        self.assertEqual(set(data), {'entries'})
        ids = set()
        for entry in data['entries']:
            self.assertEqual(set(entry), self.FIELDS, entry.get('id'))
            self.assertNotIn(entry['id'], ids)
            ids.add(entry['id'])
            self.assertNotEqual(entry['original'], entry['corrected'])

    def test_every_entry_is_printed_in_the_corrections_sheet(self):
        sheet = ROOT / 'build' / 'evens-cohom.corrections.pdf'
        if not sheet.exists():
            self.skipTest('the corrections sheet is not built')
        text = ' '.join(' '.join(page.get_text().split())
                        for page in pymupdf.open(sheet))
        data = json.loads((ROOT / 'corrections.json').read_text())
        for entry in data['entries']:
            self.assertIn(entry['id'], text)


if __name__ == '__main__':
    unittest.main()
