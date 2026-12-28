import subprocess,sys,json
from pathlib import Path
root=Path(__file__).resolve().parents[1]
expected=json.loads((root/'evidence/results.json').read_text())
actual=json.loads(subprocess.check_output([sys.executable,str(root/'experiments/experiment.py')]))
assert actual==expected
print("PASS: deterministic exact-output regression")
