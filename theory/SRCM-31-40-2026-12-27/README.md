# SRCM-IV: calibrated experiments and model discrimination

Research ID SRCM-31-40-2026-12-27, v1.0. Eleven papers; 34 exact supporting Lean declarations; 4,375 synthetic checks; 3 regression tests; real-data analysis of 95 third-party published interferometer scans. No new lab experiment or confirmation of single-reality ontology.

- Research_Paper.pdf and manuscript.md (synthesis).
- modules/SRCM-31 through SRCM-40 (standalone papers, each named).
- lean/SRCMIV.lean and lean/lean-toolchain.
- experiments/ and evidence/ (source, real data provenance, results, synthetic sensitivity, checksums).
- LEAN_AUDIT.md, RELEASE.md, CONJECTURES.md, REDUCTIONS.md, OPEN_PROBLEMS.md, publication receipts.

Reproduction: install Lean 4.19.0; run `lean lean/SRCMIV.lean`; compare audit. Python 3.12: `python -m pip install -r experiments/requirements.txt`; `python experiments/analyze_interference.py` (requires public source archive network access, or --archive); `python experiments/sensitivity.py`; `python -m unittest discover -s tests -v`. Run `sha256sum -c SHA256SUMS` on original preserved packet before regenerating output (floating point outputs may differ in last digits by platform). Data source attributed, license remains CC BY 4.0. No private data.
