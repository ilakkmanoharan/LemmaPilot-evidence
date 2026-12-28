# SRCM-V — pre-acquisition experimental design
SRCM-41-50-2026-12-28 v1.0. Eleven papers; 30 exact supporting Lean statements; 100,000 synthetic experiment instances, 9 regression tests. No lab data, external registration, or independent replication. Proposed standard channel calibration is an open physical obligation.
- Research_Paper.pdf and manuscript.md; modules/SRCM-41..50 each have standalone source and PDF.
- publication/preregistration.json and LAB_REGISTRATION_CHECKLIST.md are a pre-acquisition proposal, not a registry receipt.
- lean/SRCMV.lean, experiments/protocol.py, experiments/analyze_blinded.py, tests and evidence.
Reproduce: Lean 4.19.0 `lean lean/SRCMV.lean`; Python and NumPy versions pinned in evidence and experiments/requirements.txt; `python experiments/protocol.py`; `python -m unittest discover -s tests -v`. `sha256sum -c SHA256SUMS` before regenerating data. No real data bundled. The prior SRCM-IV data do not qualify as confirmatory.
