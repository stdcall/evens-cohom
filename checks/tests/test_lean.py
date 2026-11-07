"""The Lean checks are bound to the text: checks/lean-proofs.json.

Without compiling anything (that is `just check-lean`): every record names an
existing file of checks/lean/EvensCohomology/, every listed declaration is
declared in its file and has its `#print axioms` line, every `passages` label
is written in content/, and the root module imports exactly the listed files.
The audit of the compiler output is tested on samples.
"""
from pathlib import Path
import json
import re
import sys
import unittest

ROOT = Path(__file__).resolve().parents[2]
LEAN = ROOT / 'checks' / 'lean'
sys.path.insert(0, str(LEAN))

from check_axioms import audit, load_records, written_labels  # noqa: E402

DECLARATION = re.compile(r'^(?:@\[[^\]]*\]\s*)?(?:protected\s+)?'
                         r'(?:theorem|lemma|def)\s+(\S+)', re.MULTILINE)
NAMESPACE = re.compile(r'^namespace\s+(\S+)', re.MULTILINE)
PRINTED = re.compile(r'^#print axioms\s+(\S+)', re.MULTILINE)


class LeanManifest(unittest.TestCase):
    def setUp(self):
        self.records = json.loads((ROOT / 'checks/lean-proofs.json').read_text())

    def test_records_match_sources(self):
        records, problems = load_records()
        self.assertEqual(problems, [])
        self.assertTrue(records)

    def test_passage_labels_are_written(self):
        labels = written_labels()
        for record in self.records:
            for label in record['passages']:
                self.assertIn(label, labels, record['file'])

    def test_declarations_exist_and_are_printed(self):
        for record in self.records:
            path = ROOT / record['file']
            self.assertTrue(path.is_file(), record['file'])
            source = path.read_text()
            namespaces = NAMESPACE.findall(source)
            self.assertEqual(len(namespaces), 1, record['file'])
            declared = {f'{namespaces[0]}.{name}'
                        for name in DECLARATION.findall(source)}
            for name in record['declarations']:
                self.assertIn(name, declared, record['file'])
            self.assertEqual(PRINTED.findall(source), record['declarations'],
                             record['file'])
            self.assertNotRegex(source, r'\bsorry\b', record['file'])


class LeanAudit(unittest.TestCase):
    def test_axioms_and_missing_prints(self):
        record = {'declarations': ['sample']}
        self.assertEqual(audit(record,
            "'sample' depends on axioms: [propext, Classical.choice]", 0), [])
        self.assertEqual(audit(record,
            "'sample' depends on axioms: [propext,\n Quot.sound]", 0), [])
        self.assertTrue(audit(record, '', 0))
        self.assertTrue(audit(record, "'sample' depends on axioms: [sorryAx]", 0))
        self.assertTrue(audit(record,
            "'sample' depends on axioms: [propext]\nF.lean:1:2: warning: x", 0))


if __name__ == '__main__':
    unittest.main()
