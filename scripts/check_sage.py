"""Run every exact computation of the book with SageMath.

A script whose name ends in `-hap.py` needs the GAP package HAP (integral
cohomology by free resolutions). A SageMath installation without HAP skips
it with a notice; with HAP it must pass like the others.
"""
from pathlib import Path
import subprocess

root = Path(__file__).resolve().parents[1]
checks = sorted((root / 'checks/sage').glob('*.py'))
if not checks:
    raise SystemExit('At least one exact computation is required')
loaded = subprocess.run(
    ['sage', '-c', 'print(bool(libgap.LoadPackage("hap")))'],
    capture_output=True, text=True, check=True).stdout.split()
hap = loaded[-1:] == ['True']
for check in checks:
    if check.name.endswith('-hap.py') and not hap:
        print(f'== {check.relative_to(root)}: skipped, GAP package HAP '
              'is not installed')
        continue
    print(f'== {check.relative_to(root)}')
    subprocess.run(['sage', '-python', str(check)], cwd=root, check=True)
