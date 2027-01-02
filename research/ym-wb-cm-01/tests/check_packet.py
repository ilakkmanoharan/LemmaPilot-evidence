from pathlib import Path
import hashlib,json,re
p = Path(__file__).resolve().parents[1]
rows=json.loads((p/'VERIFICATION_MATRIX.json').read_text())
receipt=json.loads((p/'VERIFICATION_RECEIPT.json').read_text())
assert len(rows)==11 and len({r['id'] for r in rows})==11
src=(p/'Obstruction.lean').read_text()
assert hashlib.sha256((p/'Obstruction.lean').read_bytes()).hexdigest()==receipt['source_sha256']
assert not re.search(r'\b(sorry|admit)\b',src)
for r in rows:
    assert '#print axioms '+r['declaration'] in src
    assert "'"+r['declaration']+"' depends on axioms: [propext, Classical.choice, Quot.sound]" in (p/'LEAN_AUDIT.log').read_text()
    assert r['source_sha256']==receipt['source_sha256']
assert 'OPEN' in (p/'README.md').read_text()
print('PASS: eleven exact source declarations, audit records, source hash, scope labeling')
