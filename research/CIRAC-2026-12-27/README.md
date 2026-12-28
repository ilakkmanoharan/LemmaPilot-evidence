# CIRAC and AR-E6 reconciliation, 2026-12-27 CT
Author: Ilakkuvaselvi Manoharan, ORCID 0009-0008-8073-5416. AI-assisted research. Not peer reviewed. No priority or full Collatz proof claim. 
- [Manuscript](manuscript.md) and [PDF](CIRAC_Irrational_Rotation_Arithmetic_Closure.pdf).
- [Dependency decomposition](REDUCTIONS.md), [open problems](OPEN_PROBLEMS.md), [verification](LEAN_AUDIT.md), [publication status](PUBLICATION_RECEIPTS.md).
- [Exact AR-E6 manuscript supplied by author](are-e6/Library_Manuscript.pdf) and accompanying earlier [editable manuscript](are-e6/research/GFG10PR7D5ERARE6.md). PDF and historical source are preserved as distinct identified revisions; not asserted byte-identical.
- Fresh Lean 4.19.0 checked 10 CIRAC discrete declarations and 14 AR-E6 declarations. Classical logarithmic identities and conditional circle estimates are analytical proofs, not full Lean verified.
- Census of 244,994 candidate exponent words, k=1..10, finds only repetitions of the odd fixed point 1. Existing published cycle bounds are stronger. 
- Reproduce with `lean lean/CIRAC.lean` and `python experiments/cycle_census.py 10`. See audit.
