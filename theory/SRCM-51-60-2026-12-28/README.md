# SRCM-VI — Experimental readiness and partial identification

Ilakkuvaselvi Manoharan · ORCID 0009-0008-8073-5416 · 2026-12-28 · v1.0

Four prospective methods papers: [synthesis](Research_Paper.pdf), [laboratory feasibility](modules/SRCM-51-54/Research_Paper.pdf), [pilot and acquisition](modules/SRCM-55-57/Research_Paper.pdf), [inference and replication](modules/SRCM-58-60/Research_Paper.pdf). Each has an editable manuscript alongside it. This phase groups closely dependent objectives into three independently readable contributions plus synthesis. No physical experiment or collaborator is claimed.

Verification: Lean 4.19.0, 28 restricted statements; Python 12 regression tests; synthetic scenarios only. See LEAN_AUDIT.md and evidence/. Run from this directory:
```
lean lean/SRCMVI.lean
python -m unittest discover -s tests -v
python experiments/readiness.py --output /tmp/srcmvi-rehearsal.json
sha256sum -c SHA256SUMS
```
Read the registration draft and acquisition schema in publication/. Do not start confirmatory acquisition until laboratory qualification, independently calibrated nuisance bound, pilot and external registration are documented.
